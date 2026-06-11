      *> ----------------------------------------------------------------
      *> 04-E1: Load 6 monthly sales into an OCCURS table, then display:
      *>   - the total
      *>   - the average
      *>   - the highest month's value
      *> Remember: subscripts are 1-based.
      *> ----------------------------------------------------------------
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
      *>     TODO: MOVE 6 values into WS-SALES(1..6)
      *>     TODO: loop to total them, track the max
      *>     TODO: COMPUTE the average; DISPLAY total, average, max
           STOP RUN.
