/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.2  2006.05.24   08:13:58.719730 */              00030101
/*                                                                      00031000
                                                                        00032000
   Build Traps for group POVI.                                          00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "POVI"                                                      00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(AOMPOVI)"                                            00036801
                                                                        00036900
/* KLVFL001 ALL PENDING VSAM CHANGES HAVE BEEN WRITTEN TO DASD    */    00037000
"TRAP ADD("TrapId()")",                                                 00037100
"WTO('KLVFL001 *')",                                                    00037200
   Globals,                                                             00037300
  "SUP ENA NORETAIN NOLOG"                                              00037400
                                                                        00037500
/* KLVFL002 ALL PENDING RKLVLOG RECORDS HAVE BEEN WRITTEN         */    00037600
"TRAP ADD("TrapId()")",                                                 00037700
"WTO('KLVFL002 *')",                                                    00037800
   Globals,                                                             00037900
  "SUP ENA NORETAIN NOLOG"                                              00038000
                                                                        00038100
/* KLVFL003 ALL PENDING NAF RECORDS HAVE BEEN WRITTEN             */    00038200
"TRAP ADD("TrapId()")",                                                 00038300
"WTO('KLVFL003 *')",                                                    00038400
   Globals,                                                             00038500
  "SUP ENA NORETAIN NOLOG"                                              00038600
                                                                        00038700
/* KLVTQ101 CHANGE OF DAY PROCESSING COMPLETE: DATE(03/06/2003)   */    00038800
"TRAP ADD("TrapId()")",                                                 00039000
"WTO('KLVTQ101 *')",                                                    00039100
   Globals,                                                             00039200
  "SUP ENA NORETAIN NOLOG"                                              00039300
                                                                        00040000
/* KLVVT251 SESSION SETUP ERROR: POOL(pool) APPLID(applid) PLU(plu)     00050000
   REQSTAT(rcfb) */                                                     00051000
"TRAP ADD("TrapId()")",                                                 00060000
"WTO('KLVVT251 *')",                                                    00070000
   Globals,                                                             00080000
  "SUP ENA NORETAIN NOLOG"                                              00090000
                                                                        00100000
/*%INCLUDE AO$MCFE */                                                   00163000
