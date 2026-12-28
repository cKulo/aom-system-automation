/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for group SYSVIEW.                                       00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "SYSVIEW"                                                   00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(SVW*)"                                               00036800
                                                                        00036900
/* GSVX321W (MVSDATA) Threshold DEVICE DEVBUSY% R3X103 NORMAL V=0       00037000
   W=18.75 P=25.00  */                                                  00037100
"TRAP ADD("TrapId()")",                                                 00037200
"WTO('GSVX321W *')",                                                    00037300
   Globals,                                                             00037400
  "SUP ENA NORETAIN NOLOG"                                              00037500
                                                                        00037600
/*%INCLUDE AO$MCFE */                                                   00163000
