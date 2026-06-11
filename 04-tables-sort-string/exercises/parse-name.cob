      *> ----------------------------------------------------------------
      *> 04-E3: Parse a CSV string and build a greeting.
      *>   Input : "Tjandra,Hans,IT"  (last,first,dept)
      *>   1) UNSTRING it into WS-LAST, WS-FIRST, WS-DEPT (delimited by ",")
      *>   2) STRING a greeting: "Hello Hans Tjandra from IT"
      *>      (use DELIMITED BY SPACE to trim the padding)
      *> ----------------------------------------------------------------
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
      *>     TODO: UNSTRING WS-CSV DELIMITED BY "," INTO the three fields
      *>     TODO: MOVE SPACES TO WS-GREETING, then STRING the greeting
      *>     TODO: DISPLAY WS-GREETING
           STOP RUN.
