      *> ----------------------------------------------------------------
      *> HELLO.COB - Your first COBOL program.
      *> Compile & run:  cobc -x hello.cob -o hello && ./hello
      *> ----------------------------------------------------------------
       IDENTIFICATION DIVISION.
       PROGRAM-ID. HELLO.
      *> ^ DIVISION headers & paragraph names sit in Area A (column 8).

       PROCEDURE DIVISION.
      *> Statements sit in Area B (column 12). Each one ends with a period.
           DISPLAY "Hello, COBOL!".
           DISPLAY "The 4 divisions: IDENTIFICATION, ENVIRONMENT, "
               "DATA, PROCEDURE.".
           STOP RUN.
