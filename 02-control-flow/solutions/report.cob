       IDENTIFICATION DIVISION.
       PROGRAM-ID. REPORT-PROG.

       PROCEDURE DIVISION.
       MAIN-LOGIC.
           PERFORM PRINT-HEADER
           PERFORM PRINT-BODY
           PERFORM PRINT-FOOTER
           STOP RUN.

       PRINT-HEADER.
           DISPLAY "=== Monthly Report ===".
           DISPLAY "-----------------------".

       PRINT-BODY.
           DISPLAY "Row 1: Sales ......... 1200".
           DISPLAY "Row 2: Returns .......   80".
           DISPLAY "Row 3: Net ........... 1120".

       PRINT-FOOTER.
           DISPLAY "-----------------------".
           DISPLAY "End of report".
