       IDENTIFICATION DIVISION.
       PROGRAM-ID. PARSE-NAME.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-CSV       PIC X(30) VALUE "Tjandra,Hans,IT".
       01  WS-LAST      PIC X(15).
       01  WS-FIRST     PIC X(15).
       01  WS-DEPT      PIC X(10).
       01  WS-GREETING  PIC X(50).

       PROCEDURE DIVISION.
           UNSTRING WS-CSV DELIMITED BY ","
               INTO WS-LAST WS-FIRST WS-DEPT

           DISPLAY "last  = " WS-LAST
           DISPLAY "first = " WS-FIRST
           DISPLAY "dept  = " WS-DEPT

           MOVE SPACES TO WS-GREETING
           STRING "Hello " DELIMITED BY SIZE
                  WS-FIRST DELIMITED BY SPACE
                  " " DELIMITED BY SIZE
                  WS-LAST DELIMITED BY SPACE
                  " from " DELIMITED BY SIZE
                  WS-DEPT DELIMITED BY SPACE
               INTO WS-GREETING
           DISPLAY WS-GREETING
           STOP RUN.
