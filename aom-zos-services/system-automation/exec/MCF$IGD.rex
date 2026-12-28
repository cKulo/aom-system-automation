/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for group IGD.                                           00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "IGD"                                                       00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* IGD008I NEW CONFIGURATION ACTIVATED FROM SCDS SMS.SCDS */            00037000
"TRAP ADD("TrapId()")",                                                 00037200
"WTO('IGD008 *')",                                                      00037300
   Globals,                                                             00037400
  "SUP ENA NORETAIN NOLOG"                                              00037500
                                                                        00037600
                                                                        00037700
/* IGD17054I DATA SET NOT FOUND FOR DELETE/RENAME ON VOLUME volser      00037800
   DATA SET IS dsname */                                                00037900
"TRAP ADD("TrapId()")",                                                 00038000
"WTO('IGD17054I *')",                                                   00038100
   Globals,                                                             00038200
  "SUP ENA NORETAIN NOLOG"                                              00038300
                                                                        00038400
/* IGD17060I DELETE/RENAME FAILED BECAUSE DATA SET IS OPEN ON VOLUME    00038500
   volser DATA SET IS dsname */                                         00038600
"TRAP ADD("TrapId()")",                                                 00038700
"WTO('IGD17060I *')",                                                   00038800
   Globals,                                                             00038900
  "SUP ENA NORETAIN NOLOG"                                              00039000
                                                                        00039100
/* IGD17272I VOLUME SELECTION HAS FAILED FOR INSUFFICIENT SPACE FOR     00039200
   DATA SET dsname                                                      00039300
   JOBNAME (job     ) STEPNAME (step    )                               00039400
   PROGNAME (prog ) DDNAME (N/A     )                                   00039500
   REQUESTED SPACE QUANTITY = 328104 KB                                 00039600
   STORCLAS (.......) MGMTCLAS (......) DATACLAS (........)             00039700
   STORGRPS (.......  ) */                                              00039800
"TRAP ADD("TrapId()")",                                                 00039900
"WTO('IGD17272I *')",                                                   00040000
   Globals,                                                             00040100
  "SUP ENA NORETAIN NOLOG"                                              00041000
                                                                        00050000
/*%INCLUDE AO$MCFE */                                                   00163000
