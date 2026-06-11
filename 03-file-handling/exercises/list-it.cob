      *> ----------------------------------------------------------------
      *> 03-E1: Read employees.dat, print ONLY the IT department,
      *>        and show a count of IT employees at the end.
      *> Hint: inside PROCESS-RECORD, IF EMP-DEPT = "IT" then display.
      *>       Remember EMP-DEPT is PIC X(10), so "IT" is space-padded to
      *>       "IT        " — comparing to "IT" still works in COBOL.
      *> Run from inside 03-file-handling.
      *> ----------------------------------------------------------------
       IDENTIFICATION DIVISION.
       PROGRAM-ID. LIST-IT.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT EMP-FILE ASSIGN TO "../data/employees.dat"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD  EMP-FILE.
       01  EMP-RECORD.
           05  EMP-ID      PIC 9(5).
           05  EMP-NAME    PIC X(20).
           05  EMP-DEPT    PIC X(10).
           05  EMP-SALARY  PIC 9(6)V99.

       WORKING-STORAGE SECTION.
       01  WS-EOF      PIC X     VALUE "N".
       01  WS-IT-COUNT PIC 9(3)  VALUE 0.

       PROCEDURE DIVISION.
       MAIN-LOGIC.
           OPEN INPUT EMP-FILE
      *>     TODO: loop reading records; PERFORM PROCESS-RECORD on each.
           CLOSE EMP-FILE
      *>     TODO: DISPLAY the IT count.
           STOP RUN.

       PROCESS-RECORD.
      *>     TODO: IF EMP-DEPT = "IT" then DISPLAY the employee and
      *>           ADD 1 TO WS-IT-COUNT.
           CONTINUE.
