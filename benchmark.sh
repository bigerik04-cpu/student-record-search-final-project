#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
mkdir -p results
for spec in baseline:2 optimized:0 optimized:2 optimized:3; do
  src=${spec%:*}; level=${spec#*:}; exe="results/${src}_O${level}"
  gcc -std=c11 -Wall -Wextra -Werror -pedantic -O"$level" "$src.c" -o "$exe"
  "$exe" > "$exe.csv"
done
for src in baseline optimized; do gcc -std=c11 -O2 -S -masm=intel "$src.c" -o "results/$src.s"; done
python3 - <<'PY'
import csv, pathlib
files=list(pathlib.Path('results').glob('*_O*.csv'))
rows=[[(r['records'],r['checksum']) for r in csv.DictReader(p.open())] for p in files]
assert all(r==rows[0] for r in rows), 'Checksum mismatch'
print('All benchmark checksums agree.')
PY
