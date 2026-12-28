//B48835AD JOB ,'KULOVITS',NOTIFY=&SYSUID,      USER=Z99999B,           00001036
//             CLASS=S,                                                 00002093
//             MSGCLASS=T                                               00003000
//*                                                                     00004000
//AOM      EXEC AOMBTCH ,OPTION='DEBUG' ,EXEC=AOM$AOBT                  00009585
//*YSIN   DD DSN=AOM.LIB.DATA(T4$S),DISP=SHR                            00009684
//*                                                                     00009784
//SYSIN    DD *                                                         00020420
WTOR 'TEST, please ignore' +                                            00020599
      TIMEOUT(5 U)                                                      00020699
SET APPLID=*                                                            00020798
/*                                                                      00020998
//                                                                      00021098
 EXCI 'APPL'                                                            00021199
 CMD  'F TCICS2,OMEG INIT'                                              00021299
 CMD 'F TCICS3,OMEG INIT'                                               00021397
 CMD 'F TCICS5,OMEG INIT'                                               00021497
 CMD 'F TCICS10,OMEG INIT'                                              00021597
 CMD 'F PCICS2,OMEG INIT'                                               00021697
 CMD 'F PCICS3,OMEG INIT'                                               00021797
 CMD 'F PCICS4,OMEG INIT'                                               00021897
 CMD 'F PCICS5,OMEG INIT'                                               00021997
 CMD 'F PCICS10,OMEG INIT'                                              00022097
 CMD 'F ECICS5,OMEG INIT'                                               00022197
/*                                                                      00022297
//                                                                      00022397
DOM delay(60)                                                           00022496
/*                                                                      00022596
//                                                                      00022696
RSM 'RCF CHECK TCICS2'                                                  00022795
 CMD '-DSNB DIS UTIL(*)'                                                00022893
/*                                                                      00022993
//                                                                      00023093
RSM 'RCF STop  TCICS2'                                                  00023192
RSM 'RCF STop  TCICS3'                                                  00023292
RSM 'RCF STop  TCICS5'                                                  00023392
/*                                                                      00023491
//                                                                      00023591
Mail                                                                    00023691
From: AOMB@aua.com                                                      00023791
To: sm7.incidents@austrian.com                                          00023891
Subject: ALPS availability checking failed                              00023991
Urgency: 1                                                              00024091
Affected CI: ONCALL-AV                                                  00024191
Trapped by ALPS§§§§P5TESTAPPLAGAIN Match number 3711 at 08/03/2008      00024291
06:05:08 n/a                                                            00024391
ALPS:  (CICSP5)  ALPS availability checking failed !!                   00024490
.                                                                       00024590
/*                                                                      00024690
   mail                                                                 00024790
   from: AOMB@aua.com                                                   00024890
   to: kulovits@aua.com                                                 00024990
   cc: christian.kulovits@aua.com                                       00025090
   subject: Test, please read carefully!!                               00025190
   MatchNumber:&AOMATNUM  JobName &JOBNAME                              00025290
   This mail was send via the AO/Batch interface to AF/Operator         00025390
   running on &AOSYSID at Austrian Airlines.                            00025490
   .                                                                    00025590
/*                                                                      00025690
WTOR 'TEST, please ignore' +                                            00025790
      TIMEOUT(5 U)                                                      00025890
DOM delay(60)                                                           00025990
 CMD '-DSNB DIS UTIL(*)'                                                00026090
/*                                                                      00026190
//                                                                      00026290
 CMD 'F TCICS2,XPOF'                                                    00026390
 CMD 'F TCICS3,XPOF'                                                    00026490
 CMD 'F TCICS5,XPOF'                                                    00026590
 CMD 'F TCICS10,XPOF'                                                   00026690
 CMD 'F PCICS2,XPOF'                                                    00026790
 CMD 'F PCICS3,XPOF'                                                    00026890
 CMD 'F PCICS4,XPOF'                                                    00026990
 CMD 'F PCICS5,XPOF'                                                    00027090
 CMD 'F PCICS10,XPOF'                                                   00027190
 CMD 'F ECICS5,XPOF'                                                    00027290
/*                                                                      00027390
//                                                                      00027490
//                                                                      00027590
RSM 'RCF STop TCICS4'                                                   00027690
/*                                                                      00027790
//                                                                      00027890
applid T1                                                               00027990
EXCI 'CEMT I TAS'                                                       00028090
EXCI 'U7SVC /LOGON C7PROD;DEMAND,JOB=lklklk,SCHID=3;/LOGOFF'            00028190
 EXCI 'CEDA I GROUP(CICSp2) PROG(U7SVC)' APPLID(p2)                     00028290
 EXCI 'CEMT SET PROG(U7SVC) NEWCOPY'     APPLID(p2)                     00028390
 EXCI 'CEDA I GROUP(CICSp3) PROG(U7SVC)' APPLID(p3)                     00028490
 EXCI 'CEMT SET PROG(U7SVC) NEWCOPY'     APPLID(p3)                     00028590
 EXCI 'CEDA I GROUP(CICSp4) PROG(U7SVC)' APPLID(p4)                     00028690
 EXCI 'CEMT SET PROG(U7SVC) NEWCOPY'     APPLID(p4)                     00028790
 EXCI 'CEDA I GROUP(CICSp5) PROG(U7SVC)' APPLID(p5)                     00028890
 EXCI 'CEMT SET PROG(U7SVC) NEWCOPY'     APPLID(p5)                     00028990
 EXCI 'CEDA I GROUP(CICSp10) PROG(U7SVC)' APPLID(p10)                   00029090
 EXCI 'CEMT SET PROG(U7SVC) NEWCOPY'     APPLID(p10)                    00029190
/*                                                                      00029290
//                                                                      00029390
applid t2                                                               00029490
EXCI 'U7SVC /LOGON C7PROD;DEMAND,JOB=lklklk,SCHID=3;/LOGOFF'            00029590
/*                                                                      00029690
//                                                                      00029790
 CMD 'VARY WLM,APPLENV=DSNBSPA1,RESUME'                                 00029890
 CMD 'VARY WLM,APPLENV=DSNBSPA1,QUIESCE'                                00029990
 EXCI 'CEMT S FILE(E0F04) clo dis' APPLID(p2 p3 p4 p10)                 00030090
/*                                                                      00030190
//                                                                      00030290
 EXCI 'CEMT S FILE(E0F04) OPE ENA' APPLID(t2 t3 t10)                    00030390
applid P5                                                               00030490
  exci 'ceda i group(cicse5) prog(D20U51)'                              00030590
  exci 'ceda i group(cicse5) tran(DU51)'                                00030690
T1  cemt s file(LPDCNTL) ope ena                                        00030790
T2  cemt s file(LPDCNTL) ope ena                                        00030890
T3  cemt s file(LPDCNTL) ope ena                                        00030990
T5  cemt s file(LPDCNTL) ope ena                                        00031090
T9  cemt s file(LPDCNTL) ope ena                                        00031190
T10 cemt s file(LPDCNTL) ope ena                                        00031290
E5  cemt s file(LPDCNTL) ope ena                                        00031390
/*                                                                      00031490
//                                                                      00031590
applid e5                                                               00031690
  exci 'ceda i group(cicse5) prog(D20U00)'                              00031790
  exci 'ceda i group(cicse5) prog(D20U01)'                              00031890
  exci 'ceda i group(cicse5) prog(D20U02)'                              00031990
  exci 'ceda i group(cicse5) prog(D20U03)'                              00032090
  exci 'ceda i group(cicse5) prog(D20U04)'                              00032190
  exci 'ceda i group(cicse5) prog(D20U05)'                              00032290
  exci 'ceda i group(cicse5) prog(D20U06)'                              00032390
  exci 'ceda i group(cicse5) prog(D20U07)'                              00032490
  exci 'ceda i group(cicse5) prog(D20U08)'                              00032590
  exci 'ceda i group(cicse5) prog(D20U09)'                              00032690
  exci 'ceda i group(cicse5) prog(D20U10)'                              00032790
  exci 'ceda i group(cicse5) prog(D20U11)'                              00032890
  exci 'ceda i group(cicse5) prog(D20U12)'                              00032990
  exci 'ceda i group(cicse5) prog(D20U13)'                              00033090
  exci 'ceda i group(cicse5) prog(D20U14)'                              00033190
  exci 'ceda i group(cicse5) prog(D20U15)'                              00033290
  exci 'ceda i group(cicse5) transaction(DU00)'                         00033390
  exci 'ceda i group(cicse5) transaction(DU01)'                         00033490
  exci 'ceda i group(cicse5) transaction(DU02)'                         00033590
  exci 'ceda i group(cicse5) transaction(DU03)'                         00033690
  exci 'ceda i group(cicse5) transaction(DU04)'                         00033790
  exci 'ceda i group(cicse5) transaction(DU05)'                         00033890
  exci 'ceda i group(cicse5) transaction(DU06)'                         00033990
  exci 'ceda i group(cicse5) transaction(DU07)'                         00034090
  exci 'ceda i group(cicse5) transaction(DU08)'                         00034190
  exci 'ceda i group(cicse5) transaction(DU09)'                         00034290
  exci 'ceda i group(cicse5) transaction(DU10)'                         00034390
  exci 'ceda i group(cicse5) transaction(DU11)'                         00034490
  exci 'ceda i group(cicse5) transaction(DU12)'                         00034590
  exci 'ceda i group(cicse5) transaction(DU13)'                         00034690
  exci 'ceda i group(cicse5) transaction(DU14)'                         00034790
  exci 'ceda i group(cicse5) transaction(DU15)'                         00034890
/*                                                                      00034990
//                                                                      00035090
CMD 'AOM EXECDROP LSOFT'                                                00035190
EXEC LSOFT 'STATUS SPOOL T1'                                            00035290
EXEC LSOFT 'TEST lpr P2 NP24'                                           00035390
/*                                                                      00035490
//                                                                      00035590
SMS ONCALL-MVS "This is a test"                                         00035690
set applid=t1 t2 t3 t5 t8                                               00035790
exci 'cemt i file(LPDCNTL)'                                             00035890
/*                                                                      00035990
//                                                                      00036090
exci 'ceda i group(cicsp5) file (d2f020 d2f021 d2f022 d2f023 d2f024)'   00036190
exci 'cemt s file(d2f020, d2f021, d2f022, d2f023, d2f024) ope ena'      00036290
/*                                                                      00036390
//                                                                      00036490
set applid=*                                                            00036590
exci 'cemt s term(B01*) out'                                            00036690
exci 'cemt s term(B02*) out'                                            00036790
exci 'cemt s term(B03*) out'                                            00036890
exci 'CEDA i group(console)'                                            00036990
/*                                                                      00037090
//                                                                      00037190
Set hostname =sy3                                                       00037290
   mail                                                                 00037390
   to: kulovits@aua.com                                                 00037490
   cc: christian.kulovits@aua.com                                       00037590
   subject: TCICS2 IS AVAILABLE                                         00037690
   MatchNumber:&AOMATNUM  JobName &JOBNAME                              00037790
   This mail was send via the AO/Batch interface to AF/Operator         00037890
   running on &AOSYSID at Austrian Airlines.                            00037990
   .                                                                    00038090
/*                                                                      00038190
//                                                                      00038290
EXEC RXASCB '*', '*', 'FIFO'                                            00038390
EXEC SAPR2 'START SHORT P9 MODE(POVI)'                                  00038490
rsm 'RCF START tcics4' timeout(1) prompt(0,n)                           00038590
EXEC SAPR2 'stop .  T4 mode(cons)'                                      00038690
EXEC SAPR2 'start .  T4 mode(cons)'                                     00038790
rsm 'RCF STOP GROup=TCICS'                                              00038890
/*                                                                      00038990
//                                                                      00039090
EXEC SAPR2 'Start . T1 MODE(POVI)'                                      00039190
EXEC SAPR2 'Start . T1 MODE(Console)'                                   00039290
/*                                                                      00039390
//                                                                      00039490
EXEC SAPR2 'RUN  .  T1 CONS D1SI SBDC C=01,N=AUTO,D=BTCI MODE(POVI)'    00039590
EXEC SAPR2 'STOP  . T1 MODE(CONSOLE)'                                   00039690
EXEC SAPR2 'STOP  VSTP T1'                                              00039790
EXEC SAPR2 'START CONS T1'                                              00039890
EXEC SAPR2 'START POVI T1'                                              00039990
EXEC SAPR2 'T1 CONS D1SI SBDC C=01,N=AUTO,D=BTCI'                       00040090
EXEC SAPR2 'T1 POVI D1SI SBDC C=01,N=AUTO,D=BTCI'                       00040190
EXEC SAPR2 'T1 POVI D1SI START'                                         00040290
EXEC SAPR2 'T1 POVI D1SI VSTP STOP'                                     00040390
EXEC SAPR2 'T1 POVI D1SI STOP'                                          00040490
EXEC SAPR2 'T1 .    D1SI STOP'                                          00040590
/*                                                                      00040690
EXEC SAPR2 'RUN CONS CICST1   D1SI SBDC C=01,N=AUTO,D=BTCI'             00040790
EXEC SAPR2 'RUN POVI CICST1   D1SI SBDC C=01,N=AUTO,D=BTCI'             00040890
EXEC SAPR2 'START POVI T1'                                              00040990
EXEC SAPR2 'RUN . CICST4   D1SI SBDC C=01,N=AUTO,D=BTCI'                00041090
EXEC SAPR2 'START . CICST2'                                             00041190
EXEC SAPR2 'CICST1 STOP'                                                00041290
EXEC SAPR2 'CICST1 BIM  D1SI SBDC'                                      00041390
EXEC SAPR2 'CICST1 BIM  D1SI SBDC C=01,N=AUTO,D=BTCI'                   00041490
cmd 'f tcics1,d1si'                                                     00041590
cmd 'f tcics1,d1si vstp'                                                00041690
cmd 'f tcics1,d1si stop'                                                00041790
EXEC LSOFT                                                              00041890
EXEC LSOFT 'START SPOOL CICST4'                                         00041990
EXEC RXASCB '*', '*', 'FIFO'                                            00042090
AOM 'OPER ''d a,l'' RESP'                                               00042190
   mail                                                                 00042290
   to: kulovits@aua.com                                                 00042390
   cc: christian.kulovits@aua.com                                       00042490
   subject: TCICS2 IS AVAILABLE                                         00042590
   This mail was send via the AO/Batch interface to AF/Operator         00042690
   running on SY2 at Austrian Airlines.                                 00042790
   .                                                                    00042890
/*                                                                      00042990
//                                                                      00043090
CMD 'VARY WLM,APPLENV=DSNBSPA1,RESUME'                                  00043190
CMD 'F DFHSM,Query setsys'                                              00043290
CMD 'F DFHSM,Query active'                                              00043390
!AOM000A CMD('F DFHSM,SETSYS NOINTERVALMIGRATION') TIMEOUT(10)          00043490
!AOM000A CMD('F DFHSM,HOLD BACKUP (AUTO)') TIMEOUT(10)                  00043590
!AOM000A CMD('F DFHSM,HOLD MIGRATION(AUTO)') TIMEOUT(10)                00043690
!AOM000A CMD('F DFHSM,HOLD DUMP(AUTO)') TIMEOUT(10)                     00043790
!AOM000A CMD('F DFHSM,BACKVOL CDS') TIMEOUT(240)                        00043890
!AOM000A CMD('F DFHSM,RELEASE ALL') TIMEOUT(10)                         00043990
!AOM000A CMD('F DFHSM,SETSYS NOINTERVALMIGRATION') TIMEOUT(10)          00044090
TSO  'gqscan enq(maj(sysdsn) min(detec.lpdcntl.p2))'                    00044190
TSO 'LU'                                                                00044290
TSO 'LISTB'                                                             00044390
TSO 'koal'                                                              00044490
CMD 'd grs,enq,cont'                                                    00044590
/*                                                                      00044690
/*                                                                      00044790
//                                                                      00044890
set hostname =sy2                                                       00044990
set applid=*                                                            00045090
exci 'cemt i file(LPDCNTL)'                                             00045190
/*                                                                      00045290
//                                                                      00045390
exci 'cemt i tas' applid(t4)                                            00045490
SET HOSTNAME=SY2                                                        00045590
RSM 'RCF SHOW TCICS*' TIMEOUT(60) PROMPT(15 W)                          00045690
SET HOSTNAME=SY3                                                        00045790
RSM 'RCF SHOW TCICS*' TIMEOUT(60) PROMPT(15 W)                          00045890
/*                                                                      00045990
RSM 'RCF STOP TEST'                                                     00046090
SET MAXCC = 4                                                           00046190
IF MAXCC = 4 THEN DO                                                    00046290
   SET MAXCC = 1                                                        00046390
   IF MAXCC = 1 THEN DO                                                 00046490
      SET MAXCC = 2                                                     00046590
      END                                                               00046690
   ELSE DO                                                              00046790
      SET MAXCC = 80                                                    00046890
      DOm DELAY(60)                                                     00046990
      END                                                               00047090
   END                                                                  00047190
ELSE DO                                                                 00047290
   SET MAXCC = 4                                                        00047390
   END                                                                  00047490
SET MAXCC = 5                                                           00047590
*ghj                                                                    00047690
//                                                                      00047790
//AOM      EXEC AOMBTCH,DEBUG=NODEBUG,TRACE=NOTRACE                     00047890
//SYSIN    DD DSN=AOM.LIB.DATA(TEST),DISP=SHR                           00047990
//AOM      EXEC AOMBTCH,DEBUG=DEBUG,TRACE=NOTRACE                       00048090
//SYSIN    DD DSN=AOM.LIB.DATA(TEST),DISP=SHR                           00048190
//                                                                      00048290
APPLID T4                                                               00048390
IF LASTCC = 4 THEN DO                                                   00048490
   SET MAXCC = 2                                                        00048590
   RESETRC                                                              00048690
   END                                                                  00048790
ELSE DOM 1                                                              00048890
DOM 2                                                                   00048990
/*                                                                      00049090
//                                                                      00049190
   IF LASTCC = 4 THEN DO                                                00049290
      DOM                                                               00049390
      END                                                               00049490
   ELSE SET MAXCC = 8                                                   00049590
   END                                                                  00049690
ELSE WTO 'TCICS4 is already started, isn''t it?'                        00049790
DOM 60                                                                  00049890
EXCI 'CEMT SET FILE ALL OPE ENA'                                        00049990
/*                                                                      00050090
//                                                                      00050190
rsm 'rcf start tcics4' timeout(20) prompt(y,5)                          00050290
EXCI 'CEMT I FILE(LPD*)' APPLID(P5)                                     00050390
 SMS 069917662816 'THIS IS A TEST +                                     00050490
                  FROM THE WILD WEST'                                   00050590
   mail                                                                 00050690
   to: kulovits@aua.com                                                 00050790
   cc: christian.kulovits@aua.com                                       00050890
   subject: TCICS2 IS AVAILABLE                                         00050990
   This mail was send via the AO/Batch interface to AF/Operator         00051090
   running on SY2 at Austrian Airlines.                                 00051190
.                                                                       00051290
/*                                                                      00051390
//                                                                      00051490
CMD 'F TCICS4,CEMT I FILE(*)'                                           00051590
EXCI 'CEMT I FILE(*)' APPLID(t5)                                        00051690
RSM 'RCF STATUS *'                                                      00051790
WTOR 'TEST, please ignore' +                                            00051890
      TIMEOUT(5 U)                                                      00051990
   WTOR 'TEST, please ignore' +                                         00052090
         TIMEOUT(5 U)                                                   00052190
APPLID T2                                                               00052290
IF LASTCC = 0 THEN DO                                                   00052390
   mail                                                                 00052490
   to: kulovits@aua.com                                                 00052590
   cc: christian.kulovits@aua.com                                       00052690
   subject: TCICS2 IS AVAILABLE                                         00052790
   This mail was send via the AO/Batch interface to AF/Operator         00052890
   running on SY2 at Austrian Airlines.                                 00052990
   .                                                                    00053090
   End                                                                  00053190
                                                                        00053290
 APPLID T4                                                              00053390
 IF LASTCC = 4 THEN DO                                                  00053490
    WTO 'STARTING NOW TCICS4'                                           00053590
    RCF START TCICS4 +                                                  00053690
        TIMEOUT(300) PROMPT(120 W)                                      00053790
    APPLID T4                                                           00053890
    IF LASTCC = 0 THEN DO                                               00053990
       DOM                                                              00054090
       WTO 'TCICS4 is available now !!!'                                00054190
       END                                                              00054290
    END                                                                 00054390
/*                                                                      00054490
//                                                                      00054590
/*                                                                      00054690
//                                                                      00054790
 APPLID T4                                                              00054890
 IF LASTCC = 4 THEN DO                                                  00054990
    WTO STARTING NOW TCICS4                                             00055090
    RCF START TCICS4 +                                                  00055190
        TIMEOUT(300) PROMPT(120 W)                                      00055290
    APPLID T4                                                           00055390
    IF LASTCC = 0 THEN DO                                               00055490
       WTO TCICS4 is available now !!!                                  00055590
       END                                                              00055690
    END                                                                 00055790
 ELSE DO                                                                00055890
    WTO TCICS4 already started !!!                                      00055990
    END                                                                 00056090
/*                                                                      00056190
//                                                                      00056290
    WTO  This is the 1st line of a multi-line WTO                       00056390
    WTO  This is the 2nd line of a multi-line WTO                       00056490
    WTO  This is the 3rd line of a multi-line WTO +                     00056590
         continued on the next line                                     00057090
    WTO  'THIS IS A WTO'                                                00060001
 SMS PEPI         THIS IS A TEST +                                      00072001
                  FROM THE WILD WEST                                    00073001
/*                                                                      00074001
//                                                                      00075001
 SET APPLID=T4                                                          00076009
 IF LASTCC = 0 +                                                        00077001
 THEN DO                                                                00078001
    CEMT I FILE (LPD*)                                                  00079001
    RCF STOP TCICS4 +                                                   00079101
        TIMEOUT(300) PROMPT(120 W)                                      00079201
    END                                                                 00079301
 ELSE DO                                                                00079401
    RCF START TCICS4 -                                                  00079501
        TIMEOUT(30) PROMPT(120 W)                                       00079601
    END                                                                 00079701
 RESETRC                                                                00079801
 IF LASTCC = 0 THEN DO                                                  00080001
    WTO  'HELLO WORLD'                                                  00090001
    WTO  'THIS IS A REAL CHALLENGE'                                     00100001
    WTOR 'SAY YES OR NO' REPLY(120 NO)                                  00110001
    IF REPLY = 'NO' THEN DO                                             00111001
       WTO 'IGNORANT'                                                   00112001
       SMS 069917662816 THIS IS A TEST +                                00112101
                        FROM THE WILD WEST                              00112201
       END                                                              00113001
    ELSE WTO 'GOOD FELLOW'                                              00114001
    END                                                                 00120001
