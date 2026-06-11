       IDENTIFICATION DIVISION.
       PROGRAM-ID. COMPUTE-PAY.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-RATE        PIC 9(3)V99   VALUE 18.75.
       01  WS-HOURS       PIC 9(3)      VALUE 160.
       01  WS-PAY         PIC 9(6)V99.
       01  WS-PAY-PRETTY  PIC $$$,$$9.99.

       PROCEDURE DIVISION.
           COMPUTE WS-PAY = WS-RATE * WS-HOURS.
           DISPLAY "Raw pay : " WS-PAY.
           MOVE WS-PAY TO WS-PAY-PRETTY.
           DISPLAY "Gross   : " WS-PAY-PRETTY.
           STOP RUN.
