import json


def _load_report():
    with open("/app/report.json", encoding="utf-8") as report_file:
        return json.load(report_file)


def test_criterion_1_exact_json_schema():
    """Criterion 1: the report has exactly the required JSON keys and types."""
    report = _load_report()
    assert type(report) is dict
    assert set(report) == {"total_requests", "unique_ips", "top_path"}
    assert type(report["total_requests"]) is int
    assert type(report["unique_ips"]) is int
    assert type(report["top_path"]) is str


def test_criterion_2_total_requests():
    """Criterion 2: total_requests equals the six non-empty log records."""
    assert _load_report()["total_requests"] == 6


def test_criterion_3_unique_ips():
    """Criterion 3: unique_ips equals the three distinct client addresses."""
    assert _load_report()["unique_ips"] == 3


def test_criterion_4_top_path():
    """Criterion 4: top_path is the most frequent path using first-seen ties."""
    assert _load_report()["top_path"] == "/index.html"
