/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.03  2004.08.11   16:17:42.329932 */             00030103
/*                                                                      00031000
                                                                        00032000
   Build Traps for CA7 message suppression.                             00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "CA7"                                                       00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* +CA-7. */                                                            00037003
"TRAP ADD("TrapId()")",                                                 00037200
"WTO('+CA-7.*')",                                                       00037303
   Globals,                                                             00037400
  "SUP ENA NORETAIN NOLOG"                                              00037500
                                                                        00037703
/* CA-7.I32V   FREE FOR VIRTUAL TERMINAL FAILED */                      00037803
"TRAP ADD("TrapId()")",                                                 00038303
"WTO('CA-7.I32V *')",                                                   00038403
   Globals,                                                             00038503
  "SUP ENA NORETAIN NOLOG"                                              00038603
                                                                        00038703
/* CA-7.LOST - (00,00) SYN CLSDST FOR VTM002 */                         00038803
"TRAP ADD("TrapId()")",                                                 00038903
"WTO('CA-7.LOST *')",                                                   00039003
   Globals,                                                             00039103
  "SUP ENA NORETAIN NOLOG"                                              00039203
                                                                        00039303
/* CA-7.822 - (BL1    ) CLOSED */                                       00039403
"TRAP ADD("TrapId()")",                                                 00039503
"WTO('CA-7.822 *')",                                                    00039603
   Globals,                                                             00039703
  "SUP ENA NORETAIN NOLOG"                                              00039803
                                                                        00039903
/* CA-7.928 - LOG DATASET CLOSED */                                     00040003
"TRAP ADD("TrapId()")",                                                 00040103
"WTO('CA-7.928 *')",                                                    00040203
   Globals,                                                             00040303
  "SUP ENA NORETAIN NOLOG"                                              00040403
                                                                        00040503
/* +CA-7.U7SVC-00  (I0DEMAND)  PROCESS COMPLETE JOBSTEP=CA7SVC  ,       00040603
    PROCSTEP=U7SVC   , NODE=        , OPT=UC07 */                       00040703
"TRAP ADD("TrapId()")",                                                 00041203
"WTO('CA-7.U7SVC-*')",                                                  00041303
   Globals,                                                             00041403
  "SUP ENA NORETAIN NOLOG"                                              00041503
                                                                        00042003
/*%INCLUDE AO$MCFE */                                                   00050003
