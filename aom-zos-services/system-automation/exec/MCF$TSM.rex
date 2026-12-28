/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.06  2005.10.03   10:57:02.391921 */             00030106
/*                                                                      00031000
                                                                        00032000
   Build Traps for Tivoli Storage Manager message suppression.          00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "TIVSM"                                                     00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(TIVSM)"                                              00036800
                                                                        00036900
/* ANR0403I Session 1 ended for node OMVS (OEMVS). */                   00037200
"TRAP ADD("TrapId()")",                                                 00037403
"WTO('ANR0403I *')",                                                    00037503
"SUP ENA NORETAIN NOLOG" Globals                                        00037703
                                                                        00037800
/* ANR0405I Session 1116 ended for administrator .... (WebBrowser) */   00038004
"TRAP ADD("TrapId()")",                                                 00038203
     "WTO('ANR0405I *')",                                               00038304
     "SUP ENA NORETAIN NOLOG" Globals                                   00038403
                                                                        00038800
/* ANR0406I Session 3 started for node OMVS (OEMVS) (BPX-Tcp/Ip         00038904
   10.4.2.1(3396)). */                                                  00039004
"TRAP ADD("TrapId()")",                                                 00039104
     "WTO('ANR0406I *')",                                               00039204
     "SUP ENA NORETAIN NOLOG" Globals                                   00039304
                                                                        00039404
/* ANR0407I Session 1116 started for administrator ... (WebBrowser) */  00039504
"TRAP ADD("TrapId()")",                                                 00039604
     "WTO('ANR0407I *')",                                               00039704
     "SUP ENA NORETAIN NOLOG" Globals                                   00039804
                                                                        00039904
/* ANR0811I Inventory client file expiration started as process 24. */  00040004
"TRAP ADD("TrapId()")",                                                 00040104
     "WTO('ANR0811I *')",                                               00040204
     "SUP ENA NORETAIN NOLOG" Globals                                   00040304
                                                                        00040404
/* ANR0984I Process 1 for SPACE RECLAMATION started in the BACKGROUND   00040504
   at 21:18:47. */                                                      00040604
"TRAP ADD("TrapId()")",                                                 00040704
     "WTO('ANR0984I *')",                                               00040804
     "SUP ENA NORETAIN NOLOG" Globals                                   00040904
                                                                        00041004
/* ANR0986I Process 1 for SPACE RECLAMATION running in the BACKGROUND   00041104
   processed 2106 items for a total of 223,988,883 bytes with a         00041204
   completion state of SUCCESS at 21:26:09. */                          00041304
"TRAP ADD("TrapId()")",                                                 00041404
     "WTO('ANR0986I *')",                                               00041504
     "SUP ENA NORETAIN NOLOG" Globals                                   00041604
                                                                        00041704
/* ANR1000I Migration process 3 started for storage pool                00041804
   ORACLEPOOL. */                                                       00041904
"TRAP ADD("TrapId()")",                                                 00042004
     "WTO('ANR1000I *')",                                               00042104
     "SUP ENA NORETAIN NOLOG" Globals                                   00042204
                                                                        00042304
/* ANR1001I Migration process 5 ended for storage pool ORACLEPOOL. */   00042404
"TRAP ADD("TrapId()")",                                                 00042504
     "WTO('ANR1001I *')",                                               00042604
     "SUP ENA NORETAIN NOLOG" Globals                                   00042704
                                                                        00042804
/* ANR1040I Space reclamation started for volume 356732, storage pool   00042904
   TAPEPOOL-B (process number 1). */                                    00043004
"TRAP ADD("TrapId()")",                                                 00043104
     "WTO('ANR1040I *')",                                               00043204
     "SUP ENA NORETAIN NOLOG" Globals                                   00043304
                                                                        00043404
/* ANR1041I Space reclamation ended for volume 356732. */               00043504
"TRAP ADD("TrapId()")",                                                 00043604
     "WTO('ANR1041I *')",                                               00043704
     "SUP ENA NORETAIN NOLOG" Globals                                   00043804
                                                                        00043904
/* ANR1142I Moving data for collocation cluster 1 of 1 on               00044004
   volume 356732. */                                                    00044104
"TRAP ADD("TrapId()")",                                                 00044204
     "WTO('ANR1142I *')",                                               00044304
     "SUP ENA NORETAIN NOLOG" Globals                                   00044404
                                                                        00044504
/* ANR1044I Removable volume 356732 is required for space               00044604
   reclamation. */                                                      00044704
"TRAP ADD("TrapId()")",                                                 00044804
     "WTO('ANR1044I *')",                                               00044904
     "SUP ENA NORETAIN NOLOG" Globals                                   00045004
                                                                        00045104
/* ANR1210I Backup of primary storage pool TAPEPOOL-BL to copy storage  00045605
   pool COPYPOOL-AL started as process 107. */                          00045805
"TRAP ADD("TrapId()")",                                                 00045903
     "WTO('ANR1210I *')",                                               00046005
     "SUP ENA NORETAIN NOLOG" Globals                                   00046103
                                                                        00046201
/* ANR1212I Backup process 105 ended for storage pool TAPEPOOL-AL. */   00046305
"TRAP ADD("TrapId()")",                                                 00046505
     "WTO('ANR1212I *')",                                               00046605
     "SUP ENA NORETAIN NOLOG" Globals                                   00046705
                                                                        00046805
/* ANR1214I Backup of primary storage pool TAPEPOOL-AL to copy storage  00046905
   pool COPYPOOL-AL has ended.  Files Backed Up: 0, Bytes Backed Up: 0, 00047005
   Unreadable Files: 0, Unreadable Bytes: 0. */                         00047105
"TRAP ADD("TrapId()")",                                                 00047205
     "WTO('ANR1214I *')",                                               00047305
     "SUP ENA NORETAIN NOLOG" Globals                                   00047405
                                                                        00047505
/* ANR1228I Removable volume 120011 is required for storage             00047605
   pool backup. */                                                      00047705
"TRAP ADD("TrapId()")",                                                 00047805
     "WTO('ANR1228I *')",                                               00047905
     "SUP ENA NORETAIN NOLOG" Globals                                   00048005
                                                                        00048105
/* ANR1341I Scratch volume 356732 has been deleted from storage pool    00048205
   TAPEPOOL-B. */                                                       00048305
"TRAP ADD("TrapId()")",                                                 00048405
     "WTO('ANR1341I *')",                                               00048505
     "SUP ENA NORETAIN NOLOG" Globals                                   00048605
                                                                        00048705
/* ANR1360I Output volume 313884 opened (sequence number 14). */        00048805
"TRAP ADD("TrapId()")",                                                 00048905
     "WTO('ANR1360I *')",                                               00049005
     "SUP ENA NORETAIN NOLOG" Globals                                   00049105
                                                                        00049205
/* ANR1362I Output volume 313758 closed (full). */                      00049305
"TRAP ADD("TrapId()")",                                                 00049405
     "WTO('ANR1362I *')",                                               00049505
     "SUP ENA NORETAIN NOLOG" Globals                                   00049605
                                                                        00049705
/* ANR1462I RUN: Command script RECLAIM-START-COPYPOOLS completed */    00049805
"TRAP ADD("TrapId()")",                                                 00049905
     "WTO('ANR1462I *')",                                               00050005
     "SUP ENA NORETAIN NOLOG" Globals                                   00050105
                                                                        00050205
/* ANR1639I Attributes changed for node WVIE127994: .... */             00050305
"TRAP ADD("TrapId()")",                                                 00050405
     "WTO('ANR1639I *')",                                               00050505
     "SUP ENA NORETAIN NOLOG" Globals                                   00050605
                                                                        00050705
/* ANR2017I Administrator B48835A issued command: ... */                00050805
"TRAP ADD("TrapId()")",                                                 00050905
     "WTO('ANR2017I *')",                                               00051005
     "SUP ENA NORETAIN NOLOG" Globals                                   00051105
                                                                        00051205
/* ANR2110I BACKUP STGPOOL started as process 107. */                   00051305
"TRAP ADD("TrapId()")",                                                 00051405
     "WTO('ANR2110I *')",                                               00051505
     "SUP ENA NORETAIN NOLOG" Globals                                   00051605
                                                                        00051705
/* ANR2202I Storage pool TAPEPOOL-A updated. */                         00051805
"TRAP ADD("TrapId()")",                                                 00051905
     "WTO('ANR2202I *')",                                               00052005
     "SUP ENA NORETAIN NOLOG" Globals                                   00052105
                                                                        00052205
/* ANR2507I Schedule DAILY_BACKUP for domain STANDARD started at        00052305
   10.08.2004 21:00:00 for node PROSLH01 completed successfully at      00052405
   10.08.2004 21:13:29. */                                              00052505
"TRAP ADD("TrapId()")",                                                 00052605
     "WTO('ANR2507I *')",                                               00052705
     "SUP ENA NORETAIN NOLOG" Globals                                   00052805
                                                                        00052905
/* ANR2561I Schedule prompter contacting OMVS (session 2) to start a    00053005
   scheduled operation. */                                              00053105
"TRAP ADD("TrapId()")",                                                 00053205
     "WTO('ANR2561I *')",                                               00053305
     "SUP ENA NORETAIN NOLOG" Globals                                   00053405
                                                                        00053505
/* ANR2562I Automatic event record deletion started. */                 00053605
"TRAP ADD("TrapId()")",                                                 00053705
     "WTO('ANR2562I *')",                                               00053805
     "SUP ENA NORETAIN NOLOG" Globals                                   00053905
                                                                        00054005
/* ANR2563I Removing event records dated prior to .... */               00054105
"TRAP ADD("TrapId()")",                                                 00054205
     "WTO('ANR2563I *')",                                               00054305
     "SUP ENA NORETAIN NOLOG" Globals                                   00054405
                                                                        00054505
/* ANR2564I Automatic event record deletion ended -                     00054605
   46 records deleted. */                                               00054705
"TRAP ADD("TrapId()")",                                                 00054805
     "WTO('ANR2564I *')",                                               00054905
     "SUP ENA NORETAIN NOLOG" Globals                                   00055005
                                                                        00055105
/* ANR2565I 0 schedules for immediate client actions have               00055205
   been deleted. */                                                     00055305
                                                                        00055405
"TRAP ADD("TrapId()")",                                                 00055505
     "WTO('ANR2565I *')",                                               00055605
     "SUP ENA NORETAIN NOLOG" Globals                                   00055705
                                                                        00055805
/* ANR2578W Schedule .... in domain ..... for node ...                  00055905
   has missed its scheduled start up window. */                         00056005
"TRAP ADD("TrapId()")",                                                 00056105
     "WTO('ANR2578I *')",                                               00056205
     "SUP ENA NORETAIN NOLOG" Globals                                   00056305
                                                                        00056405
/* ANR2751I Scheduled command DAILY completed successfully. */          00056505
"TRAP ADD("TrapId()")",                                                 00056605
     "WTO('ANR2751I *')",                                               00056705
     "SUP ENA NORETAIN NOLOG" Globals                                   00056805
                                                                        00056905
/* ANR4554I Backed up 2627904 of 3150742 database pages. */             00057005
"TRAP ADD("TrapId()")",                                                 00057105
     "WTO('ANR4554I *')",                                               00057205
     "SUP ENA NORETAIN NOLOG" Globals                                   00057305
                                                                        00057405
                                                                        00057505
/* ANR5208I Dismounting volume 321425 (updated). */                     00057605
"TRAP ADD("TrapId()")",                                                 00057705
     "WTO('ANR5208I *')",                                               00057805
     "SUP ENA NORETAIN NOLOG" Globals                                   00057905
                                                                        00058005
/* ANR5209I Dismounting volume 356732 (read-only access). */            00058105
"TRAP ADD("TrapId()")",                                                 00058205
     "WTO('ANR5209I *')",                                               00058305
     "SUP ENA NORETAIN NOLOG" Globals                                   00058405
                                                                        00058505
/* ANR5216I CARTRIDGE 356732 is expected to be mounted (R/O). */        00058605
"TRAP ADD("TrapId()")",                                                 00058705
     "WTO('ANR5216I *')",                                               00058805
     "SUP ENA NORETAIN NOLOG" Globals                                   00058905
                                                                        00059005
/* ANR5217I Dismounting volume 120182 - 60 minute mount retention       00059105
   expired. */                                                          00059205
"TRAP ADD("TrapId()")",                                                 00059305
     "WTO('ANR5217I *')",                                               00059405
     "SUP ENA NORETAIN NOLOG" Globals                                   00059505
                                                                        00059705
/* ANR5220I Deleting CARTRIDGE 356732 from Storage Pool TAPEPOOL-B.*/   00059805
"TRAP ADD("TrapId()")",                                                 00059905
     "WTO('ANR5220I *')",                                               00060005
     "SUP ENA NORETAIN NOLOG" Globals                                   00060105
                                                                        00060205
/* ANR5321I End of volume reached for 120004 on device 0950.*/          00060305
"TRAP ADD("TrapId()")",                                                 00060405
     "WTO('ANR5321I *')",                                               00060505
     "SUP ENA NORETAIN NOLOG" Globals                                   00060605
                                                                        00060705
/* ANR5323I Assigning volume 120033 to SCRTCH.*/                        00060805
"TRAP ADD("TrapId()")",                                                 00060905
     "WTO('ANR5323I *')",                                               00061005
     "SUP ENA NORETAIN NOLOG" Globals                                   00061105
                                                                        00061205
/* ANR5333I Assigning volume 313884 to DBBKUP.*/                        00061305
"TRAP ADD("TrapId()")",                                                 00061405
     "WTO('ANR5333I *')",                                               00061505
     "SUP ENA NORETAIN NOLOG" Globals                                   00061605
                                                                        00061705
/* ANR5334W Volume 313758 reached end of tape.*/                        00061805
"TRAP ADD("TrapId()")",                                                 00061905
     "WTO('ANR5334W *')",                                               00062005
     "SUP ENA NORETAIN NOLOG" Globals                                   00062105
                                                                        00062205
                                                                        00062305
                                                                        00062405
/* ANR6913W PREPARE: No volumes with backup data exist in copy storage  00062505
   ANR6924W PREPARE: No recovery instructions defined for machine SYSA. 00062605
   ANR6925W PREPARE: No machine characteristics defined for machine     00062705
   SYSA.                                                                00062805
   ANR6923W PREPARE: No recovery media defined for machine SYSA.        00062905
   ANR6900I PREPARE: The recovery plan file                             00063005
   'TSM.DRM.PLAN.J2004224.T145236' was created. */                      00063105
"TRAP ADD("TrapId()")",                                                 00064005
     "WTO('ANR69##I *')",                                               00070003
     "SUP ENA NORETAIN NOLOG" Globals                                   00070103
"TRAP ADD("TrapId()")",                                                 00071003
     "WTO('ANR69##W *')",                                               00072003
     "SUP ENA NORETAIN NOLOG" Globals                                   00073003
                                                                        00080002
                                                                        00090002
/*%INCLUDE AO$MCFE */                                                   00310000
