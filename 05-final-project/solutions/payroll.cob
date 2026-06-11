      *> ================================================================
      *> PAYROLL - Monthly payroll report (capstone).
      *> Sorts the master by department, applies tax brackets, and writes
      *> a control-break report with department subtotals + grand total.
      *> Run from inside 05-final-project:
      *>   cobc -x solutions/payroll.cob -o payroll && ./payroll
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

      *> Per-employee calculation
       01  WS-RATE       PIC 9V99.
       01  WS-TAX        PIC 9(6)V99.
       01  WS-NET        PIC 9(6)V99.

      *> Department accumulators (reset on each control break)
       01  WS-DEPT-GROSS PIC 9(9)V99  VALUE 0.
       01  WS-DEPT-TAX   PIC 9(9)V99  VALUE 0.
       01  WS-DEPT-NET   PIC 9(9)V99  VALUE 0.

      *> Grand totals
       01  WS-GR-GROSS   PIC 9(9)V99  VALUE 0.
       01  WS-GR-TAX     PIC 9(9)V99  VALUE 0.
       01  WS-GR-NET     PIC 9(9)V99  VALUE 0.

      *> ---- Report line layouts ----
       01  WS-TITLE      PIC X(72) VALUE
           "                MONTHLY PAYROLL REPORT".
       01  WS-RULE       PIC X(60) VALUE ALL "=".

       01  WS-COLS.
           05  FILLER  PIC X(2)  VALUE SPACES.
           05  FILLER  PIC X(7)  VALUE "ID".
           05  FILLER  PIC X(22) VALUE "NAME".
           05  FILLER  PIC X(13) VALUE "       GROSS".
           05  FILLER  PIC X(13) VALUE "        TAX".
           05  FILLER  PIC X(13) VALUE "        NET".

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
           SORT WORK-FILE
               ON ASCENDING KEY SORT-DEPT
               ON ASCENDING KEY SORT-ID
               USING IN-FILE
               GIVING SRT-FILE.

       GENERATE-REPORT.
           OPEN INPUT SRT-FILE
           OPEN OUTPUT RPT-FILE
           PERFORM WRITE-HEADERS
           PERFORM UNTIL WS-EOF = "Y"
               READ SRT-FILE
                   AT END     MOVE "Y" TO WS-EOF
                   NOT AT END PERFORM HANDLE-RECORD
               END-READ
           END-PERFORM
      *>     Close out the last department, if we processed any records.
           IF WS-FIRST-REC = "N"
               PERFORM PRINT-SUBTOTAL
           END-IF
           PERFORM PRINT-GRAND-TOTAL
           CLOSE SRT-FILE
           CLOSE RPT-FILE.

       WRITE-HEADERS.
           MOVE WS-TITLE TO RPT-RECORD
           WRITE RPT-RECORD
           MOVE WS-RULE TO RPT-RECORD
           WRITE RPT-RECORD.

       HANDLE-RECORD.
      *>     Control break: detect a change of department.
           IF WS-FIRST-REC = "Y"
               MOVE S-DEPT TO WS-PREV-DEPT
               PERFORM PRINT-DEPT-HEADER
               MOVE "N" TO WS-FIRST-REC
           ELSE
               IF S-DEPT NOT = WS-PREV-DEPT
                   PERFORM PRINT-SUBTOTAL
                   MOVE S-DEPT TO WS-PREV-DEPT
                   PERFORM PRINT-DEPT-HEADER
               END-IF
           END-IF
           PERFORM CALC-PAY
           PERFORM PRINT-DETAIL
           PERFORM ACCUMULATE.

       CALC-PAY.
           EVALUATE TRUE
               WHEN S-SALARY <= 5000.00   MOVE 0.05 TO WS-RATE
               WHEN S-SALARY <= 7000.00   MOVE 0.10 TO WS-RATE
               WHEN OTHER                 MOVE 0.15 TO WS-RATE
           END-EVALUATE
           COMPUTE WS-TAX ROUNDED = S-SALARY * WS-RATE
           COMPUTE WS-NET = S-SALARY - WS-TAX.

       ACCUMULATE.
           ADD S-SALARY TO WS-DEPT-GROSS WS-GR-GROSS
           ADD WS-TAX   TO WS-DEPT-TAX   WS-GR-TAX
           ADD WS-NET   TO WS-DEPT-NET   WS-GR-NET.

       PRINT-DEPT-HEADER.
           MOVE SPACES  TO RPT-RECORD
           WRITE RPT-RECORD
           MOVE S-DEPT  TO DL-DEPT
           MOVE WS-DEPT-LINE TO RPT-RECORD
           WRITE RPT-RECORD
           MOVE WS-COLS TO RPT-RECORD
           WRITE RPT-RECORD.

       PRINT-DETAIL.
           MOVE S-ID     TO DT-ID
           MOVE S-NAME   TO DT-NAME
           MOVE S-SALARY TO DT-GROSS
           MOVE WS-TAX   TO DT-TAX
           MOVE WS-NET   TO DT-NET
           MOVE WS-DETAIL TO RPT-RECORD
           WRITE RPT-RECORD.

       PRINT-SUBTOTAL.
           MOVE WS-DEPT-GROSS TO ST-GROSS
           MOVE WS-DEPT-TAX   TO ST-TAX
           MOVE WS-DEPT-NET   TO ST-NET
           MOVE WS-SUBTOTAL TO RPT-RECORD
           WRITE RPT-RECORD
      *>     Reset department accumulators for the next department.
           MOVE 0 TO WS-DEPT-GROSS WS-DEPT-TAX WS-DEPT-NET.

       PRINT-GRAND-TOTAL.
           MOVE WS-RULE TO RPT-RECORD
           WRITE RPT-RECORD
           MOVE WS-GR-GROSS TO GT-GROSS
           MOVE WS-GR-TAX   TO GT-TAX
           MOVE WS-GR-NET   TO GT-NET
           MOVE WS-GRAND TO RPT-RECORD
           WRITE RPT-RECORD.
