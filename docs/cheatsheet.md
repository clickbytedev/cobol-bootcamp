# COBOL ↔ JavaScript Cheat Sheet

A fast translation table for a JS developer learning COBOL. Use this as your
quick reference throughout the bootcamp.

## Mental model differences (read this first)

| Idea | JavaScript | COBOL |
|------|-----------|-------|
| Typing | dynamic, inferred | **static, declared up front** via `PIC` |
| Where variables live | anywhere | only in the `DATA DIVISION` (mostly `WORKING-STORAGE`) |
| Numbers | one `number` (float) | **you choose** size & decimals; fixed-point, exact money math |
| Program shape | free-form | **4 fixed DIVISIONs in a fixed order** |
| Code layout | free | **column-sensitive** (fixed-format: areas at cols 8 & 12) |
| Functions | `function`, arrow fns | **paragraphs** invoked with `PERFORM` |
| String | `"text"` flexible length | fixed-length `PIC X(n)`, space-padded |

## The 4 DIVISIONs (always this order)

```
       IDENTIFICATION DIVISION.   *> program name / metadata
       ENVIRONMENT DIVISION.      *> machine & file connections
       DATA DIVISION.             *> all variable declarations
       PROCEDURE DIVISION.        *> the actual logic (like your function body)
```

## Declaring data — `PIC` clause

| You want | COBOL | JS analogy |
|----------|-------|-----------|
| Text, 20 chars | `PIC X(20)` | `let s = "..."` (but fixed length) |
| Integer, 5 digits | `PIC 9(5)` | `let n = 0` (unsigned int) |
| Signed integer | `PIC S9(5)` | can be negative |
| Money 9999.99 | `PIC 9(4)V99` | `V` = implied decimal point |
| Displayable money | `PIC $$,$$9.99` | formatted output string |

`05 CUSTOMER-NAME PIC X(20).` — the `05` is a **level number** (nesting depth),
like an object key's depth. `01` = top-level record, higher numbers = fields inside.

```
       01  CUSTOMER.                 *> like an object
           05  CUST-ID    PIC 9(5).  *> customer.custId
           05  CUST-NAME  PIC X(20). *> customer.custName
```

## Statements

| JS | COBOL |
|----|-------|
| `x = 5` | `MOVE 5 TO X.` |
| `total = a + b * c` | `COMPUTE TOTAL = A + B * C.` |
| `console.log(x)` | `DISPLAY X.` |
| `x = prompt()` | `ACCEPT X.` |
| `if (a > b) {...} else {...}` | `IF A > B ... ELSE ... END-IF.` |
| `switch(x){...}` | `EVALUATE X WHEN ... END-EVALUATE.` |
| `for (i=0;i<10;i++)` | `PERFORM VARYING I FROM 1 BY 1 UNTIL I > 10` |
| `while(cond)` | `PERFORM UNTIL cond` |
| `myFunc()` | `PERFORM MY-PARAGRAPH.` |
| `return` / end | `STOP RUN.` (ends the program) |

## Comments

- `*>` inline comment (anywhere on the line, modern style)
- `*` in column 7 comments the whole line (classic legacy style)

## Gotchas that bite JS devs

- **Every statement-group ends with a period `.`** — a misplaced period changes scope. Treat it like a `}` you can't see.
- **Strings are space-padded** to their full `PIC X(n)` length. `"AB"` in `PIC X(5)` is `"AB   "`.
- **No implicit type coercion you can rely on** — moving text into a numeric field is an error/garbage.
- **Column rules matter** in fixed-format. Code in the wrong column won't compile.
