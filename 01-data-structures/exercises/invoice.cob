      *> ----------------------------------------------------------------
      *> 01-E3: Build a group item WS-INVOICE and compute a line total.
      *>   WS-INVOICE contains: id (5 digits), item name (20 chars),
      *>   quantity (3 digits), unit price (9(4)V99).
      *>   line total = quantity * unit price.
      *> Display the total formatted as currency with an edited PIC.
      *> ----------------------------------------------------------------
       IDENTIFICATION DIVISION.
       PROGRAM-ID. INVOICE.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
      *>     TODO: define the WS-INVOICE group with its 4 fields,
      *>           a raw WS-LINE-TOTAL, and an edited WS-LINE-PRETTY.

       PROCEDURE DIVISION.
      *>     TODO: COMPUTE the line total, MOVE to the edited field, DISPLAY.

           STOP RUN.
