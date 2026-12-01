"""Converts German-locale semicolon-separated Excel exports into Mahara-compliant UTF-8 comma CSVs."""
import csv, pathlib

REQUIRED_COLS = ["username", "password", "email", "firstname", "lastname", "studentid"]

def convert_semicolon_to_mahara_csv(src_path: str, dst_path: str) -> int:
    with pathlib.Path(src_path).open("r", encoding="utf-8-sig", newline="") as fin:
        reader = csv.DictReader(fin, delimiter=";")
        missing = [c for c in REQUIRED_COLS if c not in (reader.fieldnames or [])]
        if missing:
            raise ValueError(f"Missing required Mahara provisioning columns: {missing}")
        rows = list(reader)
    with pathlib.Path(dst_path).open("w", encoding="utf-8", newline="") as fout:
        writer = csv.DictWriter(fout, fieldnames=reader.fieldnames, delimiter=",")
        writer.writeheader()
        writer.writerows(rows)
    return len(rows)
