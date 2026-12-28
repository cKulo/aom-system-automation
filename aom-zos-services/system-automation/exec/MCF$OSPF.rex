/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.2  2006.12.14   11:15:14.907935 */              00030101
/*                                                                      00030200
                                                                        00030300
   Build Traps for group CA1.                                           00030400
                                                                        00030500
*/                                                                      00030600
                                                                        00030700
GrpName   = "OSPF"                                                      00030800
GrpStart  = "00:00:00"                                                  00030900
GrpStop   = "24:00:00"                                                  00031000
GrpSystem = "*"                                                         00032000
                                                                        00033000
/*%INCLUDE AO$MCFB */                                                   00034000
                                                                        00035000
Globals = "JOBNAME(TCPOMPRT)"                                           00036000
                                                                        00036100
/*                                                                      00036200
   EZZ7921I OSPF ADJACENCY FAILURE, NEIGHBOR 10.88.181.32, OLD STATE 16 00036300
   , NEW STATE 8, EVENT 15                                              00036500
*/                                                                      00036600
"TRAP ADD("TrapId()")",                                                 00036700
"WTO('EZZ7921I *')",                                                    00036801
   Globals,                                                             00036900
  "SUP ENA NORETAIN NOLOG NEWROUT(11)"                                  00037001
                                                                        00038000
                                                                        00165100
/*%INCLUDE AO$MCFE */                                                   00165200
