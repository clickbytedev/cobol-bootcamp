       IDENTIFICATION DIVISION.
       PROGRAM-ID. TABLE-STATS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-SALES-TABLE.
           05  WS-SALES  PIC 9(6) OCCURS 6 TIMES.
       01  WS-I      PIC 9(3).
       01  WS-TOTAL  PIC 9(8)   VALUE 0.
       01  WS-AVG    PIC 9(8)V99.
       01  WS-MAX    PIC 9(6)   VALUE 0.

       PROCEDURE DIVISION.
       MAIN-LOGIC.
           MOVE 1200 TO WS-SALES(1)
           MOVE 1500 TO WS-SALES(2)
           MOVE  900 TO WS-SALES(3)
           MOVE 2100 TO WS-SALES(4)
           MOVE 1750 TO WS-SALES(5)
           MOVE 1300 TO WS-SALES(6)

           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 6
               ADD WS-SALES(WS-I) TO WS-TOTAL
               IF WS-SALES(WS-I) > WS-MAX
                   MOVE WS-SALES(WS-I) TO WS-MAX
               END-IF
           END-PERFORM

           COMPUTE WS-AVG = WS-TOTAL / 6
           DISPLAY "Total   = " WS-TOTAL
           DISPLAY "Average = " WS-AVG
           DISPLAY "Highest = " WS-MAX
           STOP RUN.
