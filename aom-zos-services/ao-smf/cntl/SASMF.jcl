//SASMFA1  JOB (S0,ZDS),TIME=1440,                                      00010000
//             MSGLEVEL=(1,1),                                          00020000
//             COND=(1,LT),                                             00030000
//             MSGCLASS=T,                                              00040001
//             CLASS=1,                                                 00050001
//             REGION=4M                                                00060000
//S1       EXEC PGM=IKJEFT01,DYNAMNBR=50                                00070000
//SYSPROC  DD DSN=SMF.LIB.CNTL,DISP=SHR                                 00080000
//SYSTSIN  DD *                                                         00090000
 %EDSS DATE(2000176) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00120003
 %EDSS DATE(2000177) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00130003
 %EDSS DATE(2000178) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00140003
 %EDSS DATE(2000179) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00141003
 %EDSS DATE(2000180) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00142003
 %EDSS DATE(2000181) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00143003
 %EDSS DATE(2000182) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00144003
 %EDSS DATE(2000183) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00145003
 %EDSS DATE(2000184) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00146003
 %EDSS DATE(2000185) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00147003
 %EDSS DATE(2000186) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00148003
 %EDSS DATE(2000187) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00149003
 %EDSS DATE(2000188) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00149103
 %EDSS DATE(2000189) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00149203
 %EDSS DATE(2000190) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00149303
 %EDSS DATE(2000191) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00149403
 %EDSS DATE(2000192) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00149503
 %EDSS DATE(2000193) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00149603
 %EDSS DATE(2000194) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00149703
 %EDSS DATE(2000195) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00149803
 %EDSS DATE(2000196) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00149903
 %EDSS DATE(2000197) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00150003
 %EDSS DATE(2000198) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00151003
 %EDSS DATE(2000199) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00152003
 %EDSS DATE(2000201) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00153003
 %EDSS DATE(2000202) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00154003
 %EDSS DATE(2000203) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00155003
 %EDSS DATE(2000204) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00156003
 %EDSS DATE(2000205) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00157003
 %EDSS DATE(2000206) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00158003
 %EDSS DATE(2000207) TRACE(O) GENJCL(DAILY(D%YYYY%DDD))                 00159003
/*                                                                      00160003
//INTRDR   DD SYSOUT=(A,INTRDR)                                         00170000
//CONTROL  DD DSN=SMF.IPO1.CONTROL,DISP=OLD                             00180000
//SYSTSPRT DD SYSOUT=*                                                  00190000
//JCLIN    DD DATA,DLM=§§                                               00191001
//SASMF%SSID.2  JOB (S0,ZDS),TIME=1440,                                 00192003
//             CLASS=1,                                                 00193001
//             REGION=8M,                                               00194001
//             MSGCLASS=T                                               00195002
//*                                                                     00196001
//S1       EXEC PGM=IFASMFDP,COND=(1,LT)                                00209201
//DUMPOUT  DD DSN=SMF.%SID..SMFDUMP.%DAILY.,                            00209301
//            DCB=(BLKSIZE=32760,RECFM=VBS,BUFNO=20),                   00209401
//            LABEL=(1,SL,,EXPDT=99365),                                00209501
//            VOLUME=(,,,59),                                           00209601
//            UNIT=(3490,,DEFER),DISP=(,CATLG,DELETE)                   00209701
//SYSPRINT DD SYSOUT=*                                                  00213001
//SYSIN    DD *                                                         00214001
  USER1(SMFU1)                                                          00215001
  USER2(SMFU2)                                                          00216001
  USER3(SMFU3)                                                          00217001
  INDD(DUMPIN,OPTIONS(DUMP))                                            00218001
  OUTDD(DUMPOUT,TYPE(0:255))                                            00219001
  SID(%SID)                                                             00219201
  DATE(%SDATE,%EDATE)                                                   00219301
/*                                                                      00219401
//*DUMPIN                                                               00219501
§§                                                                      00219601
/*                                                                      00219701
//                                                                      00219801
