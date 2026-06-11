# COBOL Bootcamp 🪙

A hands-on, project-based bootcamp to take you from zero to **maintaining real
legacy COBOL systems** (banking / insurance / enterprise batch jobs).

Built for someone who already knows **JavaScript** — every concept is explained
by comparison to what you already know.

> Compiler: **GnuCOBOL** (`cobc`) · Format: **fixed-format** (columns 7–72, the
> mainframe-era style you'll meet in legacy code) · Materials: English.

---

## How this bootcamp works

1. Each module is a numbered folder with its own `README.md`.
2. Inside each module:
   - `examples/` — finished programs you **read and run** to see a concept.
   - `exercises/` — problems **you solve**.
   - `solutions/` — answer keys you open **only after trying**.
3. You write your solution, then tell me *"check module X exercise Y"*.
4. I compile & run it. If correct ✅, I tick it in [`PROGRESS.md`](PROGRESS.md)
   — that file is your **save game / checkpoint**.

---

## Learning path

| # | Module | What you'll be able to do |
|---|--------|---------------------------|
| 00 | [Setup & Hello World](00-setup/) | Compile and run COBOL; understand the 4 DIVISIONs |
| 01 | [Data structures](01-data-structures/) | `PIC`, level numbers, `WORKING-STORAGE`, numeric editing |
| 02 | [Control flow](02-control-flow/) | `IF`, `EVALUATE`, `PERFORM` loops, paragraphs |
| 03 | [File handling](03-file-handling/) | Read/write sequential & indexed files (the heart of legacy COBOL) |
| 04 | [Tables, SORT & strings](04-tables-sort-string/) | Arrays, `OCCURS`, `SORT`, `STRING`/`UNSTRING` |
| 05 | [Final project](05-final-project/) | A complete batch system (payroll / inventory) |

Supporting material: [`docs/cheatsheet.md`](docs/cheatsheet.md) — COBOL ↔ JS quick reference.

---

## Setup (do this first)

```bash
# Install the GnuCOBOL compiler
brew install gnucobol

# Verify
cobc --version
```

Then head to [`00-setup/`](00-setup/) and compile your first program.

### How to compile & run (you'll use this constantly)

```bash
# -x  = build an executable program (not a linkable module)
# -free is NOT used here — we write fixed-format on purpose.
cobc -x -free=no hello.cob -o hello
./hello
```

A shortcut you can copy: `cobc -x yourfile.cob -o yourprog && ./yourprog`

---

## Progress

See [`PROGRESS.md`](PROGRESS.md). Don't edit the checkboxes yourself — I tick them
when an exercise is verified, so the file stays an honest record of what you've
actually proven you can do.
