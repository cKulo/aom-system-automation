/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for group NSY.                                           00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "NSY"                                                       00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(NSPY*)"                                              00036800
                                                                        00036900
/* NSY0000 - NETSPY, VERSION 6.0.SP03, */                               00037000
"TRAP ADD("TrapId()")",                                                 00037200
"WTO('NSY0000 *')",                                                     00037300
   Globals,                                                             00037400
  "SUP ENA NORETAIN NOLOG"                                              00037500
                                                                        00037600
/* NSY0005 - MTR163A1 SESSION WITH NETSPY TERMINATED */                 00037700
"TRAP ADD("TrapId()")",                                                 00037800
"WTO('NSY0005 *')",                                                     00037900
   Globals,                                                             00038000
  "SUP ENA NORETAIN NOLOG"                                              00038100
                                                                        00038200
/* NSY0006 - MTR11731 LOGOFF FROM NETSPY IN PROGRESS */                 00038300
"TRAP ADD("TrapId()")",                                                 00038400
"WTO('NSY0006 *')",                                                     00038500
   Globals,                                                             00038600
  "SUP ENA NORETAIN NOLOG"                                              00038700
                                                                        00038800
/* NSY0091 - LOG1     LOG IS NOW FULL - SWITCHING TO NEXT LOG */        00038900
"TRAP ADD("TrapId()")",                                                 00039000
"WTO('NSY0091 *')",                                                     00039100
   Globals,                                                             00039200
  "SUP ENA NORETAIN NOLOG"                                              00039300
                                                                        00040000
/* NSY0262 - MTR163A1 SESSION WITH NETSPY STARTED */                    00042000
"TRAP ADD("TrapId()")",                                                 00060000
"WTO('NSY0262 *')",                                                     00070000
   Globals,                                                             00080000
  "SUP ENA NORETAIN NOLOG"                                              00090000
                                                                        00100000
/* NSY0263 - MTR163A1 LOGON TO NETSPY IN PROGRESS */                    00101000
"TRAP ADD("TrapId()")",                                                 00110000
"WTO('NSY0263 *')",                                                     00120000
   Globals,                                                             00130000
  "SUP ENA NORETAIN NOLOG"                                              00140000
                                                                        00150000
/* NSY4880 - 10.1.194.5      - SNMPAPI SELECT ERROR - TIMER EXPIRED */  00160001
"TRAP ADD("TrapId()")",                                                 00161001
"WTO('NSY4880 *')",                                                     00162001
   Globals,                                                             00162101
  "SUP ENA NORETAIN NOLOG"                                              00162201
                                                                        00162301
/*%INCLUDE AO$MCFE */                                                   00163000
