      *> ----------------------------------------------------------------
      *> 02-E1: Print a letter grade for WS-SCORE using EVALUATE + THRU.
      *>   90-100 = A, 80-89 = B, 70-79 = C, 60-69 = D, else F.
      *> Bonus: add an 88-level IS-PASSING (score >= 60) and report pass/fail.
      *> Change the VALUE to test different scores.
      *> ----------------------------------------------------------------
       IDENTIFICATION DIVISION.
       PROGRAM-ID. GRADE.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-SCORE   PIC 9(3)  VALUE 85.
      *>     TODO (bonus): add an 88-level IS-PASSING here.

       PROCEDURE DIVISION.
      *>     TODO: EVALUATE WS-SCORE with THRU ranges and DISPLAY the grade.
      *>     TODO (bonus): IF IS-PASSING ... report it.

           STOP RUN.
