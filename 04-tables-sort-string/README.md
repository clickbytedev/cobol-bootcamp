# Module 04 — Tables, SORT & strings

**Goal:** work with arrays (`OCCURS`), sort data (`SORT`), and manipulate text
(`STRING` / `UNSTRING`). These show up constantly in real report programs.

Prereqs: Modules 00–03.

## 1. Tables = COBOL arrays (`OCCURS`)

There's no `[]` literal. You declare a fixed-size repeating field with `OCCURS`:

```
       01  WS-SALES-TABLE.
           05  WS-SALES  PIC 9(5) OCCURS 12 TIMES.
```

`WS-SALES` is now 12 slots. Access one with a **subscript** (1-based!):

```
           MOVE 1000 TO WS-SALES(1)      *> like arr[0] = 1000, but 1-based
           DISPLAY WS-SALES(3)
```

Loop over it with `PERFORM VARYING`:

```
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 12
               ADD WS-SALES(WS-I) TO WS-TOTAL
           END-PERFORM
```

> ⚠️ Subscripts start at **1**, not 0. Off-by-one is the #1 table bug for JS devs.

### Tables of records
Slots can be group items (an array of objects):

```
       01  WS-MONTH-TABLE.
           05  WS-MONTH OCCURS 12 TIMES.
               10  WS-MNAME  PIC X(3).
               10  WS-MSALES PIC 9(6).
```

### SEARCH — find an entry
For a table with an index you can `SEARCH` instead of writing the loop yourself
(linear), or `SEARCH ALL` (binary, needs a sorted table + `KEY`). We use a simple
`PERFORM` search in the example to keep it clear.

## 2. SORT — order your data

The `SORT` verb sorts a whole file using a work file:

```
       FILE-CONTROL.
           SELECT IN-FILE   ASSIGN TO "../data/employees.dat"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT OUT-FILE  ASSIGN TO "../data/by-salary.out"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT WORK-FILE ASSIGN TO "../data/sortwork.tmp".
       ...
       SD  WORK-FILE.        *> SD = Sort Description (like FD, for the work file)
       01  SORT-REC. ...
       ...
           SORT WORK-FILE
               ON DESCENDING KEY SORT-SALARY
               USING IN-FILE
               GIVING OUT-FILE
```

`USING`/`GIVING` is the simple form: COBOL reads `IN-FILE`, sorts by the key(s),
and writes `OUT-FILE`. `ASCENDING`/`DESCENDING` set the direction.

## 3. STRING & UNSTRING — text surgery

**STRING** = concatenate pieces into one field (like template strings):
```
           STRING WS-FIRST DELIMITED BY SPACE
                  " " DELIMITED BY SIZE
                  WS-LAST DELIMITED BY SPACE
               INTO WS-FULLNAME
```
`DELIMITED BY SPACE` stops at the first space (trims padding); `DELIMITED BY SIZE`
takes the whole field literally.

**UNSTRING** = split one field into many (like `.split(",")`):
```
           UNSTRING WS-CSV DELIMITED BY ","
               INTO WS-FIELD-1 WS-FIELD-2 WS-FIELD-3
```

## Run the example

```bash
cd 04-tables-sort-string
cobc -x examples/tables-demo.cob -o tables-demo && ./tables-demo
```

[`examples/tables-demo.cob`](examples/tables-demo.cob) shows `OCCURS`, a loop
total/average, a simple search, and `STRING`/`UNSTRING`.

---

## Exercises

Edit files in `exercises/`, then say **"check 04-E1"** (etc.).

### 04-E1 — Load & use a table
[`exercises/table-stats.cob`](exercises/table-stats.cob): load 6 monthly sales
numbers into an `OCCURS` table, then compute and display the total, the average,
and the highest month.

### 04-E2 — Sort a file
[`exercises/sort-salary.cob`](exercises/sort-salary.cob): sort `employees.dat` by
salary **descending** into `../data/by-salary.out` using the `SORT` verb.

### 04-E3 — Parse & build text
[`exercises/parse-name.cob`](exercises/parse-name.cob): given a CSV string
`"Tjandra,Hans,IT"`, `UNSTRING` it into last/first/dept, then `STRING` a greeting
like `"Hello Hans Tjandra from IT"`.

Solutions in `solutions/`. Try first.
