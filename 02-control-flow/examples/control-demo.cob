      *> ----------------------------------------------------------------
      *> CONTROL-DEMO - IF, 88-levels, EVALUATE, PERFORM loops, paragraphs.
      *> cobc -x examples/control-demo.cob -o control-demo && ./control-demo
      *> ----------------------------------------------------------------
       IDENTIFICATION DIVISION.
       PROGRAM-ID. CONTROL-DEMO.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-AGE       PIC 9(3)   VALUE 20.
       01  WS-SCORE     PIC 9(3)   VALUE 85.
       01  WS-I         PIC 9(3).
       01  WS-SUM       PIC 9(5)   VALUE 0.

      *> 88-levels: named boolean conditions tied to a field's value.
       01  WS-STATUS    PIC X      VALUE "A".
           88  IS-ACTIVE           VALUE "A".
           88  IS-CLOSED           VALUE "C".

       PROCEDURE DIVISION.
       MAIN-LOGIC.
           PERFORM SHOW-IF
           PERFORM SHOW-88
           PERFORM SHOW-EVALUATE
           PERFORM SHOW-LOOPS
           STOP RUN.

       SHOW-IF.
           DISPLAY "--- IF ---".
           IF WS-AGE >= 18
               DISPLAY "Adult"
           ELSE
               DISPLAY "Minor"
           END-IF.

       SHOW-88.
           DISPLAY "--- 88-level flags ---".
           IF IS-ACTIVE
               DISPLAY "Account is active"
           END-IF.

       SHOW-EVALUATE.
           DISPLAY "--- EVALUATE ---".
           EVALUATE WS-SCORE
               WHEN 90 THRU 100   DISPLAY "Grade A"
               WHEN 80 THRU 89    DISPLAY "Grade B"
               WHEN 70 THRU 79    DISPLAY "Grade C"
               WHEN OTHER         DISPLAY "Grade F"
           END-EVALUATE.

       SHOW-LOOPS.
           DISPLAY "--- PERFORM TIMES ---".
           PERFORM 3 TIMES
               DISPLAY "tick"
           END-PERFORM.

           DISPLAY "--- PERFORM VARYING (1..5) ---".
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 5
               DISPLAY "i = " WS-I
           END-PERFORM.

           DISPLAY "--- PERFORM VARYING to sum 1..100 ---".
           MOVE 0 TO WS-SUM.
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 100
               ADD WS-I TO WS-SUM
           END-PERFORM.
           DISPLAY "sum 1..100 = " WS-SUM.
