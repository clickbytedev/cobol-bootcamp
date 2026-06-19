# COBOL Bootcamp

A hands-on, project-based bootcamp to take you from zero to **maintaining real
legacy COBOL systems** (banking / insurance / enterprise batch jobs).

Concepts are explained by comparison to modern languages like JavaScript — so
even if you're new to programming, every idea is anchored to something familiar.

> Compiler: **GnuCOBOL** (`cobc`) · Format: **fixed-format** (columns 7–72, the
> mainframe-era style you'll meet in legacy code)

---

## Quick start (do this first)

### 1 — Install the GnuCOBOL compiler

**macOS**
```bash
brew install gnucobol
```

**Ubuntu / Debian**
```bash
sudo apt-get install gnucobol
```

**Verify the install**
```bash
cobc --version
# Expected output: cobc (GnuCOBOL) 3.x.x
```

### 2 — Clone this repo

```bash
git clone https://github.com/clickbytedev/cobol-bootcamp.git
cd cobol-bootcamp
```

### 3 — Make the helper script executable

```bash
chmod +x run.sh
```

---

## How to run a COBOL program

This repo includes a small helper script `run.sh` that compiles and runs any
`.cob` file in one command:

```bash
./run.sh path/to/yourfile.cob
```

**Example:**
```bash
./run.sh 00-setup/hello.cob
```

What `run.sh` does:
1. Compiles your `.cob` file with `cobc -x`
2. Puts the compiled binary in the `output/` folder (so it stays out of your way)
3. Runs the binary immediately

> You can also omit the `.cob` extension — `./run.sh 00-setup/hello` works too.

### Running manually (optional, if you want to understand the steps)

```bash
# Step 1: compile
cobc -x hello.cob -o hello

# Step 2: run
./hello
```

---

## How this bootcamp works

1. Each module is a numbered folder with its own `README.md` — **start there**.
2. Inside each module you'll find:
   - `examples/` — finished programs you **read and run** to understand a concept.
   - `exercises/` — problems **you solve**.
   - `solutions/` — answer keys you open **only after trying**.
3. Work through the exercises in order. Check your own answer against `solutions/`
   when you're done.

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

> **Start here →** [`00-setup/README.md`](00-setup/README.md)

---

## Fixed-format columns (important!)

Legacy COBOL is **column-sensitive**. Each line is divided into zones:

```
Columns: 1......6  7  8...11  12...................72
         |seq no | * | Area A | Area B              |
                  ^
                  Column 7: put * here to write a comment
```

- **Area A (cols 8–11):** DIVISION/SECTION headers, paragraph names, top-level (`01`/`77`) numbers.
- **Area B (cols 12–72):** everything else — statements, lower level numbers.

The files in this repo are already formatted correctly. When you write your own
code, indent with **7 spaces** for Area A items and **11 spaces** for statements.

---

## Reference

[`docs/cheatsheet.md`](docs/cheatsheet.md) — COBOL quick-reference card.
