# Advent of Code 2025

Day 2: Gift Shop. Solution in x86-64 NASM assembly for Linux.

## Problem

Given a list of ID ranges (comma-separated, `lo-hi` format), find and sum all invalid IDs — numbers whose decimal digits consist of some sequence repeated exactly twice (e.g. `55`, `6464`, `123123`).

## Build

Requires `nasm` and `ld` (binutils).

```sh
make
```

## Run

```sh
./aoc2025-day2 < input.txt
```

## Example

```
11-22,95-115,998-1012,1188511880-1188511890,222220-222224,
1698522-1698528,446443-446449,38593856-38593862,565653-565659,
824824821-824824827,2121212118-2121212124
```

Expected output: `1227775554`

## License

BSD 2-Clause — see [LICENSE](LICENSE).
