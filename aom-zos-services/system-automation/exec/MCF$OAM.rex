/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for OAM message suppression.                             00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "OAM"                                                       00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* CBR3750I Message from library MVTSB: VTS Database                    00037000
    Backup written to Physical Tape 211856. */                          00037200
"TRAP ADD("TrapId()")",                                                 00037300
"WTO('CBR3750I *')",                                                    00037400
   Globals,                                                             00037500
  "SUP ENA NORETAIN NOLOG"                                              00037600
                                                                        00037700
/*%INCLUDE AO$MCFE */                                                   00050000
