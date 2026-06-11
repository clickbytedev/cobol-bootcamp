       IDENTIFICATION DIVISION.
       PROGRAM-ID. DECLARE.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-EMP-ID    PIC 9(5)     VALUE 10042.
       01  WS-EMP-NAME  PIC X(25)    VALUE "Hans Tjandra".
       01  WS-BALANCE   PIC 9(4)V99  VALUE 2500.75.
       01  WS-BAL-EDIT  PIC Z,ZZ9.99.

       PROCEDURE DIVISION.
           DISPLAY "Employee ID : " WS-EMP-ID.
           DISPLAY "Name        : " WS-EMP-NAME.
           MOVE WS-BALANCE TO WS-BAL-EDIT.
           DISPLAY "Balance     : " WS-BAL-EDIT.
           STOP RUN.
