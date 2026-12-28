/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for CompuWare message suppression.                       00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GRPNAME   = "COMPUWARE"                                                 00036102
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/*                                                                      00037000
LM6042I CWLM PRODUCT STROBE_MVS VERSION 02.31 UPDATED ON CHECKPOINT FILE00037100
*/                                                                      00039400
"TRAP ADD("TrapId()")",                                                 00039500
"WTO('LM6042I *')",                                                     00039600
   Globals,                                                             00039700
  "SUP ENA NORETAIN NOLOG"                                              00039800
                                                                        00039900
/*                                                                      00040001
LM6043I CWLM THE A/S_MGMT OPTION OF STROBE_MVS VERSION 02.31 UPDATED ON 00042001
        CHECKPOINT FILE                                                 00043001
*/                                                                      00044001
"TRAP ADD("TrapId()")",                                                 00045001
"WTO('LM6043I *')",                                                     00046001
   Globals,                                                             00047001
  "SUP ENA NORETAIN NOLOG"                                              00048001
                                                                        00049001
/*%INCLUDE AO$MCFE */                                                   00050001
