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
           OPEN INPUT EMP-FILE
           OPEN OUTPUT RPT-FILE
           PERFORM UNTIL WS-EOF = "Y"
               READ EMP-FILE
                   AT END     MOVE "Y" TO WS-EOF
                   NOT AT END PERFORM WRITE-LINE
               END-READ
           END-PERFORM
           PERFORM WRITE-TOTAL
           CLOSE EMP-FILE
           CLOSE RPT-FILE
           DISPLAY "Wrote ../data/payroll.out"
           STOP RUN.

       WRITE-LINE.
           ADD EMP-SALARY TO WS-TOTAL
           MOVE EMP-SALARY TO WS-SAL-EDIT
           MOVE SPACES TO RPT-RECORD
           STRING EMP-ID DELIMITED BY SIZE
                  "  " DELIMITED BY SIZE
                  EMP-NAME DELIMITED BY SIZE
                  WS-SAL-EDIT DELIMITED BY SIZE
               INTO RPT-RECORD
           WRITE RPT-RECORD.

       WRITE-TOTAL.
           MOVE WS-TOTAL TO WS-TOT-EDIT
           MOVE SPACES TO RPT-RECORD
           STRING "TOTAL PAYROLL:           " DELIMITED BY SIZE
                  WS-TOT-EDIT DELIMITED BY SIZE
               INTO RPT-RECORD
           WRITE RPT-RECORD.
