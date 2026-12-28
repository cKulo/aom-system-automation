/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for group XID.                                           00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "XID"                                                       00038107
GrpStart  = "00:00:00"                                                  00038207
GrpStop   = "24:00:00"                                                  00038307
GrpSystem = "SY2"                                                       00038407
                                                                        00038505
/*%INCLUDE AO$MCFB */                                                   00038606
                                                                        00038706
Globals = "JOBNAME(NET) JOBTYPE(STC)"                                   00038800
                                                                        00038900
/* IST680I CONNECTION REQUEST DENIED - ID = * PU GEN NOT SUPPORTED */   00039000
"TRAP ADD("TrapId()")",                                                 00039104
"WTO('IST680I * PU GEN NOT SUPPORTED *')",                              00039200
   Globals,                                                             00039300
  "SUP ENA NORETAIN NOLOG NOHCOPY"                                      00039403
                                                                        00039500
/* IST680I CONNECTION REQUEST DENIED - ID = * INVALID NETWORK NAME */   00039600
"TRAP ADD("TrapId()")",                                                 00039704
"WTO('IST680I * INVALID NETWORK NAME *')",                              00040000
   Globals,                                                             00050000
  "SUP ENA NORETAIN NOLOG NOHCOPY"                                      00051003
                                                                        00070000
                                                                        00153100
/*%INCLUDE AO$MCFE */                                                   00153200
