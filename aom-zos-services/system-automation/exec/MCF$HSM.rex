/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.03  2004.08.12   12:08:01.552033 */             00030103
/*                                                                      00031000
                                                                        00032000
   Build Traps for group HSM.                                           00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "HSM"                                                       00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(DFHSM)"                                              00036800
                                                                        00036900
/* ARC0038I RESOURCE MANAGER SUCCESSFULLY ADDED. */                     00037000
/* ARC0038I (CONT.) RETURN CODE=00               */                     00037100
"TRAP ADD("TrapId()")",                                                 00037200
"WTO('ARC0038I *')",                                                    00037300
   Globals,                                                             00037400
  "SUP ENA NORETAIN NOLOG"                                              00039000
                                                                        00040000
/* ARC0100I SETSYS COMMAND COMPLETED */                                 00040100
"TRAP ADD("TrapId()")",                                                 00040200
"WTO('ARC0100I *')",                                                    00040300
   Globals,                                                             00040400
  "SUP ENA NORETAIN NOLOG"                                              00040500
                                                                        00040600
/* ARC0103I INVALID SETSYS PARAMETER NOTRACE */                         00040700
"TRAP ADD("TrapId()")",                                                 00040800
"WTO('ARC0103I *')",                                                    00040900
   Globals,                                                             00041000
  "SUP ENA NORETAIN NOLOG"                                              00041100
                                                                        00041200
/* ARC0120I MIGRATION VOLUME HMIG01 ADDED, RC=0000,   */                00041300
/* ARC0120I (CONT.) REAS=0000                         */                00041400
/* ARC0120I PRIMARY VOLUME OS390X ADDED, RC=0000,     */                00041500
/* ARC0120I (CONT.) REAS=0000                         */                00041600
/* ARC0120I PRIMARY VOLUME OS0491 NOT ADDED, RC=0082, */                00041700
/* ARC0120I (CONT.) REAS=0004                         */                00041800
"TRAP ADD("TrapId()")",                                                 00041900
"WTO('ARC0120I *')",                                                    00042000
   Globals,                                                             00042100
  "SUP ENA NORETAIN NOLOG"                                              00042200
                                                                        00042300
/* ARC0180I USER Z99915B AUTHORIZATION IS CHANGED */                    00042400
"TRAP ADD("TrapId()")",                                                 00042500
"WTO('ARC0180I *')",                                                    00043000
   Globals,                                                             00044000
  "SUP ENA NORETAIN NOLOG"                                              00045000
                                                                        00046000
/* ARC0200I TRAP IN MODULE modname,                                     00046102
   CODE= errcode, {LOG ALWAYS ADDED |                                   00046202
   NODUMP ONCE ADDED | FATAL ONCE                                       00046302
   ADDED | DEBUG ALWAYS ADDED |                                         00046402
   SNAP {ALWAYS | ONCE | NEVER}                                         00046502
   ADDED | ABEND {ALWAYS | ONCE |                                       00046602
   NEVER} ADDED | REMOVED} */                                           00046702
"TRAP ADD("TrapId()")",                                                 00046802
"WTO('ARC0200I *')",                                                    00046902
   Globals,                                                             00047002
  "SUP ENA NORETAIN NOLOG"                                              00047102
                                                                        00047202
/* ARC0208I TRAP FOR ERROR CODE errcode,                                00047302
   MODULE modname, {NODUMP ONCE |                                       00047402
   FATAL ONCE | DEBUG ALWAYS | nnnn                                     00047502
   MAXLIMIT | SNAP {ALWAYS | ONCE |                                     00047602
   NEVER} | ABEND {ALWAYS | ONCE |                                      00047702
   NEVER}} DONE */                                                      00047802
"TRAP ADD("TrapId()")",                                                 00047902
"WTO('ARC0208I *')",                                                    00048002
   Globals,                                                             00048102
  "SUP ENA NORETAIN NOLOG"                                              00048202
                                                                        00048302
/* ARC0229I VOLUME POOL DEFINED FOR SYSMVS */                           00048402
"TRAP ADD("TrapId()")",                                                 00048502
"WTO('ARC0229I *')",                                                    00049000
   Globals,                                                             00049100
  "SUP ENA NORETAIN NOLOG"                                              00049200
                                                                        00112001
                                                                        00112101
/* ARC0353I TAPE VOLUME 341399 SUCCESSFULLY REMOVED                     00113001
   ARC0353I (CONT.) FROM DFSMSHSM'S RACF TAPE VOLUME SET                00114001
   ARC0353I TAPE VOLUME 306088 SUCCESSFULLY ADDED TO                    00115001
   ARC0353I (CONT.) DFSMSHSM'S RACF TAPE VOLUME SET */                  00116001
"TRAP ADD("TrapId()")",                                                 00117001
"WTO('ARC0353I *')",                                                    00118001
  "SUP ENA NORETAIN NOLOG"                                              00119001
                                                                        00119101
/* ARC0365I BACKUP VOLUME 308199 NOW AVAILABLE FOR */                   00120000
/* ARC0365I (CONT.) RECYCLE                        */                   00121000
"TRAP ADD("TrapId()")",                                                 00140000
"WTO('ARC0365I *')",                                                    00150000
  "SUP ENA NORETAIN NOLOG"                                              00151000
                                                                        00152000
                                                                        00155500
/* ARC0421I BACKUP VOLUME 306956 IS NOW MARKED FULL                     00155600
   ARC0421I MIGRATION VOLUME 330750 IS NOW MARKED FULL */               00155700
"TRAP ADD("TrapId()")",                                                 00155800
"WTO('ARC0421I *')",                                                    00155900
  "SUP ENA NORETAIN NOLOG"                                              00156000
                                                                        00156100
                                                                        00156200
/* ARC0519I DADSM PARTREL FUNCTION RELEASED 0 TRACKS ON                 00156300
   ARC0519I (CONT.) VOLUME WORK06 */                                    00156400
"TRAP ADD("TrapId()")",                                                 00156500
"WTO('ARC0519I *')",                                                    00156600
  "SUP ENA NORETAIN NOLOG"                                              00156700
                                                                        00156800
/* ARC0522I SPACE MANAGEMENT STARTING ON VOLUME                         00156900
   ARC0522I (CONT.) WORK03(SMS) AT 22:00:23 ON */                       00157000
"TRAP ADD("TrapId()")",                                                 00157100
"WTO('ARC0522I *')",                                                    00157200
  "SUP ENA NORETAIN NOLOG"                                              00157300
                                                                        00157400
/* ARC0523I SPACE MANAGEMENT ENDED ON VOLUME BTCH60, 0                  00157500
   ARC0523I (CONT.) DATA SET(S) MIGRATED/DELETED, 0 */                  00157600
"TRAP ADD("TrapId()")",                                                 00157700
"WTO('ARC0523I *')",                                                    00157800
  "SUP ENA NORETAIN NOLOG"                                              00157900
                                                                        00158000
/* ARC0580I INTERVAL MIGRATION STARTING   AT 22:00:23                   00158100
   ARC0580I (CONT.) ON 2001/12/04 */                                    00158200
"TRAP ADD("TrapId()")",                                                 00158300
"WTO('ARC0580I *')",                                                    00158400
  "SUP ENA NORETAIN NOLOG"                                              00158500
                                                                        00158600
/* ARC0581I INTERVAL MIGRATION ENDED SUCCESSFULLY AT                    00158700
   ARC0581I (CONT.) 22:00:40 ON 2001/12/04 */                           00158800
"TRAP ADD("TrapId()")",                                                 00158900
"WTO('ARC0581I *')",                                                    00159000
  "SUP ENA NORETAIN NOLOG"                                              00159100
                                                                        00159200
                                                                        00159300
/* ARC0720I AUTOMATIC BACKUP RESTARTING */                              00159400
"TRAP ADD("TrapId()")",                                                 00159500
"WTO('ARC0720I *')",                                                    00159600
  "SUP ENA NORETAIN NOLOG"                                              00159700
                                                                        00159800
/* ARC0721I AUTOMATIC BACKUP ENDING */                                  00159900
"TRAP ADD("TrapId()")",                                                 00160000
"WTO('ARC0721I *')",                                                    00160100
  "SUP ENA NORETAIN NOLOG"                                              00160200
                                                                        00160300
/* ARC0722I BACKUP STARTING ON VOLUME TEST02(SMS) AT   */               00160400
/* ARC0722I (CONT.) 21:10:33 ON 2001/12/04 SYSTEM IPO1 */               00160500
"TRAP ADD("TrapId()")",                                                 00160600
"WTO('ARC0722I *')",                                                    00160700
  "SUP ENA NORETAIN NOLOG"                                              00160800
                                                                        00160900
/* ARC0723I BACKUP ENDING ON VOLUME LIBR00 AT 21:10:37,*/               00161000
/* ARC0723I (CONT.) 0 DATA SETS BACKED UP              */               00161100
"TRAP ADD("TrapId()")",                                                 00161200
"WTO('ARC0723I *')",                                                    00161300
  "SUP ENA NORETAIN NOLOG"                                              00161400
                                                                        00161500
/* ARC0728I VTOC FOR VOLUME SYS019 COPIED TO DATA SET  */               00161600
/* ARC0728I (CONT.) HSMBCKA.VTOC.T301421.VSYS019.D01338*/               00161700
/* ARC0728I (CONT.) ON VOLUME HMIG03                   */               00161800
"TRAP ADD("TrapId()")",                                                 00161900
"WTO('ARC0728I *')",                                                    00162000
  "SUP ENA NORETAIN NOLOG"                                              00162100
                                                                        00162200
                                                                        00162401
/* ARC0832I RECYCLE STARTING ON VOLUME 308062 AT                        00162501
   ARC0832I (CONT.) 12:18:35 ON 2002/01/16 SYSTEM IPO1 */               00162601
"TRAP ADD("TrapId()")",                                                 00162701
"WTO('ARC0832I *')",                                                    00162803
  "SUP ENA NORETAIN NOLOG"                                              00162901
                                                                        00163001
/* ARC0833I RECYCLE ENDED ON VOLUME 308003, 000001                      00163101
   ARC0833I (CONT.) DATA SETS MOVED, TIME 12:18:35,                     00163201
   ARC0833I (CONT.) RC=0000, REAS=00000000 */                           00163301
"TRAP ADD("TrapId()")",                                                 00163401
"WTO('ARC0833I *')",                                                    00163503
  "SUP ENA NORETAIN NOLOG"                                              00163601
                                                                        00164000
/*%INCLUDE AO$MCFE */                                                   00170000
