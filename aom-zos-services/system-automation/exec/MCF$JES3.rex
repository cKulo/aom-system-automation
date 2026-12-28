/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.11  2004.08.11   09:47:09.431540 */             00030111
/*                                                                      00031000
                                                                        00032000
   Build Traps for group JES3.                                          00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "JES3"                                                      00036104
GrpStart  = "00:00:00"                                                  00036204
GrpStop   = "24:00:00"                                                  00036305
GrpSystem = "*"                                                         00036404
                                                                        00036503
/*%INCLUDE AO$MCFB */                                                   00037000
                                                                        00038006
/* IAT1600 JOB jobname  (JOB06055) LINES EXCEEDED BY 10,000 */          00110008
"TRAP ADD("TrapId()")",                                                 00120002
"WTO('IAT1600 *')",                                                     00130008
  "SUP ENA NORETAIN NOLOG"                                              00152001
                                                                        00153000
/* IAT1613 JOB CADSXTAR (JOB09326) SYSTEM MESSAGE COUNT IS 10,000 */    00153111
"TRAP ADD("TrapId()")",                                                 00153211
"WTO('IAT1613 *')",                                                     00153311
  "SUP ENA NORETAIN NOLOG"                                              00153411
                                                                        00153511
/* IAT2000 JOB jobname  (JOB08908) SELECTED SY2      GRP=SAP */         00153611
"TRAP ADD("TrapId()")",                                                 00153711
"WTO('IAT2000 *')",                                                     00153811
  "SUP ENA NORETAIN NOLOG"                                              00153911
                                                                        00154011
/* IAT4801 JOB  jobname (jobid)  EXPRESS CANCELED BY INTERPRETER DSP */ 00154111
"TRAP ADD("TrapId()")",                                                 00154211
"WTO('IAT4801 *')",                                                     00154311
  "SUP ENA NORETAIN NOLOG"                                              00154411
                                                                        00154511
/* IAT5110 JOB jobname  (JOB03181) USES     C volser ,SL */             00154611
"TRAP ADD("TrapId()")",                                                 00154711
"WTO('IAT5110 *')",                                                     00154811
  "SUP ENA NORETAIN NOLOG"                                              00154911
                                                                        00155011
/* IAT5200 JOB  jobname (jobid)  IN SETUP ON MAIN=  main */             00155111
"TRAP ADD("TrapId()")",                                                 00155211
"WTO('IAT5200 *')",                                                     00155311
  "SUP ENA NORETAIN NOLOG"                                              00155411
                                                                        00155511
/* IAT5210 JOB  jobname (jobid)  MOUNT T 0430 SL NORING */              00155611
"TRAP ADD("TrapId()")",                                                 00156309
"WTO('IAT5210 *')",                                                     00156409
  "ENA NORETAIN NOLOG ADDROUT(5)"                                       00156509
                                                                        00156609
/* IAT5918 SY2      JES3V1R 096B, , , , ,PRIVAT */                      00156709
"TRAP ADD("TrapId()")",                                                 00156809
"WTO('IAT5918 *')",                                                     00156909
  "SUP ENA NORETAIN NOLOG"                                              00157009
                                                                        00157109
/* IAT6100 (JOB08776) JOB jobname  (JOB08908), PRTY=08, ID=CA7 */       00157209
"TRAP ADD("TrapId()")",                                                 00157309
"WTO('IAT6100 *')",                                                     00157409
  "SUP ENA NORETAIN NOLOG"                                              00157509
                                                                        00157609
/* IAT6118 nn  CARDS FLUSHED */                                         00157709
"TRAP ADD("TrapId()")",                                                 00157809
"WTO('IAT6118 *')",                                                     00157909
  "SUP ENA NORETAIN NOLOG"                                              00158009
                                                                        00158109
/* IAT6135 JOB jobname (JOB04823) EXPRESS CANCELED BY INPUT SERVICE */  00158209
"TRAP ADD("TrapId()")",                                                 00158309
"WTO('IAT6135 *')",                                                     00158409
  "SUP ENA NORETAIN NOLOG"                                              00158509
                                                                        00158609
/* IAT6306 JOB (JOB00250) IS INTRDR, CALLED BY MAIN */                  00158709
"TRAP ADD("TrapId()")",                                                 00158809
"WTO('IAT6306 *')",                                                     00158909
  "SUP ENA NORETAIN NOLOG"                                              00159009
                                                                        00159109
/* IAT6395 00001 REQUEST(S) - WAITING FOR A MAIN, CLASS, OR GROUP */    00159210
"TRAP ADD("TrapId()")",                                                 00159510
"WTO('IAT6395 *')",                                                     00159610
  "SUP ENA NORETAIN NOLOG"                                              00159710
                                                                        00159810
/* IAT7001 JOB jobname  (JOB00320) IS ON WRITER 83C(083C),RECORDS=421 */00159910
"TRAP ADD("TrapId()")",                                                 00160010
"WTO('IAT7001 *')",                                                     00160110
  "SUP ENA NORETAIN NOLOG"                                              00160210
                                                                        00160310
/* IAT7005 WTR (JOB02234), ON IPPRT2 (    ), WAITING FOR WORK.          00160410
   IAT7005 WTR (JOB02234), ON IPPRT2 (    ), WS=(CL,F), WC=89. */       00160510
"TRAP ADD("TrapId()")",                                                 00160610
"WTO('IAT7005 *')",                                                     00160710
  "SUP ENA NORETAIN NOLOG"                                              00160810
                                                                        00160910
/* IAT7007 JOB PCICS5 (JOB08874) ON WRITER IPPRT2 (    ),               00161010
   DSN=PCICS5.PCICS5.JOB08874.D00000B2.?, PURGED.*/                     00161110
"TRAP ADD("TrapId()")",                                                 00161210
"WTO('IAT7007 *')",                                                     00161310
  "SUP ENA NORETAIN NOLOG"                                              00161410
                                                                        00161510
/* IAT7100 (DR      ) *S 83B,A,WC=(7),H=Y,B=Y  */                       00161610
"TRAP ADD("TrapId()")",                                                 00161710
"WTO('IAT7100 *')",                                                     00161810
  "SUP ENA NORETAIN NOLOG"                                              00161910
                                                                        00162010
/* IAT7450 JOB jobname  (JOB08907) PURGED */                            00162110
"TRAP ADD("TrapId()")",                                                 00162210
"WTO('IAT7450 *')",                                                     00162310
  "SUP ENA NORETAIN NOLOG"                                              00162410
                                                                        00163010
/*%INCLUDE AO$MCFE */                                                   00170008
