# AI Audit Log

Project 4, Operating Systems: Linux System Administration, Automation, and Development Environment

This log records how AI tools were used in this project. It supports the mandatory AI-use declaration in `Final_Report.docx`.

| Item | Details |
|---|---|
| Team members | Mahmoud Mohamed Hamdy (224101560), Youssef Mahmoud Salah (224101567) |
| AI tool | Claude (model Claude Opus 5.5), used through Claude Code in VS Code |
| Other AI tools | None, according to the team |
| Conversation date | 14 and 15 December 2026 |
| Basis for AI use | The section "Permitted use of AI tools" in the project brief |

## 1. State of the project before this conversation

These files already existed when the conversation started:

- `scripts/01_files.sh` to `scripts/06_menu.sh`
- the Python, C, C++, Java and Bash programs in `programs/`
- `.gitignore`, `.gitattributes` and `study/CHECKLIST.md`

The files were created before this conversation, so the conversation itself does not show how they were written. There is other evidence of earlier AI use:

- Screenshot `5.3a_status_diff_before_commit.png` shows an earlier log, `docs/AI_USAGE_LOG.md`. Its entries 5 to 9 say that Claude (Claude Code):
  - wrote the Python, C, C++, Java and Bash programs
  - ran the scripts and programs in the virtual machine and captured the screenshots
  - wrote an Arabic study guide, a writing guide and that log
  - set up Git, ran the commits, branches, merge and conflict resolution, and captured the screenshots
  - wrote the README and the final report
- Screenshot `5.3b_script_change_diff_commit.png` shows a commit made with the message text `$AI`, which adds the line `Co-Authored-By: Claude Opus 5.5`. Screenshot `5.2b_git_add_commit_log.png` shows the same text used for the commits that added the six scripts and the programs.

Entries 1 to 4 of the earlier log are not visible in the screenshot and are not included here.

Statement by the team (15 December 2026): both members wrote the six scripts together and edited all of the code by hand. Claude did the remaining work. The team also states that it took the 24 screenshots of 14 December itself. The earlier log says that Claude captured them.

The statement and the earlier log differ on who took the screenshots. Both are recorded here. The team replaced the earlier log with this one and removed it from the current files. It is still in the Git history of OS-Project (`docs/AI_USAGE_LOG.md`, commit 1bd7634).

## 2. Record of AI assistance

| No. | What the team asked (original words) | What Claude did | Files changed |
|---|---|---|---|
| 1 | `Project_4_Operating_Systems.pdf` | Read the brief and the existing files. Ran the scripts and programs on a temporary copy in Ubuntu 24.04 (WSL) and compared the results with the brief. Findings are in section 3. | None |
| 2 | كلمني عربي ("Talk to me in Arabic") | Repeated the review in Arabic. | None |
| 3 | virtual machine | Checked whether the computer can run a virtual machine. Explained how to set up Ubuntu in VirtualBox, install the tools and copy the project into it. | None |
| 4 | انت اقرا ال ... وشوف انا عملت اي ("Read the folder and see what I have done") | Summarised what each script does and what was missing. Read the settings of the existing virtual machine without opening it. | None |
| 5 | الدكتور قال ممكن نستخدم ال ai فاي؟ ("What did the instructor say we can use AI for?") | Summarised the AI policy in the brief. | None |
| 6 | تمام جهز ملف ال ai_audi_log ... و اعمل الي ناقص + عدل ال checklist ("Prepare the AI log, do what is missing, update the checklist") | Wrote this log, the README and a report template with empty fields. Updated the checklist. | `docs/ai_audit_log.md`, `docs/Final_Report.docx`, `README.md`, `study/CHECKLIST.md` |
| 7 | الكود كامل من التيم ("All the code is from the team"), followed by the team names and IDs | Added this information to the documents. The statement about the code was later removed, because it did not match the screenshots (see entry 8 and section 1). | `docs/ai_audit_log.md`, `docs/Final_Report.docx`, `README.md`, `study/CHECKLIST.md` |
| 8 | انا هستخدمك انت تراجع الكود و تتاكد ان كل حاجه تمام ... ("I will use you to review the code and make sure everything is fine") | Reviewed the scripts with ShellCheck (no warnings) and tested failure cases on a temporary copy. Checked the 24 screenshots and the local Git history. Corrected the statement about who wrote the code. | `docs/ai_audit_log.md`, `docs/Final_Report.docx`, `study/CHECKLIST.md` |
| 9 | The team answered questions about the blanks in this log and asked Claude to fix the five problems in the code, test everything in the virtual machine and write a full study guide | Changed four scripts (section 3). Ran 25 checks in a temporary folder in the virtual machine: all passed. Wrote an Arabic study guide. Added the team's answers to this log and the report. | `scripts/02_search.sh`, `scripts/04_sysinfo.sh`, `scripts/05_backup.sh`, `scripts/06_menu.sh`, `study/Study_Guide_AR.pdf`, `study/claude_vm_test_2026-12-15.png`, `study/CHECKLIST.md`, `docs/ai_audit_log.md`, `docs/Final_Report.docx` |
| 10 | مهو هنا في الصور اهو ولو في حاجه ناقصة جربها انت ("The screenshots are here, and if anything is missing, try it yourself"), then "leave the old ones as they are" | Placed the 24 existing screenshots in the report with captions. Empty space at the bottom was cut from the copies in the report; the original files were not changed. Captured one missing screenshot in the virtual machine, with the Ubuntu and tool versions. Copied the Git commands in section 4 of the report from the screenshots. | `screenshots/2_environment.png`, `docs/Final_Report.docx`, `docs/ai_audit_log.md`, `study/CHECKLIST.md` |
| 11 | Final_Report.docx عدل هنا كل حاجه و حط الصور و كل حاجه ("Edit everything in Final_Report.docx and add the screenshots and everything") | Wrote the introduction, the explanations, the command and language tables, the problems table and the conclusion, based on the scripts, the screenshots and this log. Left the date, the team's review answer and the signatures empty. | `docs/Final_Report.docx`, `docs/ai_audit_log.md`, `study/CHECKLIST.md` |
| 12 | FILL IN اي ناقص عشان ارد ("What is missing in FILL IN, so I can answer"), then اعمل انت وانقل علي ال vm ("You do it, and move it to the VM") | Listed the open questions and wrote run instructions for the team. Copied the final scripts, programs, README, `docs/` and `screenshots/` to `~/os-project` in the virtual machine, and restored files that had been deleted there. Ran the fixed scripts and the five programs there: all worked. Did not commit or push. | `docs/Final_Report.docx`, `docs/ai_audit_log.md`, `study/CHECKLIST.md`, and the copy in the virtual machine |
| 13 | مش عايز اي حاجه باللون الاصفر خالص في ال final report ... ("I do not want anything in yellow in the final report, finish it") | Completed the remaining fields of the report and this log from the answers of the team. Left the signatures empty. | `docs/Final_Report.docx`, `docs/ai_audit_log.md`, `study/CHECKLIST.md` |

## 3. What the AI review found

| Finding | Cause | Suggested fix | Status |
|---|---|---|---|
| `01_files.sh` ended with exit status 127 | `tree` was not installed | Install `tree` | Yes, screenshot 4.1a |
| `03_permissions.sh` showed 777 for every file | The project was on the Windows drive, where `chmod` had no effect | Run it from a folder on the Linux disk | Yes, screenshot 4.3a |
| The C, C++ and Java programs could not be tested | `gcc`, `g++` and the JDK were not installed | Install `build-essential` and `default-jdk` | Yes, screenshots 5.1a and 5.1b |
| `02_search.sh` says "Report saved" and returns 0 even when the report cannot be written | The status of `tee` is not checked | Check the status before printing the message | Fixed by Claude on 15 December 2026 at the team's request, then tested |
| `04_sysinfo.sh` reports success even when one command fails | Each section ends with `echo`, which always succeeds | Keep the status of the command in `section` | Fixed by Claude on 15 December 2026 at the team's request, then tested |
| `06_menu.sh` prints "[OK] The task finished successfully" after a cancelled delete | Cancelling returns 0 | Use a separate message for a cancelled task | Fixed by Claude on 15 December 2026 at the team's request, then tested |
| `05_backup.sh list` shows raw `tar` errors for a missing archive | The file is not checked first | Check the file, as `restore` does | Fixed by Claude on 15 December 2026 at the team's request, then tested |
| `02_search.sh` labels the third `wc` number "characters" | `wc` without options counts bytes | Change the label to "bytes" | Fixed by Claude on 15 December 2026 at the team's request, then tested |

On 15 December 2026 Claude ran the fixed scripts and all five programs in the virtual machine (Ubuntu 26.04.1 LTS). All 25 checks passed. The output is in `study/claude_vm_test_2026-12-15.png`.

Not run by Claude in this conversation: the `admin` option of `03_permissions.sh`, because it needs `sudo`. Screenshot 4.3b shows it working.

## 4. What the AI did not do in this conversation

- It did not write a new script or program. It changed four existing scripts (entry 9).
- It did not create a Git repository, commits or a GitHub repository.
- It did not make or change the 24 screenshots of 14 December in `screenshots/`. It captured only `screenshots/2_environment.png` (entry 10) and `study/claude_vm_test_2026-12-15.png` (entry 9).

## 5. Review by the team

| Question | Answer |
|---|---|
| Did we read and understand all AI-assisted material? | Yes, according to the team (15 December 2026) |
| Did we run and test everything ourselves in the virtual machine? | Partly. On 15 December 2026 the team ran all six scripts in the virtual machine, including the `admin` option and menu options 1 to 5. They worked. This was the version before the fixes in entry 9. Claude ran the fixed scripts and the five programs (entry 12). |
| What did we change ourselves? | The team states that it edited all of the code files by hand. |
| Can both members explain every script? | Yes, according to the team |
