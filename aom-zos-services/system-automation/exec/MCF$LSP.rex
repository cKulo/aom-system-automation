/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.01  2004.08.11   09:31:25.388919 */             00030101
/*                                                                      00031000
                                                                        00032000
   Build Traps for Lasersoft message suppression.                       00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "LSOFT"                                                     00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* +<<12/20/96>> - LASERSOFT BATCH SPOOL INTERFACE */                   00037000
"TRAP ADD("TrapId()")",                                                 00037200
"WTO('+<<##/##/##>> - LASERSOFT BATCH SPOOL INTERFACE*')",              00037301
   Globals,                                                             00037400
  "SUP ENA NORETAIN NOLOG"                                              00037500
                                                                        00037600
/* +<<LPDSPOOL>> - SPOOLFILE ( 2237) WROTE FOR PRINTER (QD64) */        00037700
"TRAP ADD("TrapId()")",                                                 00037800
"WTO('+<<LPDSPOOL>> - SPOOLFILE * WROTE FOR PRINTER *')",               00037901
   Globals,                                                             00038000
  "SUP ENA NORETAIN NOLOG"                                              00038100
                                                                        00039000
/*%INCLUDE AO$MCFE */                                                   00050000
