//SASMFA1  JOB (S0,ZDS),TIME=1440,                                      00010000
//             MSGLEVEL=(1,1),                                          00020000
//             COND=(1,LT),                                             00030000
//             MSGCLASS=X,                                              00040000
//             CLASS=C,                                                 00050000
//             REGION=4M                                                00060000
//S1       EXEC PGM=IKJEFT01,DYNAMNBR=50                                00070000
//SYSPROC  DD DSN=SMF.LIB.CNTL,DISP=SHR                                 00080000
//SYSTSIN  DD *                                                         00090000
 %EDSS DATE(2001201) +                                                  00091001
       TRACE(O) +                                                       00092000
       GENJCL(DAILY(D%YYYY%DDD) +                                       00093000
              TYPRUN() +                                                00094000
              NOTIFY())                                                 00095000
/*                                                                      00096000
//JCLIN    DD DSN=SMF.LIB.CNTL(SASMFA2J),DISP=SHR                       00100000
//INTRDR   DD SYSOUT=(A,INTRDR)                                         00110000
//CONTROL  DD DSN=SMF.IPO1.CONTROL,DISP=OLD                             00120000
//SYSTSPRT DD SYSOUT=*                                                  00130000
//*                                                                     00140000
