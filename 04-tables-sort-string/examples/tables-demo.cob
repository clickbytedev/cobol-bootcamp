      *> ----------------------------------------------------------------
      *> TABLES-DEMO - OCCURS tables, loop total/average, simple search,
      *>               and STRING / UNSTRING.
      *> cobc -x examples/tables-demo.cob -o tables-demo && ./tables-demo
      *> ----------------------------------------------------------------
       IDENTIFICATION DIVISION.
       PROGRAM-ID. TABLES-DEMO.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
      *> A table of 5 numbers (1-based subscripts!).
       01  WS-SALES-TABLE.
           05  WS-SALES  PIC 9(5) OCCURS 5 TIMES.

       01  WS-I       PIC 9(3).
       01  WS-TOTAL   PIC 9(7)  VALUE 0.
       01  WS-AVG     PIC 9(7)V99.
       01  WS-MAX     PIC 9(5)  VALUE 0.

      *> For STRING / UNSTRING.
       01  WS-CSV       PIC X(30) VALUE "Tjandra,Hans,IT".
       01  WS-LAST      PIC X(15).
       01  WS-FIRST     PIC X(15).
       01  WS-DEPT      PIC X(10).
       01  WS-GREETING  PIC X(50).

       PROCEDURE DIVISION.
       MAIN-LOGIC.
           PERFORM LOAD-TABLE
           PERFORM SUMMARIZE
           PERFORM TEXT-DEMO
           STOP RUN.

       LOAD-TABLE.
           MOVE 1200 TO WS-SALES(1)
           MOVE  900 TO WS-SALES(2)
           MOVE 1500 TO WS-SALES(3)
           MOVE  700 TO WS-SALES(4)
           MOVE 1100 TO WS-SALES(5).

       SUMMARIZE.
           DISPLAY "--- Table ---"
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 5
               DISPLAY "slot " WS-I " = " WS-SALES(WS-I)
               ADD WS-SALES(WS-I) TO WS-TOTAL
               IF WS-SALES(WS-I) > WS-MAX
                   MOVE WS-SALES(WS-I) TO WS-MAX
               END-IF
           END-PERFORM
           COMPUTE WS-AVG = WS-TOTAL / 5
           DISPLAY "total   = " WS-TOTAL
           DISPLAY "average = " WS-AVG
           DISPLAY "highest = " WS-MAX.

       TEXT-DEMO.
           DISPLAY "--- STRING / UNSTRING ---"
           UNSTRING WS-CSV DELIMITED BY ","
               INTO WS-LAST WS-FIRST WS-DEPT
           DISPLAY "last  = " WS-LAST
           DISPLAY "first = " WS-FIRST
           DISPLAY "dept  = " WS-DEPT

           MOVE SPACES TO WS-GREETING
           STRING "Hello " DELIMITED BY SIZE
                  WS-FIRST DELIMITED BY SPACE
                  " " DELIMITED BY SIZE
                  WS-LAST DELIMITED BY SPACE
                  " from " DELIMITED BY SIZE
                  WS-DEPT DELIMITED BY SPACE
               INTO WS-GREETING
           DISPLAY WS-GREETING.
