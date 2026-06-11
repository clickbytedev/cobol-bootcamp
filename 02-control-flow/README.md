# Module 02 — Control flow

**Goal:** make decisions and repeat work — `IF`, `EVALUATE`, `PERFORM` loops, and
splitting logic into paragraphs (COBOL's functions).

Prereq: Modules 00–01. Keep [`docs/cheatsheet.md`](../docs/cheatsheet.md) open.

## 1. Conditions & IF

```
           IF WS-AGE >= 18
               DISPLAY "Adult"
           ELSE
               DISPLAY "Minor"
           END-IF
```

Notes for a JS dev:
- Operators are words *or* symbols: `>`, `<`, `=`, `>=`, `<=`, and `NOT =`.
  You can also write `IS GREATER THAN`, `IS EQUAL TO`, etc.
- Combine with `AND` / `OR`.
- **`END-IF` closes the block** (like `}`). Prefer it — it avoids the classic
  "where does the period go" bug. Inside an `IF ... END-IF`, statements do **not**
  each take a period; only the whole sentence does (or none if `END-IF` is used).
- `=` is comparison here (there's no assignment with `=`; you use `MOVE`/`COMPUTE`).

### Condition names (88-levels) — very COBOL, very common in legacy code
Instead of magic values, legacy code names conditions with level `88`:

```
       01  WS-STATUS    PIC X.
           88  IS-ACTIVE   VALUE "A".
           88  IS-CLOSED   VALUE "C".
       ...
           IF IS-ACTIVE
               DISPLAY "Account is active"
           END-IF
```

`88` items are boolean flags tied to values — you'll see them everywhere.

## 2. EVALUATE — switch on steroids

```
           EVALUATE WS-SCORE
               WHEN 90 THRU 100   DISPLAY "A"
               WHEN 80 THRU 89    DISPLAY "B"
               WHEN 70 THRU 79    DISPLAY "C"
               WHEN OTHER         DISPLAY "F"
           END-EVALUATE
```

`THRU` gives ranges; `WHEN OTHER` is the `default`. No fall-through/`break`
needed — each `WHEN` is independent.

## 3. PERFORM — loops & function calls

`PERFORM` does two jobs:

**(a) Call a paragraph (like calling a function):**
```
           PERFORM PRINT-HEADER.
```

**(b) Loop:**
```
           PERFORM 3 TIMES               *> repeat fixed count
               DISPLAY "tick"
           END-PERFORM

           PERFORM UNTIL WS-DONE = "Y"   *> like while(!done)
               ...
           END-PERFORM

           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 5
               DISPLAY WS-I              *> like for(i=1;i<=5;i++)
           END-PERFORM
```

You can also `PERFORM paragraph-name UNTIL ...` to loop a paragraph — the
backbone of batch programs ("process each record until end of file").

## 4. Paragraphs = structured programming

A paragraph is a named block of statements in the `PROCEDURE DIVISION`. Name it
in Area A (col 8), `PERFORM` it from elsewhere. This is how COBOL programs stay
organized — `main` drives a sequence of `PERFORM`s.

```
       PROCEDURE DIVISION.
       MAIN-LOGIC.
           PERFORM PRINT-HEADER
           PERFORM PROCESS-DATA
           STOP RUN.

       PRINT-HEADER.
           DISPLAY "=== Report ===".

       PROCESS-DATA.
           DISPLAY "...working...".
```

## Run the example

```bash
cd 02-control-flow
cobc -x examples/control-demo.cob -o control-demo && ./control-demo
```

Read every comment in [`examples/control-demo.cob`](examples/control-demo.cob).

---

## Exercises

Edit files in `exercises/`, then say **"check 02-E1"** (etc.).

### 02-E1 — Branching
[`exercises/grade.cob`](exercises/grade.cob): read a numeric score (it's
pre-filled; change the `VALUE` to test) and print a letter grade A–F using
`EVALUATE` with `THRU` ranges. Bonus: add an `88`-level flag `IS-PASSING`
(score ≥ 60) and use it.

### 02-E2 — Loops
[`exercises/loops.cob`](exercises/loops.cob): use `PERFORM VARYING` to print the
multiplication table of 7 (7×1 … 7×12), and separately compute the sum 1..100
with a loop. Display both.

### 02-E3 — Paragraphs
[`exercises/report.cob`](exercises/report.cob): refactor a flat program into
three paragraphs — `PRINT-HEADER`, `PRINT-BODY`, `PRINT-FOOTER` — driven by a
`MAIN-LOGIC` paragraph that `PERFORM`s them in order.

Solutions in `solutions/`. Try first.
