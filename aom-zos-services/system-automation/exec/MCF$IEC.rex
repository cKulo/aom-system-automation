/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.05  2004.08.11   09:45:10.520028 */             00030105
/*                                                                      00031000
                                                                        00032000
   Build Traps for group IEC.                                           00033002
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "IEC"                                                       00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036801
                                                                        00036900
/* IEC032I E37-04,IFG0554P,job,step,ddname,unit,volser,dsn */           00037002
"TRAP ADD("TrapId()")",                                                 00037102
"WTO('IEC032I *')",                                                     00037202
   Globals,                                                             00037302
  "SUP ENA NORETAIN NOLOG"                                              00037402
                                                                        00037502
/* IEC070I 104-204,B55583A6,STEP1,SYS00084,300D,DB2T14,                 00037702
   IEC070I TN1.DSNDBC.RASPIN.TSINCMEM.I0001.A001,                       00037802
   IEC070I TN1.DSNDBD.RASPIN.TSINCMEM.I0001.A001,CATALOG.ICF.DB2T */    00037902
"TRAP ADD("TrapId()")",                                                 00038100
"WTO('IEC070I *')",                                                     00038202
   Globals,                                                             00038300
  "SUP ENA NORETAIN NOLOG"                                              00038400
                                                                        00038500
/* IEC130I LPDLIB   DD STATEMENT MISSING */                             00038705
"TRAP ADD("TrapId()")",                                                 00039102
"WTO('IEC130I *')",                                                     00039205
   Globals,                                                             00039302
  "SUP ENA NORETAIN NOLOG"                                              00039402
                                                                        00039502
/* IEC161I N1.SCLM.ACCOUNT                                              00039605
   IEC161I 254(001)-002,C17771A,IKJTSO  IKJTSO,SLO1LDKQ,,,              00039705
   IEC161I N1.SCLM.ACCOUNT */                                           00039805
"TRAP ADD("TrapId()")",                                                 00039905
"WTO('IEC161I *')",                                                     00040005
   Globals,                                                             00040105
  "SUP ENA NORETAIN NOLOG"                                              00040205
                                                                        00040305
/*                                                                      00040405
IEC205I SYS00002,CADSXTAR,CADSXTAR,FILESEQ=8977, COMPLETE VOLUME LIST,  00041005
VOLS=342144,TOTALBLOCKS=1                                               00050002
*/                                                                      00060002
"TRAP ADD("TrapId()")",                                                 00070002
"WTO('IEC205I *')",                                                     00080002
   Globals,                                                             00090002
  "SUP ENA NORETAIN NOLOG NOHCOPY"                                      00100004
                                                                        00110002
/* IEC217I B14-08,module,job,step,ddname,unit,volser,dsn */             00163202
"TRAP ADD("TrapId()")",                                                 00163502
"WTO('IEC217I *')",                                                     00163602
   Globals,                                                             00163702
  "SUP ENA NORETAIN NOLOG"                                              00163802
                                                                        00163902
/* IEC271I MESSAGE DISPLAY '120128' ON 0952 ISSUED BY JOB TIVSM */      00164002
"TRAP ADD("TrapId()")",                                                 00164102
"WTO('IEC271I *')",                                                     00164202
   Globals,                                                             00164302
  "SUP ENA NORETAIN NOLOG"                                              00164402
                                                                        00164502
/*%INCLUDE AO$MCFE */                                                   00165002
