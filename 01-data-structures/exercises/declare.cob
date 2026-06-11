      *> ----------------------------------------------------------------
      *> 01-E1: Declare variables with the correct PIC clause.
      *>   - Employee ID : 5 digits
      *>   - Name        : 25 characters
      *>   - Balance     : up to 9999.99 (two decimals)
      *> Give each a VALUE, then DISPLAY all three with labels.
      *> cobc -x exercises/declare.cob -o declare && ./declare
      *> ----------------------------------------------------------------
       IDENTIFICATION DIVISION.
       PROGRAM-ID. DECLARE.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
      *>     TODO: declare WS-EMP-ID, WS-EMP-NAME, WS-BALANCE here.

       PROCEDURE DIVISION.
      *>     TODO: DISPLAY each variable with a label.

           STOP RUN.
