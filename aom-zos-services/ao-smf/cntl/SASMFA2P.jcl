//SASMF%SSID.2  JOB (S0,ZDS),TIME=1440,%TYPRUN%NOTIFY                   00010000
//             CLASS=W,SCHENV=DSNA,                                     00020000
//             REGION=8M,                                               00021000
//             MSGCLASS=X                                               00022000
//*                                                                     00023000
//*    SID = %SID         SYSTEM IDENTIFIER                             00024000
//*   SSID = %SSID        SHORT SYSTEM IDENTIFIER                       00025000
//*  DATE  = %DATE        DATE                                          00026000
//*  SDATE = %SDATE       START DATE                                    00027000
//*  EDATE = %EDATE       END DATE                                      00028000
//*   YYYY = %YYYY        FIRST YEAR IN RANGE                           00029000
//*    DDD = %DDD         FIRST DAY IN RANGE                            00030000
//*    MMM = %MMM         FIRST MONTH IN RANGE                          00040000
//*     MM = %MM          FIRST MONTH IN RANGE                          00050000
//*     DD = %DD          FIRST DAY IN RANGE                            00060000
//*                                                                     00070000
//LDMLOG   PROC DRLLOG=                                                 00080000
//LDMLOG   EXEC PGM=IKJEFT01                                            00081000
//SYSPROC  DD DISP=SHR,DSN=DRL140.SDRLEXEC                              00082000
//STEPLIB  DD DISP=SHR,DSN=DRL140.SDRLLOAD                              00083000
//         DD DISP=SHR,DSN=DSNA.SDSNLOAD                                00084000
//DRLOUT   DD SYSOUT=*,DCB=(RECFM=F,LRECL=80)                           00085000
//SYSPRINT DD SYSOUT=*                                                  00086000
//SYSTSPRT DD SYSOUT=*                                                  00087000
//DRLLOG   DD DISP=SHR,DSN=&DRLLOG                                      00089000
// PEND                                                                 00089100
//*                                                                     00089200
//S1       EXEC PGM=IFASMFDP,COND=(1,LT)                                00089300
//DUMPOUT  DD DSN=SMF.%SID..SMFDUMP.%DAILY.,                            00089400
//            DCB=(BLKSIZE=32760,RECFM=VBS,BUFNO=20),                   00089500
//            LABEL=(1,SL,,EXPDT=99365),                                00089600
//            VOLUME=(,,,59),                                           00089700
//            UNIT=(3490,,DEFER),DISP=(,CATLG,DELETE)                   00089800
//ACCUM    DD DSN=SMF.%SID..SMFDUMP.M%YYYY%MM,                          00090000
//            DCB=(BLKSIZE=32760,RECFM=VBS,BUFNO=20),                   00090100
//            LABEL=(1,SL,,EXPDT=99365),                                00090200
//            VOLUME=(,,,59),                                           00090300
//            UNIT=(3490,,DEFER),DISP=(MOD,CATLG)                       00090400
//SYSPRINT DD SYSOUT=*                                                  00091000
//SYSIN    DD *                                                         00100000
  USER1(SMFU1)                                                          00110000
  USER2(SMFU2)                                                          00120000
  USER3(SMFU3)                                                          00130000
  INDD(DUMPIN,OPTIONS(DUMP))                                            00140000
  OUTDD(DUMPOUT,TYPE(0:255))                                            00150000
  OUTDD(ACCUM,TYPE(0:255))                                              00160000
  SID(%SID)                                                             00170000
  DATE(%SDATE,%EDATE)                                                   00180000
/*                                                                      00190000
//*DUMPIN                                                               00200000
//*                                                                     00210000
//*  LOGSMF                                                             00220000
//LOGSMF   EXEC LDMLOG,DRLLOG=*.S1.DUMPOUT                              00221000
//SYSTSIN  DD *                                                         00222000
%DRLELDML SYSTEM=DSNA SYSPREFIX=DRLSYS               -                  00223000
  LOGTYPE=SMF                                        -                  00224000
  LOGID='' ONTAPE=Y                                                     00225000
/*                                                                      00230000
//                                                                      00240000
