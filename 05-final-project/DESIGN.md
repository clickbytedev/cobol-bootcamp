# 05-P1 — Design document: Monthly Payroll Report

This is the design you implement in 05-P2/P3. Read it, then build `payroll.cob`.
(In a real shop, *writing this doc first* is the job — design before code.)

## Purpose
Read the employee master file, compute each person's tax and net pay, and produce
a printed **report grouped by department**, with per-department subtotals and a
grand total. This is a classic COBOL **batch + control-break report**.

## Inputs
- `../data/employees.dat` — master file, 43-char records:

| Field   | PIC        | Cols  |
|---------|------------|-------|
| ID      | `9(5)`     | 1–5   |
| NAME    | `X(20)`    | 6–25  |
| DEPT    | `X(10)`    | 26–35 |
| SALARY  | `9(6)V99`  | 36–43 | (monthly gross)

## Output
- `../data/payroll-report.out` — formatted text report.

## Business rules
**Tax brackets** (on monthly gross):

| Gross            | Rate |
|------------------|------|
| ≤ 5,000.00       | 5%   |
| 5,000.01–7,000.00| 10%  |
| > 7,000.00       | 15%  |

- `tax = gross × rate` (rounded to cents).
- `net = gross − tax`.

## Program flow
1. **SORT** the master by `DEPT` ascending, then `ID` ascending → a sorted work file.
2. Read the sorted file top to bottom (the **control-break** loop):
   - On a **new department**, print the previous department's subtotal (if any),
     then a new department header.
   - For each employee: compute tax & net, print a detail line, add to the
     department and grand-total accumulators.
3. After the last record, print the final department subtotal and the grand total.

## Report layout (target)
```
                MONTHLY PAYROLL REPORT
============================================================
DEPARTMENT: FINANCE
  ID     NAME                       GROSS          TAX          NET
  10002  Maria Lopez            7,200.50     1,080.08     6,120.42
  10005  Tom Mueller            6,900.00       690.00     6,210.00
  Dept subtotal:              14,100.50     1,770.08    12,330.42
...
============================================================
  GRAND TOTAL:                32,500.50     ...          ...
```

## Pieces you'll reuse from earlier modules
- Module 01: `PIC`, `V99`, numeric editing (`Z,ZZZ,ZZ9.99`).
- Module 02: `EVALUATE TRUE` for the tax brackets; `PERFORM` loop.
- Module 03: `OPEN`/`READ`/`WRITE`/`CLOSE`, the read loop with `AT END`.
- Module 04: `SORT ... ON ASCENDING KEY ... USING ... GIVING ...`.

## Milestones
- **05-P1** This design (✅ once you can explain the flow back to me).
- **05-P2** A working `payroll.cob` that produces the report.
- **05-P3** Handles edge cases (empty input, a department with one employee) and
  the report totals reconcile (sum of dept subtotals == grand total).
