"""PDF health report generation (issue #228).

Builds a human-readable, shareable summary of the last six months of a
user's logged cycle history: a cycle summary table, the health score
snapshot (MHS / CVI) and compact charts for symptom frequency and
sleep/stress trends.

Everything here is pure over its inputs (logs, scores, user name, date)
so the PDF can be generated and tested without FastAPI, Firestore, or
the request lifecycle. The route in ``api/report.py`` owns the auth and
data fetching.

The report is intentionally a *record of logged data*, not a diagnosis.
Every PDF ends with the canonical disclaimer from
``docs/health-disclaimers.md``.
"""

from __future__ import annotations

import io
from datetime import date, timedelta
from typing import Any, Dict, Iterable, List, Optional, Sequence, Tuple
from xml.sax.saxutils import escape

from reportlab.graphics.charts.barcharts import VerticalBarChart
from reportlab.graphics.charts.linecharts import HorizontalLineChart
from reportlab.graphics.shapes import Drawing
from reportlab.lib import colors
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle, getSampleStyleSheet
from reportlab.lib.units import mm
from reportlab.platypus import Paragraph, SimpleDocTemplate, Spacer, Table, TableStyle

from services.scoring_service import as_date, compute_cycle_stats

#: How far back the report reaches. Six calendar months is 182-184 days;
#: 183 sits in the middle and is documented here rather than repeated.
REPORT_WINDOW_DAYS = 183

#: Upper bound on rows fetched from Firestore before the date filter is
#: applied. One log per day for six months is at most ~183 documents, so
#: 366 leaves headroom without turning the read into a full-history scan.
REPORT_LOG_LIMIT = 366

#: Canonical wording from docs/health-disclaimers.md — kept as one
#: constant so the backend report and the Flutter client PDF cannot
#: drift apart.
PDF_DISCLAIMER = (
    "This report is an estimate based on self-logged data and is not a "
    "medical diagnosis. Please consult a qualified healthcare professional "
    "for medical advice."
)

_ACCENT = colors.HexColor("#7C3AED")
_ACCENT_SOFT = colors.HexColor("#EDE9FE")
_TEXT_MUTED = colors.HexColor("#4B5563")


def _safe_text(value: Any) -> str:
    """Coerce a value to a string the built-in PDF fonts can draw.

    reportlab's standard fonts are Latin-1; names containing other
    scripts would otherwise raise at draw time. Replacing unencodable
    characters keeps the report generation successful for every user.
    """
    return str(value).encode("latin-1", "replace").decode("latin-1")


def _xml_text(value: Any) -> str:
    return escape(_safe_text(value))


def filter_logs_to_window(
    logs: Iterable[Dict[str, Any]],
    today: Optional[date] = None,
    window_days: int = REPORT_WINDOW_DAYS,
) -> List[Dict[str, Any]]:
    """Keep only logs whose ``start_date`` falls in the last window.

    Preserves the caller's order (``CycleService`` returns newest first).
    Logs without a usable date cannot be placed on the timeline and are
    dropped rather than silently stretching the reported range.
    """
    today = today or date.today()
    cutoff = today - timedelta(days=window_days)
    kept: List[Dict[str, Any]] = []
    for log in logs:
        start = as_date(log.get("start_date"))
        if start is not None and start >= cutoff:
            kept.append(log)
    return kept


def _flow_label(value: Any) -> str:
    if not value:
        return "\u2014"
    text = str(value).replace("_", " ").strip()
    return text.capitalize() if text else "\u2014"


def build_cycle_summary_rows(
    logs_newest_first: Sequence[Dict[str, Any]],
) -> List[Tuple[str, str, str]]:
    """Return ``(start date, cycle length, flow intensity)`` rows.

    Rows are chronological (oldest first) so the table reads like a
    timeline. The cycle length of a period is the gap from the previous
    logged start; the oldest row has no predecessor and shows an em dash.
    """
    ordered = list(reversed(logs_newest_first))
    rows: List[Tuple[str, str, str]] = []
    previous_start: Optional[date] = None
    for log in ordered:
        start = as_date(log.get("start_date"))
        if start is None:
            continue
        length = "\u2014"
        if previous_start is not None:
            delta = (start - previous_start).days
            if delta > 0:
                length = str(delta)
        rows.append((start.isoformat(), length, _flow_label(log.get("flow_intensity"))))
        previous_start = start
    return rows


def symptom_counts(logs: Iterable[Dict[str, Any]]) -> List[Tuple[str, int]]:
    """Count every logged symptom across the window, most frequent first."""
    counts: Dict[str, int] = {}
    for log in logs:
        for symptom in log.get("symptoms") or []:
            name = str(symptom).strip()
            if name:
                counts[name] = counts.get(name, 0) + 1
    return sorted(counts.items(), key=lambda item: (-item[1], item[0]))


def _numeric_trend(
    logs_newest_first: Sequence[Dict[str, Any]], field: str
) -> List[Tuple[date, float]]:
    points: List[Tuple[date, float]] = []
    for log in reversed(list(logs_newest_first)):
        start = as_date(log.get("start_date"))
        raw = log.get(field)
        if start is None or raw is None:
            continue
        try:
            points.append((start, float(raw)))
        except (TypeError, ValueError):
            continue
    return points


def _symptom_chart(counts: Sequence[Tuple[str, int]]) -> Drawing:
    drawing = Drawing(460, 165)
    chart = VerticalBarChart()
    chart.x = 34
    chart.y = 38
    chart.height = 100
    chart.width = 400
    chart.data = [[count for _, count in counts]]
    chart.categoryAxis.categoryNames = [name.title() for name, _ in counts]
    chart.categoryAxis.labels.fontSize = 7
    chart.categoryAxis.labels.angle = 20
    chart.categoryAxis.labels.dy = -4
    chart.valueAxis.valueMin = 0
    chart.valueAxis.valueMax = max(2, max(count for _, count in counts) + 1)
    chart.valueAxis.valueStep = 1
    chart.valueAxis.labels.fontSize = 7
    chart.bars[0].fillColor = _ACCENT
    drawing.add(chart)
    return drawing


def _trend_chart(
    points: Sequence[Tuple[date, float]],
    *,
    value_max: float,
    value_step: float,
    color: colors.Color,
) -> Drawing:
    drawing = Drawing(460, 135)
    chart = HorizontalLineChart()
    chart.x = 34
    chart.y = 26
    chart.height = 88
    chart.width = 400
    chart.data = [[value for _, value in points]]
    chart.categoryAxis.categoryNames = [d.strftime("%d %b") for d, _ in points]
    chart.categoryAxis.labels.fontSize = 7
    chart.categoryAxis.labels.angle = 25
    chart.categoryAxis.labels.dy = -4
    chart.valueAxis.valueMin = 0
    chart.valueAxis.valueMax = value_max
    chart.valueAxis.valueStep = value_step
    chart.valueAxis.labels.fontSize = 7
    chart.lines[0].strokeColor = color
    chart.lines[0].strokeWidth = 2
    drawing.add(chart)
    return drawing


def _score_text(score: Optional[float]) -> str:
    if score is None:
        return "Not enough data yet"
    return f"{score:.1f} / 100"


def _build_styles() -> Dict[str, ParagraphStyle]:
    base = getSampleStyleSheet()
    return {
        "title": ParagraphStyle(
            "ReportTitle",
            parent=base["Title"],
            fontName="Helvetica-Bold",
            fontSize=20,
            leading=24,
            textColor=_ACCENT,
            alignment=0,
            spaceAfter=4,
        ),
        "subtitle": ParagraphStyle(
            "ReportSubtitle",
            parent=base["Normal"],
            fontName="Helvetica",
            fontSize=9.5,
            leading=13,
            textColor=_TEXT_MUTED,
        ),
        "heading": ParagraphStyle(
            "ReportHeading",
            parent=base["Heading2"],
            fontName="Helvetica-Bold",
            fontSize=12.5,
            leading=16,
            textColor=_ACCENT,
            spaceBefore=10,
            spaceAfter=5,
        ),
        "body": ParagraphStyle(
            "ReportBody",
            parent=base["Normal"],
            fontName="Helvetica",
            fontSize=9,
            leading=12,
        ),
        "disclaimer": ParagraphStyle(
            "ReportDisclaimer",
            parent=base["Normal"],
            fontName="Helvetica-Oblique",
            fontSize=8,
            leading=10.5,
            textColor=_TEXT_MUTED,
        ),
    }


def _table(
    data: Sequence[Sequence[Any]], *, header: bool, col_widths: Sequence[float]
) -> Table:
    table = Table(data, colWidths=col_widths, repeatRows=1 if header else 0)
    commands = [
        ("VALIGN", (0, 0), (-1, -1), "TOP"),
        ("LEFTPADDING", (0, 0), (-1, -1), 5),
        ("RIGHTPADDING", (0, 0), (-1, -1), 5),
        ("TOPPADDING", (0, 0), (-1, -1), 3),
        ("BOTTOMPADDING", (0, 0), (-1, -1), 3),
        ("GRID", (0, 0), (-1, -1), 0.4, colors.HexColor("#D1D5DB")),
    ]
    if header:
        commands.extend(
            [
                ("BACKGROUND", (0, 0), (-1, 0), _ACCENT_SOFT),
                ("FONTNAME", (0, 0), (-1, 0), "Helvetica-Bold"),
            ]
        )
    table.setStyle(TableStyle(commands))
    return table


def build_pdf_report(
    *,
    logs: Sequence[Dict[str, Any]],
    user_name: str,
    mhs: Optional[float] = None,
    cvi: Optional[float] = None,
    cvi_risk: Optional[str] = None,
    generated_on: Optional[date] = None,
) -> bytes:
    """Render the six-month health report and return the PDF bytes.

    ``logs`` may contain any history; rows outside the report window are
    filtered here so callers cannot accidentally include older cycles.
    """
    generated_on = generated_on or date.today()
    recent = filter_logs_to_window(logs, today=generated_on)
    stats = compute_cycle_stats(recent)
    styles = _build_styles()
    story: List[Any] = []

    starts = [as_date(log.get("start_date")) for log in recent]
    starts = sorted(d for d in starts if d is not None)
    if starts:
        coverage = f"{starts[0].isoformat()} to {starts[-1].isoformat()}"
    else:
        coverage = "No cycle logs recorded in the last 6 months"

    story.append(Paragraph("Rhythma Health Report", styles["title"]))
    story.append(
        Paragraph(
            f"Prepared for <b>{_xml_text(user_name or 'User')}</b>",
            styles["subtitle"],
        )
    )
    story.append(
        Paragraph(
            f"Generated on {generated_on.isoformat()} &nbsp;|&nbsp; Period covered: {coverage}",
            styles["subtitle"],
        )
    )
    story.append(Spacer(1, 4 * mm))

    # ── Health score summary ────────────────────────────────────────
    story.append(Paragraph("Health score summary", styles["heading"]))
    cvi_value = "Not enough data yet"
    if cvi is not None:
        cvi_value = f"{cvi:.1f} / 100"
        if cvi_risk:
            cvi_value += f" ({cvi_risk.lower()} risk)"
    avg_cycle = stats["average_cycle_length"]
    avg_bleed = stats["average_bleeding_duration"]
    score_rows = [
        ["Measure", "Value"],
        ["Menstrual Health Score (MHS)", _score_text(mhs)],
        ["Cycle Variability Index (CVI)", cvi_value],
        [
            "Average cycle length",
            f"{avg_cycle} days" if avg_cycle is not None else "Not enough data yet",
        ],
        [
            "Average bleeding duration",
            f"{avg_bleed} days" if avg_bleed is not None else "Not enough data yet",
        ],
    ]
    story.append(_table(score_rows, header=True, col_widths=[85 * mm, 85 * mm]))

    # ── Cycle summary table ─────────────────────────────────────────
    story.append(Paragraph("Cycle summary", styles["heading"]))
    summary_rows = build_cycle_summary_rows(recent)
    if summary_rows:
        cycle_rows: List[List[Any]] = [
            ["Period start", "Cycle length (days)", "Flow intensity"]
        ]
        cycle_rows.extend([list(row) for row in summary_rows])
        story.append(
            _table(cycle_rows, header=True, col_widths=[65 * mm, 55 * mm, 50 * mm])
        )
    else:
        story.append(
            Paragraph(
                "No cycle logs were recorded in the last 6 months.",
                styles["body"],
            )
        )

    # ── Charts ──────────────────────────────────────────────────────
    story.append(Paragraph("Symptom frequency", styles["heading"]))
    counts = symptom_counts(recent)
    if counts:
        story.append(_symptom_chart(counts))
    else:
        story.append(
            Paragraph("No symptoms were logged in this period.", styles["body"])
        )

    story.append(Paragraph("Sleep and stress trends", styles["heading"]))
    sleep_points = _numeric_trend(recent, "sleep_hours")
    stress_points = _numeric_trend(recent, "stress_level")
    if len(sleep_points) >= 2:
        story.append(Paragraph("Sleep (hours)", styles["body"]))
        sleep_max = max(10.0, max(v for _, v in sleep_points) + 1)
        story.append(
            _trend_chart(
                sleep_points,
                value_max=sleep_max,
                value_step=2,
                color=colors.HexColor("#0EA5E9"),
            )
        )
    elif len(sleep_points) == 1:
        day, value = sleep_points[0]
        story.append(
            Paragraph(
                f"Sleep: {value:g} hours logged on {day.isoformat()} "
                "(need at least two entries for a trend chart).",
                styles["body"],
            )
        )
    if len(stress_points) >= 2:
        story.append(Paragraph("Stress level", styles["body"]))
        stress_max = max(5.0, max(v for _, v in stress_points))
        story.append(
            _trend_chart(
                stress_points,
                value_max=stress_max,
                value_step=1,
                color=colors.HexColor("#F97316"),
            )
        )
    elif len(stress_points) == 1:
        day, value = stress_points[0]
        story.append(
            Paragraph(
                f"Stress: {value:g} logged on {day.isoformat()} "
                "(need at least two entries for a trend chart).",
                styles["body"],
            )
        )
    if not sleep_points and not stress_points:
        story.append(
            Paragraph(
                "No sleep or stress values were logged in this period.",
                styles["body"],
            )
        )

    story.append(Spacer(1, 6 * mm))
    story.append(Paragraph(_xml_text(PDF_DISCLAIMER), styles["disclaimer"]))

    buffer = io.BytesIO()
    doc = SimpleDocTemplate(
        buffer,
        pagesize=A4,
        leftMargin=20 * mm,
        rightMargin=20 * mm,
        topMargin=18 * mm,
        bottomMargin=18 * mm,
        title=f"Rhythma Health Report - {generated_on.isoformat()}",
        author="Rhythma",
    )
    doc.build(story)
    return buffer.getvalue()


def report_filename(today: Optional[date] = None) -> str:
    today = today or date.today()
    return f"rhythma-health-report-{today.isoformat()}.pdf"
