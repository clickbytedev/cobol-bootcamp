# Module 05 — Final project: Monthly Payroll Report 🎓

The capstone. You'll build a complete **batch program** that mirrors real legacy
COBOL maintenance work: read a master file, apply business rules, and produce a
**control-break report** grouped by department with subtotals and a grand total.

Prereqs: Modules 00–04 (this uses something from each).

## Steps

### 05-P1 — Read & understand the design
Read [`DESIGN.md`](DESIGN.md): the record layout, tax brackets, program flow, and
target report. This milestone ticks when you can **explain the flow back to me**
(what SORT does, what a control break is, how subtotals reset).

### 05-P2 — Build it
Open [`exercises/payroll.cob`](exercises/payroll.cob). The DATA DIVISION and the
paragraph skeleton are already there — you fill the logic at each `TODO`. Build in
three passes:
1. Make it **compile** (stubs already do).
2. Get **detail lines** printing (SORT + read loop + CALC-PAY + PRINT-DETAIL).
3. Add the **control-break** subtotals and the grand total.

Run & inspect:
```bash
cd 05-final-project
cobc -x exercises/payroll.cob -o payroll && ./payroll
cat ../data/payroll-report.out
```

### 05-P3 — Make it correct & robust
Your report passes when:
- It matches the layout in `DESIGN.md`.
- **Totals reconcile:** the sum of the department subtotals equals the grand total
  (for gross, tax, and net).
- Edge cases behave: a department with a single employee still prints a subtotal;
  running on an empty input file doesn't crash.

## Expected output (reference)

```
                MONTHLY PAYROLL REPORT
============================================================

DEPARTMENT: FINANCE
  ID     NAME                         GROSS         TAX          NET
  10002  Maria Lopez             7,200.50     1,080.08     6,120.42
  10005  Tom Mueller             6,900.00       690.00     6,210.00
  Dept subtotal:                14,100.50     1,770.08    12,330.42
...
============================================================
  GRAND TOTAL:                  32,500.50     3,610.08    28,890.42
```

A full reference implementation lives in [`solutions/payroll.cob`](solutions/payroll.cob)
— but treat it as the answer key. Build yours first; compare after.

When your version runs and the totals reconcile, tell me **"check 05-P2"** (and
**"check 05-P3"** once edge cases are handled). That's graduation. 🎉

## After this
You'll have touched the full toolkit a legacy COBOL maintainer uses daily:
fixed-format source, `PIC`/`V99` money math, `EVALUATE` business rules, `PERFORM`
structure, sequential file I/O, `SORT`, and control-break reporting. From here,
the real-world next steps are: reading large unfamiliar programs, `COPY` books
(shared record layouts), and the mainframe job-control (JCL) that schedules these
programs — say the word and I'll add a bonus module on any of them.
