# Linux Project

Bash automation scripts and small programs in five languages, built and
tested on Ubuntu for the Operating Systems course.

## Scripts

| Script | What it does |
|---|---|
| `scripts/01_files.sh` | Creates, copies, moves, renames and removes test files |
| `scripts/02_search.sh [WORD]` | Searches files and text, saves a report |
| `scripts/03_permissions.sh` | Shows chmod and user/group information |
| `scripts/04_sysinfo.sh` | Saves a system information report |
| `scripts/05_backup.sh backup DIR` | Makes a dated backup; also `list` and `restore` |
| `scripts/06_menu.sh` | Menu that runs the tasks above |

Everything the scripts create stays inside this folder
(`test_area/`, `reports/`, `backups/`, `restored/`).

## Programs

| Language | Run it from its folder |
|---|---|
| Python | `python3 main.py` |
| C | `gcc main.c -o main && ./main` |
| C++ | `g++ main.cpp -o main && ./main` |
| Java | `javac Main.java && java Main` |
| Bash | `bash script.sh` |

Prepared by the team and Claude (AI tool). Details are in `docs/AI_USAGE_LOG.md`.
