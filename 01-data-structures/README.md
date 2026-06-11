# Module 01 — Data structures

**Goal:** declare data the COBOL way. This is the biggest mindset shift from JS:
you describe **exactly** how every piece of data is shaped *before* using it.

Read [`docs/cheatsheet.md`](../docs/cheatsheet.md) alongside this.

## 1. WORKING-STORAGE: where variables live

In JS you declare a variable wherever. In COBOL, almost all variables live in one
place — the `WORKING-STORAGE SECTION` of the `DATA DIVISION`:

```
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-COUNTER   PIC 9(3)   VALUE 0.
       01  WS-NAME      PIC X(20)  VALUE "Hans".
```

- `01` = level number (top-level item).
- `PIC` = "picture" = the shape of the data.
- `VALUE` = initial value (like `let x = 0`).
- `WS-` prefix is a common convention meaning "working-storage".

## 2. The PIC clause — shape of data

| Symbol | Means | Example | Holds |
|--------|-------|---------|-------|
| `9` | one numeric digit | `PIC 9(4)` | `0000`–`9999` |
| `X` | one character | `PIC X(10)` | any 10 chars |
| `S` | sign | `PIC S9(4)` | can be negative |
| `V` | implied decimal | `PIC 9(4)V99` | `1234.56` stored without a real dot |

`9(4)` is shorthand for `9999`. `X(10)` = `XXXXXXXXXX`.

## 3. Why `V` matters (money math)

JS uses floating point, so `0.1 + 0.2 !== 0.3`. COBOL's `V` gives **exact
fixed-point decimals** — that's *why* banks still run COBOL. `PIC 9(6)V99` is a
value up to `999999.99`, stored exactly.

## 4. Group items — COBOL's "objects"

Lower-numbered levels contain higher-numbered ones:

```
       01  WS-CUSTOMER.
           05  WS-CUST-ID     PIC 9(5).
           05  WS-CUST-NAME   PIC X(20).
           05  WS-BALANCE     PIC 9(6)V99.
```

`WS-CUSTOMER` is a **group item** (like a JS object); the `05` fields are its
properties. You can `MOVE` or `DISPLAY` the whole group at once.

## 5. Numeric editing — formatting for humans

Stored numbers are raw. To *display* `1234.5` as `$1,234.50` you move it into an
**edited** field:

```
       01  WS-RAW       PIC 9(6)V99  VALUE 1234.50.
       01  WS-PRETTY    PIC $$$,$$9.99.
       ...
           MOVE WS-RAW TO WS-PRETTY.
           DISPLAY WS-PRETTY.      *> shows  $1,234.50
```

## Run the example

```bash
cd 01-data-structures
cobc -x examples/data-demo.cob -o data-demo && ./data-demo
```

Read every commented line in [`examples/data-demo.cob`](examples/data-demo.cob).

---

## Exercises

Edit the files in `exercises/`, then tell me **"check 01-E1"** (etc.).

### 01-E1 — Declare correctly
Open [`exercises/declare.cob`](exercises/declare.cob). Declare variables with the
right `PIC` for: a 5-digit employee ID, a 25-char name, and a balance up to
`9999.99`. Give them sensible `VALUE`s and `DISPLAY` each.

### 01-E2 — Arithmetic with COMPUTE
Open [`exercises/compute.cob`](exercises/compute.cob). Given an hourly rate and
hours worked, compute gross pay with `COMPUTE`. Keep cents exact (use `V99`).

### 01-E3 — Group item + editing
Open [`exercises/invoice.cob`](exercises/invoice.cob). Build a `WS-INVOICE` group
(id, item name, quantity, unit price), compute the line total, and display it
formatted as currency using an edited `PIC`.

Solutions live in `solutions/` — try first, then compare.
