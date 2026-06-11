# Module 03 — File handling *(the heart of legacy COBOL)*

**Goal:** read and write data files, and implement the **master–transaction
update** — the pattern behind most legacy batch jobs (payroll runs, end-of-day
banking, billing).

Prereqs: Modules 00–02. This is the module that matters most for your goal.

## Why this is COBOL's whole world

In JS you'd hit a database or parse JSON. Classic COBOL processes **flat files of
fixed-width records**, in a batch, top to bottom. A "record" is just a fixed-layout
line; your `01` group describes its columns exactly.

Our sample file [`../data/employees.dat`](../data/employees.dat) — each line is 43
chars:

```
Columns:  1-5      6-25                26-35       36-43
Field:    ID(9·5)  NAME(X·20)          DEPT(X·10)  SALARY(9(6)V99)
Example:  10001    Hans Tjandra        IT          00650000   -> 6500.00
```

The salary `00650000` has an **implied** 2-decimal point (`V99`), so it reads as
`6500.00`. No real dot is stored — that's the `V`.

## 1. Connecting a file: 3 steps

**(a) SELECT** it in the `ENVIRONMENT DIVISION` (give it a name + path + type):
```
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT EMP-FILE ASSIGN TO "../data/employees.dat"
               ORGANIZATION IS LINE SEQUENTIAL.
```
`LINE SEQUENTIAL` = an ordinary text file, one record per line (easiest, and what
we use here). Other organizations: plain `SEQUENTIAL` (binary), `INDEXED` (keyed,
random access — like a primitive database).

**(b) Describe its record** with an `FD` (File Description) in the `DATA DIVISION`:
```
       FILE SECTION.
       FD  EMP-FILE.
       01  EMP-RECORD.
           05  EMP-ID      PIC 9(5).
           05  EMP-NAME    PIC X(20).
           05  EMP-DEPT    PIC X(10).
           05  EMP-SALARY  PIC 9(6)V99.
```

**(c) OPEN / READ or WRITE / CLOSE** in the `PROCEDURE DIVISION`.

## 2. The read loop (memorize this shape)

```
           OPEN INPUT EMP-FILE
           PERFORM UNTIL WS-EOF = "Y"
               READ EMP-FILE
                   AT END     MOVE "Y" TO WS-EOF
                   NOT AT END PERFORM PROCESS-RECORD
               END-READ
           END-PERFORM
           CLOSE EMP-FILE
```

`AT END` fires when there are no more records — that's your end-of-file signal
(there's no `for...of`; you loop until `AT END`).

## 3. Writing files

```
           OPEN OUTPUT REPORT-FILE     *> create/overwrite
      *>   OPEN EXTEND  REPORT-FILE     *> append instead
           MOVE something TO REPORT-RECORD
           WRITE REPORT-RECORD
           CLOSE REPORT-FILE
```

## 4. Master–transaction update (the big one)

Legacy batch jobs rarely edit a file in place. Instead:

```
  MASTER (old) ──┐
                 ├──► PROGRAM ──► MASTER (new, updated)
  TRANSACTIONS ──┘
```

Read the master and the transactions, apply each transaction (e.g. a raise, a
deposit) to the matching record, and write a fresh master. You'll build a
simplified version in **03-E3**.

## Run the example

```bash
cd 03-file-handling
cobc -x examples/read-employees.cob -o read-employees && ./read-employees
```

Read [`examples/read-employees.cob`](examples/read-employees.cob) — it reads every
record, prints it formatted, and totals the payroll.

> Paths in `ASSIGN TO` are **relative to where you run the program**. Run from
> inside the module folder so `../data/...` resolves correctly.

---

## Exercises

Edit files in `exercises/`, then say **"check 03-E1"** (etc.).

### 03-E1 — Read & filter
[`exercises/list-it.cob`](exercises/list-it.cob): read `employees.dat` and print
only employees in the **IT** department, with a count at the end.

### 03-E2 — Write a report file
[`exercises/payroll-report.cob`](exercises/payroll-report.cob): read the employees
and **write** a text report file `../data/payroll.out`, one formatted line per
employee plus a TOTAL line. (Use `OPEN OUTPUT` / `WRITE`.)

### 03-E3 — Master–transaction update
[`exercises/apply-raise.cob`](exercises/apply-raise.cob): read `employees.dat`
(master) and `../data/raises.dat` (transactions: an ID + a raise amount), add each
raise to the matching employee's salary, and write a new master
`../data/employees-new.dat`. A starter `raises.dat` is provided.

Solutions in `solutions/`. Try first — file I/O takes practice.
