"""PDF health report endpoint (issue #228).

Wraps :func:`services.report_service.build_pdf_report` behind an
authenticated ``GET /api/v1/report/pdf`` route. The user is always the
authenticated caller — there is no ``user_id`` parameter, so no one can
request another account's health report.
"""

from __future__ import annotations

import io
from datetime import date

from fastapi import APIRouter, Depends
from fastapi.responses import StreamingResponse

from core.auth import get_current_user
from services.firestore_service import CycleService
from services.report_service import (
    REPORT_LOG_LIMIT,
    build_pdf_report,
    report_filename,
)
from services.scoring_service import get_user_scores

router = APIRouter(tags=["Reports"])


@router.get(
    "/pdf",
    summary="Download a PDF health report",
    description=(
        "Generates a PDF summary of the authenticated user's last six months "
        "of cycle logs: a health score snapshot (MHS, CVI), a cycle summary "
        "table (period start, cycle length, flow intensity), a symptom "
        "frequency bar chart, and sleep/stress trend charts. The report is a "
        "record of logged data and is not a medical diagnosis; the canonical "
        "disclaimer is printed at the end.\n\n"
        "Returns the PDF as a binary download (`Content-Type: "
        "application/pdf`, `Content-Disposition: attachment`). Requires the "
        "same bearer token or session cookie as the other patient routes. "
        "An empty history still returns a valid PDF explaining that no logs "
        "were recorded in the period."
    ),
    responses={
        200: {
            "content": {"application/pdf": {}},
            "description": "A generated PDF health report.",
        },
        401: {"description": "Missing or invalid credentials."},
    },
)
async def download_report_pdf(current_user: dict = Depends(get_current_user)):
    user_id = current_user["id"]

    # Scores come from the shared scoring service (the only place that may
    # call the CVI/MHS models). Six months of logs are fetched separately
    # because the scoring service deliberately reads only the most recent
    # handful of documents.
    score_data = get_user_scores(user_id)
    logs = CycleService.get_logs_for_user(user_id, limit=REPORT_LOG_LIMIT)

    profile = score_data.get("profile") or {}
    user_name = (
        profile.get("full_name")
        or profile.get("username")
        or current_user.get("username")
        or "User"
    )

    today = date.today()
    pdf_bytes = build_pdf_report(
        logs=logs,
        user_name=user_name,
        mhs=score_data.get("mhs"),
        cvi=score_data.get("cvi"),
        cvi_risk=score_data.get("cvi_risk"),
        generated_on=today,
    )
    filename = report_filename(today)

    return StreamingResponse(
        io.BytesIO(pdf_bytes),
        media_type="application/pdf",
        headers={
            "Content-Disposition": f'attachment; filename="{filename}"',
            "Content-Length": str(len(pdf_bytes)),
        },
    )
