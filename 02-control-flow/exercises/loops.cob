      *> ----------------------------------------------------------------
      *> 02-E2: Two loops.
      *>   (a) Print the 7 times table: "7 x 1 = 7" ... "7 x 12 = 84"
      *>       using PERFORM VARYING.
      *>   (b) Compute the sum of 1..100 in a loop and display it.
      *> ----------------------------------------------------------------
       IDENTIFICATION DIVISION.
       PROGRAM-ID. LOOPS.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-I       PIC 9(3).
       01  WS-RESULT  PIC 9(5).
       01  WS-SUM     PIC 9(5)  VALUE 0.

       PROCEDURE DIVISION.
      *>     TODO (a): PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 12
      *>               COMPUTE WS-RESULT = 7 * WS-I, then DISPLAY the line.
      *>     TODO (b): loop 1..100 adding to WS-SUM, then DISPLAY WS-SUM.

           STOP RUN.
