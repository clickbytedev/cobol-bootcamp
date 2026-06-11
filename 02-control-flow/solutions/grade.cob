       IDENTIFICATION DIVISION.
       PROGRAM-ID. GRADE.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-SCORE   PIC 9(3)  VALUE 85.
           88  IS-PASSING       VALUE 60 THRU 100.

       PROCEDURE DIVISION.
           DISPLAY "Score: " WS-SCORE.
           EVALUATE WS-SCORE
               WHEN 90 THRU 100   DISPLAY "Grade: A"
               WHEN 80 THRU 89    DISPLAY "Grade: B"
               WHEN 70 THRU 79    DISPLAY "Grade: C"
               WHEN 60 THRU 69    DISPLAY "Grade: D"
               WHEN OTHER         DISPLAY "Grade: F"
           END-EVALUATE.

           IF IS-PASSING
               DISPLAY "Result: PASS"
           ELSE
               DISPLAY "Result: FAIL"
           END-IF.
           STOP RUN.
