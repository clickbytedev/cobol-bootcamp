       IDENTIFICATION DIVISION.
       PROGRAM-ID. APPLY-RAISE.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT EMP-FILE ASSIGN TO "../data/employees.dat"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT TRN-FILE ASSIGN TO "../data/raises.dat"
               ORGANIZATION IS LINE SEQUENTIAL.
           SELECT NEW-FILE ASSIGN TO "../data/employees-new.dat"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.
       FD  EMP-FILE.
       01  EMP-RECORD.
           05  EMP-ID      PIC 9(5).
           05  EMP-NAME    PIC X(20).
           05  EMP-DEPT    PIC X(10).
           05  EMP-SALARY  PIC 9(6)V99.
       FD  TRN-FILE.
       01  TRN-RECORD.
           05  TRN-ID      PIC 9(5).
           05  TRN-RAISE   PIC 9(6)V99.
       FD  NEW-FILE.
       01  NEW-RECORD.
           05  NEW-ID      PIC 9(5).
           05  NEW-NAME    PIC X(20).
           05  NEW-DEPT    PIC X(10).
           05  NEW-SALARY  PIC 9(6)V99.

       WORKING-STORAGE SECTION.
       01  WS-EOF   PIC X  VALUE "N".

       PROCEDURE DIVISION.
       MAIN-LOGIC.
           OPEN INPUT EMP-FILE
           OPEN INPUT TRN-FILE
           OPEN OUTPUT NEW-FILE
           PERFORM UNTIL WS-EOF = "Y"
               READ EMP-FILE
                   AT END     MOVE "Y" TO WS-EOF
                   NOT AT END PERFORM APPLY-ONE
               END-READ
           END-PERFORM
           CLOSE EMP-FILE
           CLOSE TRN-FILE
           CLOSE NEW-FILE
           DISPLAY "Wrote ../data/employees-new.dat"
           STOP RUN.

       APPLY-ONE.
           READ TRN-FILE
               AT END CONTINUE
           END-READ
           MOVE EMP-ID   TO NEW-ID
           MOVE EMP-NAME TO NEW-NAME
           MOVE EMP-DEPT TO NEW-DEPT
           COMPUTE NEW-SALARY = EMP-SALARY + TRN-RAISE
           WRITE NEW-RECORD
           DISPLAY "Updated " EMP-ID " new salary=" NEW-SALARY.
