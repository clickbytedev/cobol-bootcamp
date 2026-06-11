      *> ----------------------------------------------------------------
      *> READ-EMPLOYEES - read a sequential file, format & total it.
      *> Run from inside 03-file-handling so ../data/ resolves:
      *>   cobc -x examples/read-employees.cob -o read-employees
      *>   ./read-employees
      *> ----------------------------------------------------------------
       IDENTIFICATION DIVISION.
       PROGRAM-ID. READ-EMPLOYEES.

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
       01  WS-EOF        PIC X      VALUE "N".
       01  WS-COUNT      PIC 9(3)   VALUE 0.
       01  WS-TOTAL      PIC 9(9)V99 VALUE 0.
       01  WS-SAL-EDIT   PIC ZZZ,ZZ9.99.
       01  WS-TOT-EDIT   PIC ZZZ,ZZZ,ZZ9.99.

       PROCEDURE DIVISION.
       MAIN-LOGIC.
           OPEN INPUT EMP-FILE
           DISPLAY "ID    NAME                 DEPT        SALARY"
           DISPLAY "----- -------------------- ----------  ----------"
           PERFORM UNTIL WS-EOF = "Y"
               READ EMP-FILE
                   AT END     MOVE "Y" TO WS-EOF
                   NOT AT END PERFORM PROCESS-RECORD
               END-READ
           END-PERFORM
           CLOSE EMP-FILE
           PERFORM PRINT-SUMMARY
           STOP RUN.

       PROCESS-RECORD.
           ADD 1 TO WS-COUNT
           ADD EMP-SALARY TO WS-TOTAL
           MOVE EMP-SALARY TO WS-SAL-EDIT
           DISPLAY EMP-ID " " EMP-NAME " " EMP-DEPT "  " WS-SAL-EDIT.

       PRINT-SUMMARY.
           DISPLAY "----- -------------------- ----------  ----------"
           MOVE WS-TOTAL TO WS-TOT-EDIT
           DISPLAY "Employees: " WS-COUNT
           DISPLAY "Total payroll: " WS-TOT-EDIT.
