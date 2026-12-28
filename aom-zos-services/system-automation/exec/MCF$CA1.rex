/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.05  2004.08.11   13:24:29.869239 */             00030105
/*                                                                      00031000
                                                                        00032000
   Build Traps for group CA1.                                           00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "CA1"                                                       00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* TMS014  IEF234E R 0962,316199,PVT,TIVSM,TIVSM */                     00037001
"TRAP ADD("TrapId()")",                                                 00037200
"WTO('TMS014 *')",                                                      00037301
   Globals,                                                             00037400
  "SUP ENA NORETAIN NOLOG"                                              00037500
                                                                        00162000
/* IECTMS9 0863,427506,DFHSM   ,SYS03590,PERMANENT                      00162101
   ,0001,.BACKTAPE.DATASET */                                           00162201
"TRAP ADD("TrapId()")",                                                 00162301
"WTO('IECTMS9 *')",                                                     00162401
   Globals,                                                             00162501
  "SUP ENA NORETAIN NOLOG NOHCOPY"                                      00162604
                                                                        00162701
/* IEFTMS28 QSAM ACCESS METHOD SELECTED FOR EARLOUT */                  00162803
"TRAP ADD("TrapId()")",                                                 00163003
"WTO('IEFTMS28 *')",                                                    00163103
   Globals,                                                             00163203
  "SUP ENA NORETAIN NOLOG"                                              00163303
"TRAP ADD("TrapId()")",                                                 00163405
"WTO('+IEFTMS28 *')",                                                   00163505
   Globals,                                                             00163605
  "SUP ENA NORETAIN NOLOG"                                              00163705
                                                                        00163805
/* IEFTMS30 005 BUFFERS ALLOCATED FOR EARLOUT */                        00163905
"TRAP ADD("TrapId()")",                                                 00164005
"WTO('IEFTMS30 *')",                                                    00164105
   Globals,                                                             00164205
  "SUP ENA NORETAIN NOLOG"                                              00164305
"TRAP ADD("TrapId()")",                                                 00164405
"WTO('+IEFTMS30 *')",                                                   00164505
   Globals,                                                             00164605
  "SUP ENA NORETAIN NOLOG"                                              00164705
                                                                        00164805
/* TMSTMSTV-00 308767 EXPIRE COMPLETE - EDMID=HSM */                    00164905
"TRAP ADD("TrapId()")",                                                 00165005
"WTO('TMSTMSTV-00 *')",                                                 00165105
   Globals,                                                             00165205
  "SUP ENA NORETAIN NOLOG"                                              00165305
                                                                        00165405
/*%INCLUDE AO$MCFE */                                                   00166005
