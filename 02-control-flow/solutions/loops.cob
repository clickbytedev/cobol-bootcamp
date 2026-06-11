       IDENTIFICATION DIVISION.
       PROGRAM-ID. LOOPS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-I       PIC 9(3).
       01  WS-RESULT  PIC 9(5).
       01  WS-SUM     PIC 9(5)  VALUE 0.

       PROCEDURE DIVISION.
           DISPLAY "7 times table:".
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 12
               COMPUTE WS-RESULT = 7 * WS-I
               DISPLAY "7 x " WS-I " = " WS-RESULT
           END-PERFORM.

           MOVE 0 TO WS-SUM.
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 100
               ADD WS-I TO WS-SUM
           END-PERFORM.
           DISPLAY "Sum 1..100 = " WS-SUM.
           STOP RUN.
