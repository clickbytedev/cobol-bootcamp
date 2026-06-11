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
           DISPLAY "IT department:"
           PERFORM UNTIL WS-EOF = "Y"
               READ EMP-FILE
                   AT END     MOVE "Y" TO WS-EOF
                   NOT AT END PERFORM PROCESS-RECORD
               END-READ
           END-PERFORM
           CLOSE EMP-FILE
           DISPLAY "IT employees: " WS-IT-COUNT
           STOP RUN.

       PROCESS-RECORD.
           IF EMP-DEPT = "IT"
               ADD 1 TO WS-IT-COUNT
               DISPLAY "  " EMP-ID " " EMP-NAME
           END-IF.
