# Review 0 & Hackathon Guide — Project C-015 (Batch B-05)

**Review Window**: Dec 09, 2026 – Dec 15, 2026  
**Team**: 3 Students (Batch B-05)

---

## 1. Suggested 3-Student Team Split

| Member | Owned Modules | Responsibilities |
| :--- | :--- | :--- |
| **Student 1** | `include/student.h`, `src/marks_input.c`, `src/ui_utils.c` | Data structures, validated input handling (Function 1), rule configuration, menu UX |
| **Student 2** | `src/calculator.c`, `src/storage.c`, `tests/test_runner.c` | Best-of-two internal calculation (Function 2), eligibility rules (Function 3), CSV persistence & unit tests |
| **Student 3** | `src/reports.c`, `src/main.c`, `README.md` | Detained list with reasons (Function 4), eligible/sorted lists, ASCII analytics dashboard, file exports |

---

## 2. How This Project Answers All 7 Guide Evaluation Criteria

1. **Problem Understanding**
   - Faculty manually compute best-of-two IA scores and cross-check 75% attendance + 40% internal marks across spreadsheets, which causes calculation errors and delayed detention lists.
   - Our system automates all 4 steps in a single deterministic pipeline.

2. **Presentation Skills (2-Minute Live Demo Script)**
   - **0:00–0:25**: Explain the problem and default rules (IA1/IA2 out of 40, Assignment out of 10, Attendance >= 75%, Internal >= 40%).
   - **0:25–0:50**: Run the app, press **Option 10** to load the 10-student demo batch, and show **Option 3** (Master Sheet highlighting which IA test was picked as Best-of-2).
   - **0:50–1:20**: Show **Option 4** (Detained List with exact reason + deficit + condonation note) and **Option 1** (live-add a new student to prove real-time validation).
   - **1:20–2:00**: Show **Option 5** (Eligible Hall-Ticket List), **Option 8** (Analytics Visualization Dashboard), and **Option 9** (Exported TXT/CSV files).

3. **Impact & Practical Applicability**
   - Eliminates manual internal-marks calculation errors.
   - Gives administrators ready-to-print `data/detained_list.txt` and `data/eligible_list.csv` files, and lets counselors see exact deficits (e.g. "Short by 1.0% attendance — condonable").

4. **Innovation and Creativity**
   - **Condonation Zone Awareness** (65%–74.9% attendance flagged separately from critical <65%).
   - **Configurable Rule Engine** (`Option 11`) so different departments/universities can change IA max marks or attendance cutoffs at runtime and instantly recalculate the whole batch.

5. **Technical Implementation**
   - Clean multi-file C11 architecture with header separation (`include/student.h` + 6 source files in `src/`).
   - Safe input parsing (`fgets` + `strtol`/`strtod`) preventing buffer overflows and `scanf` infinite loops.
   - `qsort` comparators for multi-mode sorting, persistent CSV storage, and unit tests in `tests/test_runner.c`.

6. **Functionality / Working Model**
   - Covers all 4 core functions plus 6 level-up utilities, verified with boundary test cases (`75.0%` vs `74.9%`, `40.0%` vs `39.0%`, `IA1 == IA2` tie-breaking).

7. **UI/UX & Visualization**
   - Color-coded console tables (Green = `ELIGIBLE`, Red = `DETAINED`, Yellow = Detention Reason).
   - Individual bordered Student Eligibility Slip (`Option 7`).
   - ASCII bar charts for pass rate, detention root causes, and attendance band distribution (`Option 8`).
