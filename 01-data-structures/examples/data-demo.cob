      *> ----------------------------------------------------------------
      *> DATA-DEMO - PIC clauses, group items, and numeric editing.
      *> cobc -x examples/data-demo.cob -o data-demo && ./data-demo
      *> ----------------------------------------------------------------
       IDENTIFICATION DIVISION.
       PROGRAM-ID. DATA-DEMO.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
      *> Simple elementary items -----------------------------------------
       01  WS-COUNTER     PIC 9(3)      VALUE 7.
       01  WS-NAME        PIC X(20)     VALUE "Hans Tjandra".
       01  WS-BALANCE     PIC 9(6)V99   VALUE 1234.50.

      *> A group item = COBOL's version of an object ---------------------
       01  WS-CUSTOMER.
           05  WS-CUST-ID    PIC 9(5)    VALUE 42.
           05  WS-CUST-NAME  PIC X(15)   VALUE "Acme Corp".

      *> An edited field, used only for nice display --------------------
       01  WS-PRETTY-BAL  PIC $$$,$$9.99.

       PROCEDURE DIVISION.
           DISPLAY "Counter : " WS-COUNTER.
           DISPLAY "Name    : " WS-NAME.

      *>     Raw stored value: the decimal point is implied, not stored.
           DISPLAY "Raw bal : " WS-BALANCE.

      *>     MOVE into the edited field to format it for humans.
           MOVE WS-BALANCE TO WS-PRETTY-BAL.
           DISPLAY "Pretty  : " WS-PRETTY-BAL.

      *>     Displaying a whole group prints its fields concatenated.
           DISPLAY "Customer: " WS-CUSTOMER.
           DISPLAY "Cust ID : " WS-CUST-ID.

           STOP RUN.
