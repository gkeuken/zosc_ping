      *****************************************************************
      * ZCPINGC - COMMAREA layout for the ZCPING connectivity test.   *
      * Used as BOTH the request and response structure by the        *
      * z/OS Connect service (SAR). Caller may set PING-ECHO; the     *
      * program fills in the other fields.                            *
      *****************************************************************
       01  PING-COMMAREA.
           05  PING-ECHO               PIC X(20).
           05  PING-APPLID             PIC X(8).
           05  PING-DATE               PIC X(10).
           05  PING-TIME               PIC X(8).
           05  PING-TASKN              PIC 9(7).
