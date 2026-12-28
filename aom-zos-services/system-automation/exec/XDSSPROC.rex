/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.2  2006.08.22   22:27:19.402831 */              00031001
                                                                        00032000
/*                                                                      00032101
<help>                                                                  00032201
                                                                        00032301
  Manage XPEDITOR Service Provider.                                     00032401
                                                                        00032501
  Valid Operator Commands:                                              00032601
                                                                        00032701
     + STATUS    Displays a list of connected Service Requestors        00032801
     + DUMP      Schedules an SVCDUMP                                   00032901
     + SHUTDOWN  Schedules termination                                  00033101
                                                                        00033201
</help>                                                                 00033301
*/                                                                      00033401
                                                                        00033501
/*%INCLUDE AO$EXC */                                                    00033600
/*%INCLUDE AO$TRACE */                                                  00034000
/*%INCLUDE AO$ARG */                                                    00035000
                                                                        00036000
Parse Upper Var Arg arg1 arg2 .                                         00037001
                                                                        00038000
If arg2 = '.' Then arg2 = ''                                            00039001
activity = space(arg1 arg2)                                             00040001
                                                                        00050000
jobname = Src.Exec                                                      00060000
                                                                        00070000
Select                                                                  00080001
/*%INCLUDE AO$HELP */                                                   00081001
   When activity = 'START' Then Do                                      00090001
      "OPER 'S "jobname"'"                                              00100000
      End                                                               00110001
                                                                        00120000
   When activity = 'STATUS' Then Do                                     00130001
      "OPER 'F "jobstep(jobname)",STATUS'"                              00140001
      End                                                               00150001
                                                                        00151001
   When activity = 'STOP' Then Do                                       00152001
      "OPER 'F "jobstep(jobname)",SHUTDOWN'"                            00153001
      End                                                               00154001
                                                                        00160000
   When activity = 'STOP CANCEL' Then Do                                00210001
      "OPER 'C "jobstep(jobname)"'"                                     00220000
      End                                                               00230001
                                                                        00240000
   Otherwise                                                            00250001
/*%INCLUDE AO$EVENT */                                                  00260000
   End                                                                  00270001
/*%INCLUDE AO$INFO */                                                   00271001
Return                                                                  00280001
                                                                        00290000
/*%INCLUDE AO$ERROR */                                                  00300000
                                                                        00310000
