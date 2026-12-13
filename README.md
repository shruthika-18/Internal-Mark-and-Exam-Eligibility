# Exam Eligibility & Internal Marks System (`Project C-015`)

- **Project Code**: `C-015`
- **Domain**: Education
- **Batch**: `B-05`
- **Team Size**: 3 Students

A modular, menu-driven C11 console application designed to automate internal assessment calculation, exam eligibility verification, detention reporting with exact reasons/deficits, and printable hall-ticket / analytics reports.

---

## Core Requirements Implemented

1. **Function 1 — Enter IA1, IA2, Assignment Marks & Attendance** (`src/marks_input.c`)
   - Input validation prevents out-of-range marks, negative attendance, duplicate roll numbers, or `scanf` infinite-loop crashes.
   - Supports updating existing student records and loading a 10-student demo batch.
2. **Function 2 — Calculate Internal Marks Using Best of Two Tests** (`src/calculator.c`)
   - Computes `best_ia = max(IA1, IA2)` and records which test (`IA1`, `IA2`, or `TIE`) was selected.
   - Computes `total_internal = best_ia + assignment` and percentage `internal_pct`.
3. **Function 3 — Attendance & Internal Marks Rule Engine** (`src/calculator.c`)
   - Verifies both **Attendance >= 75.0%** (configurable) and **Internal Marks >= 40.0%** (configurable).
   - Flags exact `DetentionReason`: `REASON_NONE`, `REASON_LOW_ATTENDANCE`, `REASON_LOW_MARKS`, or `REASON_BOTH`.
4. **Function 4 — List Detained Students with Reason & Deficit** (`src/reports.c`)
   - Prints every detained student with the exact cause, numerical deficit (e.g. `Short by 7.0% att.`), and condonation eligibility (`>= 65%` attendance).

## Level-Up Features (Beyond Core Scope)

- **Printable Eligible Students List**: Hall-ticket approved list (`Option 5`).
- **Multi-Criteria Sorting**: Sort by Internal Marks, Attendance %, or Roll Number (`Option 6`).
- **Individual Eligibility Slip**: Search by Roll No and print a formatted assessment card (`Option 7`).
- **ASCII Visualization Dashboard**: Progress bars for pass/detention rates, root-cause breakdown, attendance band histogram, and class topper summary (`Option 8`).
- **Persistent CSV Storage & File Export**: Auto-saves to `data/students.csv` and exports `data/eligibility_report.txt`, `data/detained_list.txt`, and `data/eligible_list.csv` (`Option 9`).
- **Configurable Rules**: Adjust max IA, max assignment, minimum attendance %, condonation floor %, and minimum internal % live (`Option 11`).

---

## Project Structure

```text
C015-Exam-Eligibility-System/
├── include/
│   └── student.h          # Data structures, constants, and module prototypes
├── src/
│   ├── main.c             # Interactive menu loop and startup auto-load
│   ├── marks_input.c      # Function 1: validated student entry, updates & rule config
│   ├── calculator.c       # Functions 2 & 3: best-of-two calculation & eligibility engine
│   ├── reports.c          # Function 4 + level-up tables, slips, charts & file exports
│   ├── storage.c          # CSV persistence & 10-student demo dataset loader
│   └── ui_utils.c         # Safe line/number input, ANSI console setup & ASCII bars
├── tests/
│   └── test_runner.c      # Automated unit tests for rules, boundaries & CSV round-trip
├── Makefile               # Build & test targets for GCC / Make
├── build.bat              # One-click Windows build & test script (GCC or Clang)
├── README.md
└── HACKATHON_PITCH.md     # Review 0 guide mapped to all 7 evaluation criteria
```

---

## How to Build & Run

### Option A: Windows (`build.bat`)
If you have MinGW-w64 (`gcc`) or LLVM (`clang`) installed:
```bat
build.bat
c015_exam_system.exe
```

If you don't have GCC installed yet on Windows, you can install MSYS2/MinGW or WinLibs GCC via `winget`:
```powershell
winget install BrechtSanders.WinLibs.POSIX.UCRT
```
*(Restart your terminal after installing, then run `.\build.bat`.)*

### Option B: Linux / macOS / MSYS2 (`make`)
```bash
make
make test
./c015_exam_system
```

### Option C: Direct `gcc` Command
```bash
gcc -std=c11 -Wall -Wextra -O2 -Iinclude src/main.c src/marks_input.c src/calculator.c src/reports.c src/storage.c src/ui_utils.c -o c015_exam_system
```
