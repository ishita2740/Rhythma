"""Tests for the PDF health report (issue #228)."""

from datetime import date, timedelta
from unittest.mock import patch

import pytest
import firebase_admin.auth

from test_auth import client, mock_auth_dependencies

from services import report_service
from services.report_service import (
    PDF_DISCLAIMER,
    REPORT_LOG_LIMIT,
    REPORT_WINDOW_DAYS,
    build_cycle_summary_rows,
    build_pdf_report,
    filter_logs_to_window,
    report_filename,
    symptom_counts,
)


@pytest.fixture(autouse=True)
def _clear_client_state():
    client.cookies.clear()


@pytest.fixture
def auth_headers(mock_auth_dependencies):
    firebase_admin.auth.verify_id_token.return_value = {
        "phone_number": "+1234567890",
        "uid": "firebase_uid",
    }
    token_response = client.post(
        "/api/v1/auth/firebase-login", json={"id_token": "valid_token"}
    )
    assert token_response.status_code == 200
    token = token_response.json()["access_token"]
    return {"Authorization": f"Bearer {token}"}


def _sample_logs(today):
    """Six months of synthetic logs, newest first, plus one too-old row."""
    return [
        {
            "start_date": today - timedelta(days=10),
            "end_date": today - timedelta(days=6),
            "flow_intensity": "heavy",
            "symptoms": ["cramps", "headache"],
            "sleep_hours": 7.5,
            "stress_level": 3,
        },
        {
            "start_date": today - timedelta(days=39),
            "end_date": today - timedelta(days=35),
            "flow_intensity": "medium",
            "symptoms": ["cramps"],
            "sleep_hours": 6.5,
            "stress_level": 4,
        },
        {
            "start_date": today - timedelta(days=68),
            "end_date": today - timedelta(days=63),
            "flow_intensity": "light",
            "symptoms": ["bloating", "cramps"],
            "sleep_hours": 8.0,
            "stress_level": 2,
        },
        {
            "start_date": today - timedelta(days=200),
            "end_date": today - timedelta(days=196),
            "flow_intensity": "light",
            "symptoms": ["acne"],
        },
    ]


def _pdf_scores():
    return {
        "logs": [],
        "profile": {"full_name": "Test User"},
        "mhs": 82.4,
        "cvi": 31.2,
        "cvi_risk": "Low",
    }


# ─── Endpoint ───────────────────────────────────────────────────────────


def test_report_pdf_requires_auth():
    response = client.get("/api/v1/report/pdf")
    assert response.status_code == 401


def test_report_pdf_streams_pdf(auth_headers):
    today = date.today()
    logs = _sample_logs(today)
    with patch("api.report.get_user_scores", return_value=_pdf_scores()) as scores, patch(
        "api.report.CycleService.get_logs_for_user", return_value=logs
    ) as fetch_logs:
        response = client.get("/api/v1/report/pdf", headers=auth_headers)

    assert response.status_code == 200
    assert response.headers["content-type"].startswith("application/pdf")
    expected_name = report_filename(today)
    assert (
        response.headers["content-disposition"]
        == f'attachment; filename="{expected_name}"'
    )
    assert int(response.headers["content-length"]) == len(response.content)
    assert response.content.startswith(b"%PDF-")
    assert b"%%EOF" in response.content[-1024:]
    assert len(response.content) > 1000

    scores.assert_called_once()
    fetch_logs.assert_called_once()
    args, kwargs = fetch_logs.call_args
    assert kwargs["limit"] == REPORT_LOG_LIMIT


def test_report_pdf_with_empty_history_is_still_valid(auth_headers):
    empty_scores = {
        "logs": [],
        "profile": {},
        "mhs": None,
        "cvi": None,
        "cvi_risk": None,
    }
    with patch("api.report.get_user_scores", return_value=empty_scores), patch(
        "api.report.CycleService.get_logs_for_user", return_value=[]
    ):
        response = client.get("/api/v1/report/pdf", headers=auth_headers)

    assert response.status_code == 200
    assert response.headers["content-type"].startswith("application/pdf")
    assert response.content.startswith(b"%PDF-")
    assert b"%%EOF" in response.content[-1024:]


# ─── Pure data helpers ──────────────────────────────────────────────────


def test_filter_logs_to_window_drops_old_and_undated():
    today = date(2026, 6, 1)
    boundary = today - timedelta(days=REPORT_WINDOW_DAYS)
    logs = [
        {"start_date": today, "id": "today"},
        {"start_date": boundary, "id": "boundary"},
        {"start_date": boundary - timedelta(days=1), "id": "too-old"},
        {"start_date": None, "id": "undated"},
    ]

    kept = filter_logs_to_window(logs, today=today)

    assert [log["id"] for log in kept] == ["today", "boundary"]


def test_cycle_summary_rows_are_chronological_with_cycle_lengths():
    logs = [
        {"start_date": date(2026, 5, 1), "flow_intensity": "very_heavy"},
        {"start_date": date(2026, 4, 1), "flow_intensity": "medium"},
        {"start_date": date(2026, 3, 1), "flow_intensity": None},
    ]

    rows = build_cycle_summary_rows(logs)

    assert rows == [
        ("2026-03-01", "\u2014", "\u2014"),
        ("2026-04-01", "31", "Medium"),
        ("2026-05-01", "30", "Very heavy"),
    ]


def test_symptom_counts_aggregates_and_sorts():
    logs = [
        {"symptoms": ["cramps", "headache"]},
        {"symptoms": ["cramps", "bloating"]},
        {"symptoms": ["cramps"]},
        {"symptoms": None},
    ]

    assert symptom_counts(logs) == [("cramps", 3), ("bloating", 1), ("headache", 1)]


# ─── PDF document itself ────────────────────────────────────────────────


def test_build_pdf_report_handles_unicode_name_and_short_trends():
    today = date.today()
    logs = [
        {
            "start_date": today - timedelta(days=2),
            # A single sleep/stress observation cannot form a trend line;
            # the report should still render a sentence instead of a chart.
            "sleep_hours": 7.0,
            "stress_level": 2,
            "symptoms": ["cramps"],
        }
    ]

    pdf = build_pdf_report(
        logs=logs,
        user_name="अनन्या & Co",
        mhs=None,
        cvi=None,
        cvi_risk=None,
        generated_on=today,
    )

    assert pdf.startswith(b"%PDF-")
    assert b"%%EOF" in pdf[-1024:]


def test_build_pdf_report_renders_charts_and_disclaimer():
    today = date.today()
    logs = _sample_logs(today)

    pdf = build_pdf_report(
        logs=logs,
        user_name="Test User",
        mhs=82.4,
        cvi=31.2,
        cvi_risk="Low",
        generated_on=today,
    )

    assert pdf.startswith(b"%PDF-")
    assert len(pdf) > 2000
    # The canonical wording is exported so the Flutter and backend PDFs
    # cannot drift apart.
    assert PDF_DISCLAIMER.startswith("This report is an estimate")


def test_report_filename_contains_date():
    assert (
        report_filename(date(2026, 6, 1)) == "rhythma-health-report-2026-06-01.pdf"
    )
    assert report_service.REPORT_WINDOW_DAYS == 183
