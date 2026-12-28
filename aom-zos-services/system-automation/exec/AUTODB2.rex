/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00040000
                                                                        00050000
   Description:                                                         00110000
                                                                        00120000
*/                                                                      00130000
/*%INCLUDE AO$EXC */                                                    00140000
/*%INCLUDE AO$TRACE */                                                  00150000
/*%INCLUDE AO$ARG */                                                    00160000
                                                                        00170000
Parse Upper Var Arg arg1 arg2 .                                         00180002
                                                                        00190000
If arg2 = '.' Then arg2 = ''                                            00200002
activity = space(arg1 arg2)                                             00210002
                                                                        00220000
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOREPID'                             00230002
                                                                        00240000
If AOTTYPE = 'WTO' Then Do                                              00250002
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00260002
                         Else Parse Var AOTEXT msgid .                  00270002
   Select                                                               00280002
      When msgid = 'DSNJ110E' Then Call DB2OutOfSpace                   00350002
      When msgid = 'DSNJ111E' Then Call DB2OutOfSpace                   00351002
      When msgid = '*DSNJ111E' Then Call DB2OutOfSpace                  00352002
      Otherwise                                                         00360002
      End                                                               00370002
   End                                                                  00380002
                                                                        00390000
If AOTTYPE = 'CMD',                                                     00400002
 ! AOTTYPE = 'TOD' Then Do                                              00410002
   Select                                                               00420002
      When activity = 'START' Then Do                                   00430002
         "TRAP DEL("Src.TrapId"*)"                                      00440001
                                                                        00450000
/*                                                                      00970000
DSNJ110E -R3Y1 LAST COPY 1 ACTIVE LOG DATA SET IS 5 PERCENT FULL        00980000
*/                                                                      00990000
         "TRAP ADD("Src.TrapId"DSNJ110E)",                              01000001
          "WTO('DSNJ110E * 5 PERCENT FULL')",                           01010000
          "ACTION('EX "Src.Exec"')",                                    01020000
          "LOG",                                                        01030000
          "ENABLE"                                                      01040000
                                                                        01041000
/*                                                                      01042000
*DSNJ111E -R3Y1 OUT OF SPACE IN ACTIVE LOG DATA SETSPERCENT FULL        01043000
*/                                                                      01044000
         "TRAP ADD("Src.TrapId"DSNJ111E)",                              01045001
          "WTO('#.DSNJ111E *')",                                        01046000
          "ACTION('EX "Src.Exec"')",                                    01047000
          "LOG",                                                        01048000
          "ENABLE"                                                      01049000
                                                                        01049100
         End                                                            01080002
                                                                        01090000
      When activity = 'STOP' Then Do                                    01100002
         "TRAP DEL("Src.TrapId"*)"                                      01110001
         End                                                            01120002
                                                                        01130000
      Otherwise                                                         01140002
/*%INCLUDE AO$EVENT */                                                  01141005
      End                                                               01150002
   End                                                                  01160002
                                                                        01170000
Return                                                                  01180002
                                                                        01190000
                                                                        01200000
                                                                        01210000
DB2OutOfSpace: Procedure                                                02910002
/*                                                                      02920000
DSNJ110E -R3Y1 LAST COPY 1 ACTIVE LOG DATA SET IS 5 PERCENT FULL        02930000
DSNJ111E -R3Y1 OUT OF SPACE IN ACTIVE LOG DATA SETS                     02940000
*/                                                                      02950000
   RC = õU7SVC('/LOGON C7PROD;DEMAND,JOB=SADB2LOG;/LOGOFF')             02960003
   Return                                                               02980002
                                                                        02990000
/*%INCLUDE AO$ERROR */                                                  03000000
                                                                        03010000
