      *> ================================================================
      *> 05-P2 / P3: Build the monthly payroll report. See DESIGN.md.
      *> The DATA DIVISION and paragraph skeleton are provided so you can
      *> focus on the LOGIC. Fill every TODO. Build incrementally:
      *>   1) get it to compile,
      *>   2) get the detail lines printing,
      *>   3) add the control-break subtotals + grand total.
      *> Run from inside 05-final-project:
      *>   cobc -x exercises/payroll.cob -o payroll && ./payroll
      *>   cat ../data/payroll-report.out
      *> ================================================================
       IDENTIFICATION DIVISION.
       PROGRAM-ID. PAYROLL.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT IN-FILE   ASSIGN TO "../data/employees.dat"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT SRT-FILE  ASSIGN TO "../data/payroll-sorted.tmp"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT RPT-FILE  ASSIGN TO "../data/payroll-report.out"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT WORK-FILE ASSIGN TO "../data/sortwork.tmp".

       DATA DIVISION.
       FILE SECTION.
       FD  IN-FILE.
       01  IN-REC   PIC X(43).
       FD  SRT-FILE.
       01  S-RECORD.
           05  S-ID      PIC 9(5).
           05  S-NAME    PIC X(20).
           05  S-DEPT    PIC X(10).
           05  S-SALARY  PIC 9(6)V99.
       FD  RPT-FILE.
       01  RPT-RECORD   PIC X(72).
       SD  WORK-FILE.
       01  SORT-REC.
           05  SORT-ID      PIC 9(5).
           05  SORT-NAME    PIC X(20).
           05  SORT-DEPT    PIC X(10).
           05  SORT-SALARY  PIC 9(6)V99.

       WORKING-STORAGE SECTION.
       01  WS-EOF        PIC X        VALUE "N".
       01  WS-FIRST-REC  PIC X        VALUE "Y".
       01  WS-PREV-DEPT  PIC X(10).
       01  WS-RATE       PIC 9V99.
       01  WS-TAX        PIC 9(6)V99.
       01  WS-NET        PIC 9(6)V99.
       01  WS-DEPT-GROSS PIC 9(9)V99  VALUE 0.
       01  WS-DEPT-TAX   PIC 9(9)V99  VALUE 0.
       01  WS-DEPT-NET   PIC 9(9)V99  VALUE 0.
       01  WS-GR-GROSS   PIC 9(9)V99  VALUE 0.
       01  WS-GR-TAX     PIC 9(9)V99  VALUE 0.
       01  WS-GR-NET     PIC 9(9)V99  VALUE 0.

       01  WS-DEPT-LINE.
           05  FILLER   PIC X(12) VALUE "DEPARTMENT: ".
           05  DL-DEPT  PIC X(10).
       01  WS-DETAIL.
           05  FILLER    PIC X(2)  VALUE SPACES.
           05  DT-ID     PIC 9(5).
           05  FILLER    PIC X(2)  VALUE SPACES.
           05  DT-NAME   PIC X(20).
           05  DT-GROSS  PIC Z,ZZZ,ZZ9.99.
           05  FILLER    PIC X(1)  VALUE SPACES.
           05  DT-TAX    PIC Z,ZZZ,ZZ9.99.
           05  FILLER    PIC X(1)  VALUE SPACES.
           05  DT-NET    PIC Z,ZZZ,ZZ9.99.
       01  WS-SUBTOTAL.
           05  FILLER    PIC X(29) VALUE "  Dept subtotal:".
           05  ST-GROSS  PIC Z,ZZZ,ZZ9.99.
           05  FILLER    PIC X(1)  VALUE SPACES.
           05  ST-TAX    PIC Z,ZZZ,ZZ9.99.
           05  FILLER    PIC X(1)  VALUE SPACES.
           05  ST-NET    PIC Z,ZZZ,ZZ9.99.
       01  WS-GRAND.
           05  FILLER    PIC X(29) VALUE "  GRAND TOTAL:".
           05  GT-GROSS  PIC Z,ZZZ,ZZ9.99.
           05  FILLER    PIC X(1)  VALUE SPACES.
           05  GT-TAX    PIC Z,ZZZ,ZZ9.99.
           05  FILLER    PIC X(1)  VALUE SPACES.
           05  GT-NET    PIC Z,ZZZ,ZZ9.99.

       PROCEDURE DIVISION.
       MAIN-LOGIC.
           PERFORM SORT-MASTER
           PERFORM GENERATE-REPORT
           DISPLAY "Report written to ../data/payroll-report.out"
           STOP RUN.

       SORT-MASTER.
      *>     TODO: SORT WORK-FILE ON ASCENDING KEY SORT-DEPT
      *>           ON ASCENDING KEY SORT-ID USING IN-FILE GIVING SRT-FILE.
           CONTINUE.

       GENERATE-REPORT.
           OPEN INPUT SRT-FILE
           OPEN OUTPUT RPT-FILE
      *>     TODO: loop reading SRT-FILE; PERFORM HANDLE-RECORD per record.
      *>     TODO: after the loop, if any records seen, PERFORM PRINT-SUBTOTAL
      *>           for the last department, then PERFORM PRINT-GRAND-TOTAL.
           CLOSE SRT-FILE
           CLOSE RPT-FILE.

       HANDLE-RECORD.
      *>     TODO: control break — on first record or a DEPT change, print
      *>           the previous subtotal (if not first) and a new dept header.
      *>     TODO: PERFORM CALC-PAY, PRINT-DETAIL, ACCUMULATE.
           CONTINUE.

       CALC-PAY.
      *>     TODO: EVALUATE TRUE to set WS-RATE by bracket (5/10/15%),
      *>           COMPUTE WS-TAX ROUNDED and WS-NET.
           CONTINUE.

       ACCUMULATE.
      *>     TODO: ADD into the dept accumulators AND the grand totals.
           CONTINUE.

       PRINT-DEPT-HEADER.
      *>     TODO: MOVE S-DEPT TO DL-DEPT; write the dept line.
           CONTINUE.

       PRINT-DETAIL.
      *>     TODO: MOVE fields into WS-DETAIL, WRITE it.
           CONTINUE.

       PRINT-SUBTOTAL.
      *>     TODO: MOVE dept accumulators into WS-SUBTOTAL, WRITE it,
      *>           then reset the dept accumulators to 0.
           CONTINUE.

       PRINT-GRAND-TOTAL.
      *>     TODO: MOVE grand totals into WS-GRAND, WRITE it.
           CONTINUE.
