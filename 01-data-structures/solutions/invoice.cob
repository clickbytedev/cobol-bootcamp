       IDENTIFICATION DIVISION.
       PROGRAM-ID. INVOICE.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-INVOICE.
           05  WS-INV-ID      PIC 9(5)     VALUE 70001.
           05  WS-INV-ITEM    PIC X(20)    VALUE "USB-C Cable".
           05  WS-INV-QTY     PIC 9(3)     VALUE 12.
           05  WS-INV-PRICE   PIC 9(4)V99  VALUE 7.50.
       01  WS-LINE-TOTAL      PIC 9(7)V99.
       01  WS-LINE-PRETTY     PIC $$$,$$9.99.

       PROCEDURE DIVISION.
           COMPUTE WS-LINE-TOTAL = WS-INV-QTY * WS-INV-PRICE.
           MOVE WS-LINE-TOTAL TO WS-LINE-PRETTY.
           DISPLAY "Invoice : " WS-INV-ID.
           DISPLAY "Item    : " WS-INV-ITEM.
           DISPLAY "Qty x Price = " WS-INV-QTY " x " WS-INV-PRICE.
           DISPLAY "Total   : " WS-LINE-PRETTY.
           STOP RUN.
