# Optimizing a Student Record Search System in C
Final Project Part 3 — Erik Contreras

The baseline uses a linked list and linear search; the optimized implementation uses a sorted contiguous array and binary search. Both use identical deterministic records and queries (100 hits, 100 misses).

## Build and run
Requires GCC, a POSIX environment (Linux, macOS or Windows WSL), Bash and Python 3.
```sh
gcc -std=c11 -Wall -Wextra -O2 baseline.c -o baseline
gcc -std=c11 -Wall -Wextra -O0 optimized.c -o optimized_O0
gcc -std=c11 -Wall -Wextra -O2 optimized.c -o optimized_O2
gcc -std=c11 -Wall -Wextra -O3 optimized.c -o optimized_O3
./baseline
./optimized_O2
bash benchmark.sh
```
Output columns: records, median_ns_per_query, checksum. Two warmups and seven measured trials per size; setup excluded. The script verifies matching checksums and exports assembly.

## Measured results
GCC 14.2, Linux x86-64 AMD EPYC 9V74 cloud environment, not the student's PC.

| Records | Baseline O2 ns | Optimized O2 ns | Speedup |
|---:|---:|---:|---:|
| 1000 | 871.215 | 11.620 | 75.0x |
| 10000 | 11217.215 | 14.720 | 762.0x |
| 100000 | 91530.860 | 17.675 | 5178.5x |
| 1000000 | 1044562.100 | 21.080 | 49552.3x |

Results vary by machine. Cache effects are inferred, not directly measured. The array is sorted at construction; arbitrary unsorted input would require sorting. All normal and checksum-error paths release allocated storage.
