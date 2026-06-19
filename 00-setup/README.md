# Module 00 — Setup & Hello World

**Goal:** get the compiler working and understand the skeleton every COBOL
program shares.

## 1. Install GnuCOBOL

```bash
brew install gnucobol
cobc --version    # should print a version, e.g. "cobc (GnuCOBOL) 3.x"
```

## 2. Understand fixed-format columns

Legacy COBOL is **column-sensitive**. Each line is divided into areas:

```
Columns: 1......6 7 8...11 12...................72
         |seq no | | Area A | Area B ...           |
                 ^
                 indicator column (* = comment line)
```

- **Area A (cols 8–11):** DIVISION/SECTION headers, paragraph names, `01`/`77` level numbers.
- **Area B (cols 12–72):** everything else — statements, lower level numbers.

In this bootcamp every file is already laid out correctly. When you write your
own, keep DIVISION headers at column 8 and statements at column 12. (Tip: 7
spaces of indent = Area A, 11 spaces = Area B.)

## 3. Run the example

From the **root of the repo**, use the `run.sh` helper:

```bash
./run.sh 00-setup/hello.cob
```

Or compile manually if you want to see the steps:

```bash
cd 00-setup
cobc -x hello.cob -o hello
./hello
```

Read [`hello.cob`](hello.cob) — every line is commented. Notice the **4 DIVISIONs**.

### The skeleton, in JS terms

```
       IDENTIFICATION DIVISION.   *> "this program is called HELLO"
       PROGRAM-ID. HELLO.

       PROCEDURE DIVISION.        *> the body — like the inside of main()
           DISPLAY "Hello".       *> console.log("Hello")
           STOP RUN.              *> end the program
```

A minimal program only needs `IDENTIFICATION` + `PROCEDURE`. The other two
(`ENVIRONMENT`, `DATA`) appear when we add files and variables.

---

## Exercises

Work in the `exercises/` folder, then ask me to check.

### 00-E1 — Prove your setup works
Compile and run `hello.cob`. Tell me the output you see. *(This ticks once you confirm it runs.)*

### 00-E2 — Make it yours
Open [`exercises/greet.cob`](exercises/greet.cob). Complete it so it prints:

```
Hello, <your name>! Today this program ran.
Welcome to the COBOL Bootcamp.
```

Use `DISPLAY`. Keep it fixed-format. When done, tell me **"check 00-E2"**.

Stuck? The answer is in `solutions/greet.cob` — but try first.
