/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.00  2004.08.12   07:51:14.698193 */             00030100
/*                                                                      00030200
                                                                        00030300
   Build Traps for SAP R/2 message suppression                          00030400
                                                                        00030500
*/                                                                      00030600
                                                                        00030700
GrpName   = "SAPR2"                                                     00030800
GrpStart  = "00:00:00"                                                  00030900
GrpStop   = "24:00:00"                                                  00031000
GrpSystem = "*"                                                         00032000
                                                                        00033000
/*%INCLUDE AO$MCFB */                                                   00034000
                                                                        00035000
Globals = "JOBNAME(*)"                                                  00036000
                                                                        00036100
/*                                                                      00036200
   F PCICS9,D1SI SBDC                                                   00036300
   +07:08:06 SAPTHCI 518: Batch Input gestartet.                        00036400
   +PCICS9   U084 120804 070811 D0002  12 ACCOUNT_ALPS      B007     1  00036500
   +PCICS9   U084 120804 070811 D0002  12 KREDITOREN        B007     1  00036600
   +PCICS9   U084 120804 070811 D0002  12 ACC-CORR-LND      B007     1  00036800
   +PCICS9   U084 120804 070811 D0002  12 FAKTUEB           B007     1  00037000
    ....                                                                00037100
   +07:08:16 SAPTHCI 500: Sitzung beendet.                              00037200
*/                                                                      00037300
"TRAP ADD("TrapId()")",                                                 00037400
"WTO('+PCICS1 U084 *')",                                                00037500
   Globals,                                                             00037600
  "SUP ENA NORETAIN NOLOG"                                              00037700
                                                                        00037800
"TRAP ADD("TrapId()")",                                                 00037900
"WTO('+TCICS1 U084 *')",                                                00038000
   Globals,                                                             00039000
  "SUP ENA NORETAIN NOLOG"                                              00040000
                                                                        00040100
"TRAP ADD("TrapId()")",                                                 00040200
"WTO('+PCICS9 U084 *')",                                                00040300
   Globals,                                                             00040400
  "SUP ENA NORETAIN NOLOG"                                              00040500
                                                                        00040600
"TRAP ADD("TrapId()")",                                                 00040700
"WTO('+TCICS9 U084 *')",                                                00040800
   Globals,                                                             00040900
  "SUP ENA NORETAIN NOLOG"                                              00041000
                                                                        00041100
                                                                        00041200
/*%INCLUDE AO$MCFE */                                                   00042000
