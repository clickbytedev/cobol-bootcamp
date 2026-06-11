      *> ----------------------------------------------------------------
      *> 03-E2: Read employees.dat and WRITE a report to ../data/payroll.out
      *>        One formatted line per employee, then a TOTAL line.
      *> You need TWO files: EMP-FILE (INPUT) and RPT-FILE (OUTPUT).
      *> Build each output line in RPT-RECORD, then WRITE it.
      *> Run from inside 03-file-handling, then: cat ../data/payroll.out
      *> ----------------------------------------------------------------
       IDENTIFICATION DIVISION.
       PROGRAM-ID. PAYROLL-REPORT.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT EMP-FILE ASSIGN TO "../data/employees.dat"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT RPT-FILE ASSIGN TO "../data/payroll.out"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD  EMP-FILE.
       01  EMP-RECORD.
           05  EMP-ID      PIC 9(5).
           05  EMP-NAME    PIC X(20).
           05  EMP-DEPT    PIC X(10).
           05  EMP-SALARY  PIC 9(6)V99.
       FD  RPT-FILE.
       01  RPT-RECORD      PIC X(60).

       WORKING-STORAGE SECTION.
       01  WS-EOF        PIC X        VALUE "N".
       01  WS-TOTAL      PIC 9(9)V99  VALUE 0.
       01  WS-SAL-EDIT   PIC ZZZ,ZZ9.99.
       01  WS-TOT-EDIT   PIC ZZZ,ZZZ,ZZ9.99.

       PROCEDURE DIVISION.
       MAIN-LOGIC.
      *>     TODO: OPEN INPUT EMP-FILE and OPEN OUTPUT RPT-FILE
      *>     TODO: loop the master; PERFORM WRITE-LINE per record
      *>     TODO: after the loop, build & WRITE a TOTAL line
      *>     TODO: CLOSE both files
           STOP RUN.

       WRITE-LINE.
      *>     TODO: MOVE EMP-SALARY TO WS-SAL-EDIT, ADD to WS-TOTAL,
      *>           build a line in RPT-RECORD (e.g. STRING or MOVE pieces),
      *>           then WRITE RPT-RECORD.
           CONTINUE.
