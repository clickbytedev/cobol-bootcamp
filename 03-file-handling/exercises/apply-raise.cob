      *> ----------------------------------------------------------------
      *> 03-E3: MASTER-TRANSACTION UPDATE.
      *>   MASTER  : ../data/employees.dat
      *>   TRANS   : ../data/raises.dat   (ID + raise amount, V99)
      *>   OUTPUT  : ../data/employees-new.dat  (updated master)
      *>
      *> Simplifying assumption: raises.dat has exactly one raise per
      *> employee, in the SAME ORDER as the master (matched sequential).
      *> So: read one master record AND one raise record together, add the
      *> raise to the salary, write the updated master record. Repeat.
      *>
      *> Run from inside 03-file-handling, then: cat ../data/employees-new.dat
      *> ----------------------------------------------------------------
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
      *>     TODO: OPEN INPUT EMP-FILE, INPUT TRN-FILE, OUTPUT NEW-FILE
      *>     TODO: loop: READ a master record (AT END -> stop). For each,
      *>           READ the matching raise, add TRN-RAISE to EMP-SALARY,
      *>           MOVE fields into NEW-RECORD, WRITE NEW-RECORD.
      *>     TODO: CLOSE all three files
           STOP RUN.
