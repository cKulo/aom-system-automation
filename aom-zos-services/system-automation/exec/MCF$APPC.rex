/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for APPC                                                 00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "APPC"                                                      00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = ""                                                            00036800
                                                                        00036900
/*                                                                      00037000
   ATB052E LOGICAL UNIT luname FOR TRANSACTION SCHEDULER schedname NOT  00037100
          ACTIVATED IN THE APPC CONFIGURATION. REASON CODE =            00037200
          error-field-value.                                            00037300
*/                                                                      00037400
"TRAP ADD("TrapId()")",                                                 00037500
"WTO('ATB052E *')",                                                     00037600
   Globals,                                                             00037700
  "SUP ENA NORETAIN NOLOG"                                              00037800
                                                                        00037900
/*%INCLUDE AO$MCFE */                                                   00163000
