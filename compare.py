#!/usr/bin/env python3
"""Run checkov and tfscan with the same check list and diff their results exactly.

usage: compare.py -d DIR [--check IDS] [--tfscan BIN] [--checkov BIN] [--checkov-json FILE] [--show N]

--checkov-json reuses a saved checkov report (it must cover the same directory) instead of
running checkov again.
"""
import argparse
import collections
import json
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))


def checkov_results(data, checks):
    reports = data if isinstance(data, list) else [data]
    out = collections.Counter()
    for report in reports:
        if report.get("check_type", "terraform") not in ("terraform", "terraform_json"):
            continue
        results = report.get("results", {})
        for key, verdict in (("passed_checks", "PASSED"), ("failed_checks", "FAILED"), ("skipped_checks", "SKIPPED")):
            for r in results.get(key, []):
                if r["check_id"] in checks:
                    out[(r["check_id"], verdict, r["file_path"].lstrip("/"), r["resource"])] += 1
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("-d", "--directory", required=True)
    ap.add_argument("--check")
    ap.add_argument("--tfscan", default=os.path.join(HERE, "tfscan"))
    ap.add_argument("--checkov", default=os.path.join(HERE, "..", "venv", "bin", "checkov"))
    ap.add_argument("--checkov-json")
    ap.add_argument("--show", type=int, default=40)
    args = ap.parse_args()

    cmd = [args.tfscan, "-d", args.directory, "-o", "lines"]
    if args.check:
        cmd += ["--check", args.check]
    ours_run = subprocess.run(cmd, capture_output=True, text=True)
    if ours_run.returncode not in (0, 1):
        sys.exit(f"tfscan exited {ours_run.returncode}: {ours_run.stderr[-2000:]}")
    ours = collections.Counter()
    for line in ours_run.stdout.splitlines():
        check_id, verdict, path, resource = line.split(" ", 3)
        ours[(check_id, verdict, path, resource)] += 1

    checks = args.check
    if not checks:
        listed = subprocess.run([args.tfscan, "--list"], capture_output=True, text=True, check=True)
        checks = ",".join(listed.stdout.split())
    wanted = set(checks.split(","))

    if args.checkov_json:
        with open(args.checkov_json) as f:
            data = json.load(f)
    else:
        run = subprocess.run(
            [args.checkov, "-d", args.directory, "--framework", "terraform", "terraform_json", "--skip-download",
             "--check", checks, "-o", "json"],
            capture_output=True, text=True)
        data = json.loads(run.stdout)
    theirs = checkov_results(data, wanted)

    matching = ours & theirs
    missing = theirs - ours
    extra = ours - theirs
    total = sum(theirs.values())
    print(f"checkov {total}  tfscan {sum(ours.values())}")
    print(f"matching {sum(matching.values())}  missing {sum(missing.values())}  extra {sum(extra.values())}")

    ids = sorted(wanted)
    print("\nper check: id matching missing extra")
    for check_id in ids:
        count = [sum(n for k, n in c.items() if k[0] == check_id) for c in (matching, missing, extra)]
        print(f"  {check_id} {count[0]} {count[1]} {count[2]}")

    for label, diff in (("missing", missing), ("extra", extra)):
        rows = sorted(diff.elements())
        if rows:
            print(f"\n{label} (first {min(args.show, len(rows))} of {len(rows)}):")
            for row in rows[: args.show]:
                print("  " + " ".join(row))
    sys.exit(0 if not missing and not extra else 1)


if __name__ == "__main__":
    main()
