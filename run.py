#!/usr/bin/env python3
"""Run the VHDL testbenches with GHDL.

  python run.py               all tests
  python run.py tb_hamming74  one test
"""
import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent
BUILD = ROOT / "build"
FLAGS = ["--std=08", f"--workdir={BUILD}"]


def ghdl(*args):
    try:
        return subprocess.run(["ghdl", *args], cwd=BUILD).returncode
    except FileNotFoundError:
        sys.exit("ghdl not found: install it and open a new terminal")


def main():
    BUILD.mkdir(exist_ok=True)
    benches = sorted((ROOT / "tb").glob("tb_*.vhd"))
    names = sys.argv[1:] or [b.stem for b in benches]
    sources = [str(p) for p in sorted((ROOT / "rtl").glob("*.vhd")) + benches]
    if ghdl("-a", *FLAGS, *sources):
        sys.exit("compile failed")

    failed = []
    for name in names:
        print(f"\n== {name}")
        bad = ghdl("-e", *FLAGS, name) or ghdl(
            "-r", *FLAGS, name, "--assert-level=error",
            "--ieee-asserts=disable-at-0", f"--wave={name}.ghw")
        print("FAIL" if bad else "PASS")
        if bad:
            failed.append(name)
    print(f"\n{len(names) - len(failed)}/{len(names)} passed")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
