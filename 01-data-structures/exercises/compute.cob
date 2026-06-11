      *> ----------------------------------------------------------------
      *> 01-E2: Compute gross pay = hourly rate * hours worked.
      *>   - Rate  : up to 999.99  (PIC 9(3)V99)
      *>   - Hours : up to 999     (PIC 9(3))
      *>   - Pay   : choose a PIC big enough, keep two exact decimals.
      *> Use COMPUTE. Then DISPLAY the pay (bonus: formatted as currency).
      *> ----------------------------------------------------------------
       IDENTIFICATION DIVISION.
       PROGRAM-ID. COMPUTE-PAY.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-RATE    PIC 9(3)V99  VALUE 18.75.
       01  WS-HOURS   PIC 9(3)     VALUE 160.
      *>     TODO: declare WS-PAY (raw) and optionally WS-PAY-PRETTY (edited).

       PROCEDURE DIVISION.
      *>     TODO: COMPUTE WS-PAY = WS-RATE * WS-HOURS, then DISPLAY it.

           STOP RUN.
