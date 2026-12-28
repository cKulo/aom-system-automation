//SASMF%SSID.2  JOB (S0,ZDS),TIME=1440,%TYPRUN%NOTIFY                   00010015
//             CLASS=W,SCHENV=BATCHPROD,                                00020024
//             REGION=8M,                                               00021015
//             MSGCLASS=X                                               00022019
//*                                                                     00023015
//*    SID = %SID         SYSTEM IDENTIFIER                             00024015
//*   SSID = %SSID        SHORT SYSTEM IDENTIFIER                       00025015
//*  DATE  = %DATE        DATE                                          00026015
//*  SDATE = %SDATE       START DATE                                    00027015
//*  EDATE = %EDATE       END DATE                                      00028015
//*   YYYY = %YYYY        FIRST YEAR IN RANGE                           00029015
//*    DDD = %DDD         FIRST DAY IN RANGE                            00030015
//*    MMM = %MMM         FIRST MONTH IN RANGE                          00040015
//*     MM = %MM          FIRST MONTH IN RANGE                          00050015
//*     DD = %DD          FIRST DAY IN RANGE                            00060015
//*                                                                     00070015
//S1       EXEC PGM=IFASMFDP,COND=(1,LT)                                00089315
//DUMPOUT  DD DSN=SMF.%SID..SMFDUMP.%DAILY.,                            00089421
//            DCB=(BLKSIZE=32760,RECFM=VBS,BUFNO=20),                   00089521
//            LABEL=(1,SL,,EXPDT=99365),                                00089621
//            VOLUME=(,,,59),                                           00089721
//            UNIT=(3490,,DEFER),DISP=(,CATLG,DELETE)                   00089821
//*ACCUM    DD DSN=SMF.%SID..SMFDUMP.M%YYYY%MM,                         00090025
//*            DCB=(BLKSIZE=32760,RECFM=VBS,BUFNO=20),                  00090125
//*            LABEL=(1,SL,,EXPDT=99365),                               00090225
//*            VOLUME=(,,,59),                                          00090325
//*            UNIT=(3490,,DEFER),DISP=(MOD,CATLG)                      00090425
//SYSPRINT DD SYSOUT=*                                                  00091020
//SYSIN    DD *                                                         00100015
  USER1(SMFU1)                                                          00110015
  USER2(SMFU2)                                                          00120015
  USER3(SMFU3)                                                          00130015
  INDD(DUMPIN,OPTIONS(DUMP))                                            00140015
  OUTDD(DUMPOUT,TYPE(0:255))                                            00150015
  SID(%SID)                                                             00170015
  DATE(%SDATE,%EDATE)                                                   00180015
/*                                                                      00190015
//*DUMPIN                                                               00200015
//*                                                                     00210015
