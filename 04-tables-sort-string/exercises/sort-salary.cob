      *> ----------------------------------------------------------------
      *> 04-E2: Sort employees.dat by SALARY DESCENDING into
      *>        ../data/by-salary.out using the SORT verb (USING/GIVING).
      *> You need an SD (sort description) work file with the record layout.
      *> Run from inside 04-tables-sort-string, then: cat ../data/by-salary.out
      *> ----------------------------------------------------------------
       IDENTIFICATION DIVISION.
       PROGRAM-ID. SORT-SALARY.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT IN-FILE   ASSIGN TO "../data/employees.dat"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT OUT-FILE  ASSIGN TO "../data/by-salary.out"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT WORK-FILE ASSIGN TO "../data/sortwork.tmp".

       DATA DIVISION.
       FILE SECTION.
       FD  IN-FILE.
       01  IN-REC   PIC X(43).
       FD  OUT-FILE.
       01  OUT-REC  PIC X(43).
       SD  WORK-FILE.
       01  SORT-REC.
           05  SORT-ID      PIC 9(5).
           05  SORT-NAME    PIC X(20).
           05  SORT-DEPT    PIC X(10).
           05  SORT-SALARY  PIC 9(6)V99.

       PROCEDURE DIVISION.
       MAIN-LOGIC.
      *>     TODO: SORT WORK-FILE ON DESCENDING KEY SORT-SALARY
      *>           USING IN-FILE GIVING OUT-FILE
           DISPLAY "Sorted into ../data/by-salary.out"
           STOP RUN.
