/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00011000
/*%Copyright All Rights Reserved.  */                                   00012000
                                                                        00013000
/*%INCLUDE AO$EXC */                                                    00014202
/*%INCLUDE AO$TRACE */                                                  00014303
                                                                        00014402
parse arg jobname                                                       00014502
                                                                        00014602
rc = REDIRECT("line.", "*")                                             00014702
"OPER 'D A,"jobname"' RESP"                                             00014802
/*                                                                      00014902
IEE115I 11.21.35 1998.232 ACTIVITY 105                                  00015002
 JOBS     M/S    TS USERS    SYSAS    INITS   ACTIVE/MAX VTAM     OAS   00015102
00000    00036    00003      00026    00006    00003/00070       00004  00015202
 TCPFTP   TCPFTP   EZAFTSRV NSW  S   A=0020   PER=NO   SMC=000          00015302
                                     PGN=001  DMN=001  AFF=NONE         00016000
                                     CT=000.878S  ET=43.03.45           00017000
                                     WUID=JOB03583 USERID=TCPFTP        00018000
                                     ADDR SPACE ASTE=07813800           00019000
*/                                                                      00020000
RACFID = ''                                                             00020107
do j = 1 to line.0 by 1                                                 00021000
   if match(line.j,"* USERID=*RACFID") then do                          00021106
      rc = GLBVGET("RACFID")                                            00021206
      leave                                                             00021306
      end                                                               00021406
   end                                                                  00021500
return RACFID                                                           00021600
                                                                        00021702
/*%INCLUDE AO$ERROR */                                                  00021802
                                                                        00021902
