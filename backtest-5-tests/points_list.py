"""Makes a list of all trades from the HTML report of AI-Backtesting-Setup: number, date, time in, time out, direction and points. No prices are written.
  py -3.12 points_list.py base                 the newest report in the folder "base"
  py -3.12 points_list.py base/report.html     this report
The list goes into its own folder: points/base.csv. Nothing is sent anywhere."""
import csv
import sys
from html.parser import HTMLParser
from pathlib import Path

NEED = ["Trade #", "Type", "Entry Time", "Exit Time", "PnL", "Qty"]


class Tables(HTMLParser):
    def __init__(self):
        super().__init__()
        self.rows, self.cell = [], None

    def handle_starttag(self, tag, attrs):
        if tag == "tr":
            self.rows.append([])
        elif tag in ("td", "th") and self.rows:
            self.cell = []

    def handle_data(self, text):
        if self.cell is not None:
            self.cell.append(text)

    def handle_endtag(self, tag):
        if tag in ("td", "th") and self.cell is not None:
            self.rows[-1].append(" ".join("".join(self.cell).split()))
            self.cell = None


def trades(text):
    page = Tables()
    page.feed(text)
    start = next((n for n, row in enumerate(page.rows) if all(name in row for name in NEED)), None)
    if start is None:
        raise SystemExit("STOP: no trade table in this file. Is it the HTML report?")
    head, found = page.rows[start], []
    for row in page.rows[start + 1:]:
        if len(row) != len(head) or not row[0].isdigit():
            break
        got = dict(zip(head, row))
        if got["Qty"] != "1":
            raise SystemExit("STOP: this report is not in points. Run it again with --instrument Spot --lot-size 1")
        found.append([int(got["Trade #"]), got["Entry Time"][:10], got["Entry Time"][11:16], got["Exit Time"][11:16], got["Type"], float(got["PnL"].replace(",", ""))])
    if not found:
        raise SystemExit("STOP: the trade table is empty")
    return found


def main(place):
    place = Path(place)
    report = max(place.glob("*.html"), key=lambda f: f.stat().st_mtime, default=None) if place.is_dir() else place
    if report is None or not report.is_file():
        raise SystemExit(f"STOP: no HTML report in {place}")
    found = trades(report.read_text(encoding="utf-8"))
    home = report.resolve().parent
    out = home.parent / "points" / f"{home.name}.csv"
    out.parent.mkdir(exist_ok=True)
    with open(out, "w", newline="", encoding="utf-8") as file:
        rows = csv.writer(file)
        rows.writerow(["trade", "date", "in", "out", "side", "points"])
        rows.writerows(found)
    print(f"{len(found)} trades, total {sum(row[-1] for row in found):.2f} points: points/{out.name}")


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "base")
