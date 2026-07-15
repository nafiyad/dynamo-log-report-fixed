#!/bin/bash
set -u

logs_dir=/logs/verifier
ctrf_file="$logs_dir/ctrf.json"
ctrf_tmp="$logs_dir/ctrf.pytest.json"

mkdir -p "$logs_dir"
printf '0\n' > "$logs_dir/reward.txt"
printf '%s\n' '{"results":{"tool":{"name":"pytest"},"summary":{"tests":0,"passed":0,"failed":0,"pending":0,"skipped":0,"other":0,"start":0,"stop":0},"tests":[]}}' > "$ctrf_file"
rm -f "$ctrf_tmp"

pytest /tests/test_outputs.py -rA --ctrf "$ctrf_tmp"
pytest_status=$?

if [ -s "$ctrf_tmp" ] && python3 -c 'import json, sys; json.load(open(sys.argv[1], encoding="utf-8"))' "$ctrf_tmp"; then
  mv "$ctrf_tmp" "$ctrf_file"
  ctrf_valid=1
else
  rm -f "$ctrf_tmp"
  ctrf_valid=0
fi

if [ "$pytest_status" -eq 0 ] && [ "$ctrf_valid" -eq 1 ]; then
  printf '1\n' > "$logs_dir/reward.txt"
fi
