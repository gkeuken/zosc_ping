       IDENTIFICATION DIVISION.
       PROGRAM-ID. ZCPING.
      *****************************************************************
      * ZCPING - minimal CICS COMMAREA program used to prove that     *
      * z/OS Connect can reach CICS over IPIC and get a reply.        *
      *                                                               *
      * Input  : PING-ECHO (optional text, returned unchanged)        *
      * Output : PING-APPLID  CICS APPLID that ran the program        *
      *          PING-DATE    CICS date  (yyyy-mm-dd)                 *
      *          PING-TIME    CICS time  (hh:mm:ss)                   *
      *          PING-TASKN   CICS task number                        *
      *****************************************************************
       ENVIRONMENT DIVISION.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-ABSTIME                  PIC S9(15) COMP-3.
       01  WS-RESP                     PIC S9(8)  COMP.

       LINKAGE SECTION.
           COPY ZCPINGC REPLACING ==PING-COMMAREA== BY ==DFHCOMMAREA==.

       PROCEDURE DIVISION.
       MAIN-PARA.
      * A COMMAREA that is missing or too short cannot be answered.
           IF EIBCALEN < LENGTH OF DFHCOMMAREA
              EXEC CICS ABEND ABCODE('ZCPG') NODUMP
              END-EXEC
           END-IF

           EXEC CICS ASSIGN APPLID(PING-APPLID)
                RESP(WS-RESP)
           END-EXEC

           EXEC CICS ASKTIME ABSTIME(WS-ABSTIME)
                RESP(WS-RESP)
           END-EXEC

           EXEC CICS FORMATTIME ABSTIME(WS-ABSTIME)
                YYYYMMDD(PING-DATE) DATESEP('-')
                TIME(PING-TIME) TIMESEP(':')
                RESP(WS-RESP)
           END-EXEC

           MOVE EIBTASKN TO PING-TASKN

           EXEC CICS RETURN
           END-EXEC.
