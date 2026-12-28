/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for Platinum Products message suppression.               00033001
                                                                        00033100
*/                                                                      00033200
                                                                        00033300
   GrpName   = "PLATINUM"                                               00033401
   GrpStart  = "00:00:00"                                               00033500
   GrpStop   = "24:00:00"                                               00033600
   GrpSystem = "*"                                                      00033700
                                                                        00033800
/*%INCLUDE AO$MCFB */                                                   00033900
                                                                        00034000
/*  Insert your Trap commands below this line !!! */                    00035000
                                                                        00036000
                                                                        00037000
Globals = "JOBNAME(*)"                                                  00038000
                                                                        00038100
/* + BPA0080I: BATCH PROCESSOR EXECUTION: DATE=2002/01/15 TIME=13:03.*/ 00038201
"TRAP ADD("TrapID()")",                                                 00038400
"WTO('+ BPA0080I *')",                                                  00038501
   Globals,                                                             00038600
  "SUP ENA NORETAIN NOLOG NEWROUT(11) NEWDESC(4) NOHCOPY"               00038700
                                                                        00038800
/*  Insert your Trap commands above this line !!! */                    00047000
                                                                        00048000
/*%INCLUDE AO$MCFE */                                                   00049000
