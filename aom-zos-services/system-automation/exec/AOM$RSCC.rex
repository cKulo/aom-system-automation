/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.2  2008.03.04   14:03:03.064405 */              00031001
/*                                                                      00032000
<help>                                                                  00032100
   Supplies communication with AOM Remote Services Control Center       00033000
                                                                        00034000
   Arg1:   activity                                                     00035001
   Arg2:   qualifier                                                    00037001
   Args:                                                                00037101
                                                                        00038000
   Available activities                                                 00038101
      START                                                             00038201
      ALARM  . /severity/category/message/symptom/                      00038301
                1-6      zOS                                            00038401
      SMS    . short message service text                               00038601
      STOP                                                              00038701
                                                                        00039000
   Usage:    Call AOM$RSCC                                              00040001
             RC = AOM$RSCC('KUL' msg)                                   00050000
                                                                        00060000
   Returns: "Y" If Call is sucessful or "N" If not.                     00070000
                                                                        00080000
</help>                                                                 00081000
*/                                                                      00090000
                                                                        00100000
/*%INCLUDE AO$EXC */                                                    00110000
/*%INCLUDE AO$TRACE */                                                  00120000
/*%INCLUDE AO$ARG */                                                    00130000
                                                                        00140000
Parse       Var Arg arg1 arg2 args                                      00145100
Upper arg1                                                              00145200
Upper arg2                                                              00145300
                                                                        00146000
If arg2 = '.' Then arg2 = ''                                            00147000
activity = space(arg1 arg2)                                             00148000
                                                                        00149000
Select                                                                  00149100
/*%INCLUDE AO$HELP */                                                   00149200
   When activity = 'START' Then Do                                      00149300
      End                                                               00149600
                                                                        00149700
   When activity = 'SMS' Then Do                                        00149800
      Call RPC 'SMS 20' Args                                            00150000
      Queue RESULT                                                      00150100
      End                                                               00150200
                                                                        00150300
   When activity = 'ALARM' Then Do                                      00150400
      Parse Var Args dlm 2 Severity (dlm),                              00150500
                           Category (dlm),                              00150600
                           Message  (dlm),                              00150700
                           Symptom  (dlm)                               00150800
      If Symptom = '' Then Do                                           00150900
         Symptom = Message                                              00151000
         Args = dlm !! Severity !!,                                     00151100
                dlm !! Category !!,                                     00151200
                dlm !! Message !!,                                      00151300
                dlm !! Symptom !! dlm                                   00151400
         End                                                            00151500
      Call RPC 'ALARM 20' Args                                          00151600
      Queue RESULT                                                      00151700
      End                                                               00151800
                                                                        00151900
   When activity = 'STOP' Then Do                                       00152000
      End                                                               00152100
                                                                        00152200
   Otherwise                                                            00152300
/*%INCLUDE AO$EVENT */                                                  00152400
   End                                                                  00152500
/*%INCLUDE AO$INFO */                                                   00152600
Return                                                                  00152700
                                                                        00152800
RPC: Procedure                                                          01060000
                                                                        01070000
   Parse Arg ReqCommand, ReqTimeOut, ReqMessage                         01080000
                                                                        01090000
   RemoteExec = 'CCqPUT'          /* used with ControlCenter */         01100000
                                  /* args: Command Timeout Message */   01100100
                                                                        01140000
   Data = "REXX "RemoteExec ReqCommand ReqTimeOut ReqMessage            01150000
   RC = LNKCHECK('COM1')                                                01160000
   IF RC = -4 Then Do                                                   01170000
      "LINK START LINKID('COM1')"                                       01180000
      RC = LNKCHECK('COM1')                                             01190000
      End                                                               01200000
   If RC = 0 Then Do                                                    01210000
      RC = COMSDRCV('COM1', Data, 'EXEC',4096)                          01220000
      If RC = 0 ! RC = 4 Then Do                                        01230000
         parse var COMDATA.1 RC Message                                 01240000
         End                                                            01280000
      Else Do                                                           01290000
         COMDATA.1 = ''                                                 01290100
         Queue 'RPC: No response received from remote EXEC'             01291000
         End                                                            01292000
      End                                                               01300000
   Else Do                                                              01310000
      Queue "Link COM1 is not active !"                                 01311000
      COMDATA.1 = ''                                                    01311100
      End                                                               01312000
                                                                        01313000
   Return COMDATA.1                                                     01320000
                                                                        01330000
/*%INCLUDE AO$ERROR */                                                  01440000
                                                                        01450000
