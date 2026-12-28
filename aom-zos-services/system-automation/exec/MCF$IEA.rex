/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.00  2004.11.25   11:40:06.257225 */             00030100
/*                                                                      00031000
                                                                        00032000
   Build Traps for group IEA.                                           00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "IEA"                                                       00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* IEA480E 0860,TAPE,3490,SERIOUS                                       00037000
   ALERT,SER=0113-70297,MC=F2,ES=77,ID=E4,REF=                          00037100
   60E1-381E-381E,UM=0000-22C5-80 */                                    00037200
                                                                        00037300
"TRAP ADD("TrapId()")",                                                 00037400
"WTO('IEA480E *')",                                                     00037500
   Globals,                                                             00037600
  "ALLOW ENA NORETAIN LOG ADDDESC(2)"                                   00037700
                                                                        00037800
/*%INCLUDE AO$MCFE */                                                   00043000
