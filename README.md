# Operating Systems: Project 4

Linux system administration scripts, small programs in five languages, and Git practice on Ubuntu Linux.

**Team:** Mahmoud Mohamed Hamdy (224101560), Youssef Mahmoud Salah (224101567)

## Requirements

```bash
sudo apt update
sudo apt install -y git tree build-essential default-jdk
```

Keep the project on the Linux disk (for example `~/OS`). `chmod` may have no effect in a folder shared with Windows.

## Scripts

Run these from the project folder, starting with `01_files.sh`.

| Script | What it does | Command |
|---|---|---|
| `01_files.sh` | Creates, copies, moves, renames and removes test files | `bash scripts/01_files.sh` |
| `02_search.sh` | Searches and counts text, saves a report | `bash scripts/02_search.sh [word]` |
| `03_permissions.sh` | Shows `chmod`, user and group information | `bash scripts/03_permissions.sh` |
| | Also creates and removes a test user and group (needs `sudo`) | `bash scripts/03_permissions.sh admin` |
| `04_sysinfo.sh` | Saves a system information report | `bash scripts/04_sysinfo.sh` |
| `05_backup.sh` | Backs up a directory | `bash scripts/05_backup.sh backup test_area` |
| | Lists the files in a backup | `bash scripts/05_backup.sh list ARCHIVE` |
| | Restores one file | `bash scripts/05_backup.sh restore ARCHIVE FILE` |
| `06_menu.sh` | Menu for the tasks above | `bash scripts/06_menu.sh` |

The scripts write only to `test_area/`, `reports/`, `backups/` and `restored/` inside the project. Git ignores these folders. The exception is the `admin` option, which adds a test user and group to the system and then removes them.

## Programs

Each program calculates the sum and average of three grades and prints Pass or Fail.

| Language | Commands |
|---|---|
| Python | `cd programs/python && python3 main.py` |
| C | `cd programs/c && gcc main.c -o main && ./main` |
| C++ | `cd programs/cpp && g++ main.cpp -o main && ./main` |
| Java | `cd programs/java && javac Main.java && java Main` |
| Bash | `cd programs/bash && bash script.sh` |

## AI use

AI assistance is recorded in [docs/ai_audit_log.md](docs/ai_audit_log.md).
