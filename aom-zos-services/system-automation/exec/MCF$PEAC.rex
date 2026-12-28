/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Handle some PEAC Messages                                            00033000
                                                                        00033500
*/                                                                      00033600
                                                                        00033700
   GrpName   = "PEAC"                                                   00033801
   GrpStart  = "00:00:00"                                               00033900
   GrpStop   = "24:00:00"                                               00034000
   GrpSystem = "*"                                                      00035000
                                                                        00036000
/*%INCLUDE AO$MCFB */                                                   00037000
                                                                        00038000
/*  Insert your Trap commands below this line !!! */                    00038100
                                                                        00038200
                                                                        00038300
Globals = "JOBNAME(*)"                                                  00038400
                                                                        00038500
/* +PCC064  PEACLOG INITIALISATION SUPPRESSED .... */                   00038600
"TRAP ADD("TrapID()")",                                                 00038800
"WTO('+PCC064 *')",                                                     00038900
   Globals,                                                             00039000
  "SUP ENA NORETAIN NOLOG NEWROUT(11) NEWDESC(4) NOHCOPY"               00039103
                                                                        00040000
/* +PCC098  PEAC PROCESSING COMPLETED. */                               00040100
"TRAP ADD("TrapID()")",                                                 00040200
"WTO('+PCC098 *')",                                                     00040300
   Globals,                                                             00040400
  "SUP ENA NORETAIN NOLOG NEWROUT(11) NEWDESC(4) NOHCOPY"               00040504
                                                                        00040700
/* +PCC105  PEAC RUN R2.V92A MVS */                                     00041003
"TRAP ADD("TrapID()")",                                                 00042000
"WTO('+PCC105 *')",                                                     00043003
   Globals,                                                             00044000
  "SUP ENA NORETAIN NOLOG NEWROUT(11) NEWDESC(4) NOHCOPY"               00044104
                                                                        00046000
/* +PCC162  *EXECUTE* COMMAND IN PROCESS WITH REREAD (DEFAULT) ... */   00047003
"TRAP ADD("TrapID()")",                                                 00048003
"WTO('+PCC162 *')",                                                     00049003
   Globals,                                                             00049103
  "SUP ENA NORETAIN NOLOG NEWROUT(11) NEWDESC(4) NOHCOPY"               00049204
                                                                        00049403
                                                                        00050000
/*  Insert your Trap commands above this line !!! */                    00060000
                                                                        00070000
/*%INCLUDE AO$MCFE */                                                   00080000
