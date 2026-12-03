#!/usr/bin/env python3
"""Kiểm tra môi trường trước buổi học (chỉ dùng thư viện chuẩn, không cần pip).

    python3 check_setup.py

Kiểm Python, các thư mục của lab, chạy thử pipeline và script hồ sơ dữ liệu một lần.
In OK cho từng mục; mục nào THIẾU thì làm theo gợi ý kèm theo.
"""
from __future__ import annotations

import sqlite3
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent


def kiem(ten: str, ok: bool, goi_y: str = "") -> bool:
    print(f"  [{'OK' if ok else 'THIẾU'}] {ten}" + ("" if ok else f"  → {goi_y}"))
    return ok


def chay(*args: str) -> subprocess.CompletedProcess:
    return subprocess.run([sys.executable, *args], capture_output=True, text=True, encoding="utf-8", cwd=ROOT)


def main() -> int:
    print("Kiểm tra môi trường Lab Ngày 4")
    v = sys.version_info
    if not kiem(f"Python {v.major}.{v.minor} (cần 3.9+)", v >= (3, 9), "cài Python 3.9 trở lên"):
        return 1
    kiem(f"SQLite {sqlite3.sqlite_version} có sẵn trong Python", True)
    tot = True
    for rel in ("du-lieu/chuyen_di_10_dong.csv", "du-lieu/chuyen_di_tuan48.csv", "du-lieu/thanh_toan_tuan48.csv",
                "du-lieu/sql", "bo-thuc-hanh/HUONG-DAN.md", "bo-thuc-hanh/bo-sung/scripts/profile.py",
                "capstone/skills/caseco-dq-profile/SKILL.md", "ngay-04/lab-4-skill-off.md"):
        tot &= kiem(rel, (ROOT / rel).exists(), "tải lại repo từ fork của nhóm")
    if not tot:
        return 1
    r = chay("scripts/chay_pipeline.py")
    if not kiem("chạy thử scripts/chay_pipeline.py", r.returncode == 0,
                "xem lỗi bên dưới, rồi chạy: python3 scripts/chay_pipeline.py"):
        print(r.stdout[-2000:] + r.stderr[-2000:])
        return 1
    r = chay("-I", "-X", "utf8", "bo-thuc-hanh/bo-sung/scripts/profile.py", "du-lieu/chuyen_di_10_dong.csv")
    if not kiem("chạy thử script hồ sơ dữ liệu trên file 10 dòng", r.returncode == 0,
                "xem lỗi bên dưới"):
        print(r.stdout[-2000:] + r.stderr[-2000:])
        return 1
    print("Sẵn sàng. Mở docs/lab/huong-dan-hoc-vien-ngay-4.html trong trình duyệt khi vào lab.")
    print("Chọn công cụ và thử đọc CSV, chạy Python theo bo-thuc-hanh/HUONG-DAN.md.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
