//B48835B9 JOB ,'KULOVITS',NOTIFY=&SYSUID,      USER=Z99999B,           00001006
//             CLASS=S,                                                 00002006
//             MSGCLASS=T                                               00003000
//*                                                                     00004000
//AOMBTCHT PROC DEBUG=NODEBUG,TRACE=NOTRACE                             00005007
//GO       EXEC PGM=IKJEFT1A,PARM='AOM$AOB  &DEBUG &TRACE'              00006007
//STEPLIB  DD DSN=CICSTS31.CICS.SDFHEXCI,DISP=SHR                       00007006
//SYSEXEC  DD DSN=AOM.LIB.IEXEC,DISP=SHR                                00008000
//SYSPARM  DD DSN=AOM.LIB.DATA(CICSIDS),DISP=SHR                        00009000
//SYSTSPRT DD SYSOUT=*                                                  00009100
//SYSTSIN  DD DUMMY                                                     00009200
// PEND                                                                 00009300
//AOM      EXEC AOMBTCHT,DEBUG=DEBUG                                    00009507
//SYSIN    DD *                                                         00020400
   Mail                                                                 00020607
   From: christian.kulovits@aua.com                                     00020707
   To: sm7.incidents@austrian.com                                       00020807
   cc: h.s@aua.com                                                      00021007
   cc: r.k@aua.com                                                      00021107
   cc: p.h@aua.com                                                      00021207
   bcc: christian.kulovits@aua.com                                      00021307
   bcc: p.f@aua.com                                                     00021407
   Subject: Stop of PCICS5 failed                                       00021507
   Urgency: 1                                                           00021607
   Affected CI: ONCALL-AV                                               00021707
   MatchNumber:&AOMATNUM  JobName &JOBNAME                              00021807
   The STOP for Resource PCICS5 has either timed out or ended           00021907
   unsuccessfully.                                                      00022007
   .                                                                    00022107
/*                                                                      00022207
//                                                                      00022307
WTOR 'Do not reply to this WTOR' TIMEOUT(600 YES) VALID(YES NO)         00022407
/*                                                                      00022507
//                                                                      00022607
APPLID T2                                                               00022707
EXCI 'XPOF'                                                             00022807
/*                                                                      00022907
//                                                                      00023007
APPLID T2                                                               00023107
EXCI 'CEMT i PROG(AOM*)'                                                00023207
EXCI 'CEDA EX LIST(T)'                                                  00023307
EXCI 'U7SVC /LOGON C7PROD;DEMAND,JOB=lklklk,SCHID=3;/LOGOFF'            00023407
/*                                                                      00023507
//                                                                      00023607
set port=2090                                                           00023707
         APPLID T4                                                      00023807
         IF LASTCC = 4 THEN DO                                          00023907
            WTOR 'TCICS4 will be started now, +                         00024007
                  Enter YES or NO  (YES after 60 secs)' +               00024107
                  TIMEOUT(60 YES) VALID(YES NO)                         00024207
            IF REPLY = YES THEN DO                                      00024307
               DOM                                                      00024407
               WTO 'Starting now TCICS4 .......'                        00024507
               RSM 'RCF START TCICS4' TIMEOUT(300) PROMPT(120 W)        00024607
               IF LASTCC = 0 THEN DO                                    00024707
                  APPLID T4                                             00024807
                  IF LASTCC = 0 THEN DO                                 00024907
                     DOM                                                00025007
                     WTO 'TCICS4 is now started ........'               00025107
                     EXCI 'CEMT SET FILE ALL OPE ENA'                   00025207
                     END                                                00025307
                  ELSE DO                                               00025407
                     WTO 'TCICS4 failed to start'                       00025507
                     SMS 069908150815 'TCICS4 failed to start'          00025607
                     SET MAXCC = 8                                      00025707
                     EXIT                                               00025807
                     END                                                00025907
                  END                                                   00026007
               END                                                      00026107
            ELSE SET MAXCC = 8                                          00026207
            END                                                         00026307
         ELSE WTO 'TCICS4 is already started, isn''t it?'               00026407
         DOM DELAY(60)                                                  00026507
/*                                                                      00026607
//                                                                      00026707
set applid=t1 t2 t3 t5 t8                                               00026807
exci 'cemt i file(LPDCNTL)'                                             00026907
exci 'ceda i group(cicsp5) file (d2f020 d2f021 d2f022 d2f023 d2f024)'   00027007
exci 'cemt s file(d2f020, d2f021, d2f022, d2f023, d2f024) ope ena'      00027107
/*                                                                      00027207
//                                                                      00027307
set applid=*                                                            00027407
exci 'cemt s term(B01*) out'                                            00027507
exci 'cemt s term(B02*) out'                                            00027607
exci 'cemt s term(B03*) out'                                            00027707
exci 'CEDA i group(console)'                                            00027807
/*                                                                      00027907
//                                                                      00028007
Set hostname =sy3                                                       00028107
   mail                                                                 00028207
   to: kulovits@aua.com                                                 00028307
   cc: christian.kulovits@aua.com                                       00028407
   subject: TCICS2 IS AVAILABLE                                         00028507
   MatchNumber:&AOMATNUM  JobName &JOBNAME                              00028607
   This mail was send via the AO/Batch interface to AF/Operator         00028707
   running on &AOSYSID at Austrian Airlines.                            00028807
   .                                                                    00028907
/*                                                                      00029007
//                                                                      00029107
EXEC RXASCB '*', '*', 'FIFO'                                            00029207
EXEC SAPR2 'START SHORT P9 MODE(POVI)'                                  00029307
rsm 'RCF START tcics4' timeout(1) prompt(0,n)                           00029407
EXEC SAPR2 'stop .  T4 mode(cons)'                                      00029507
EXEC SAPR2 'start .  T4 mode(cons)'                                     00029607
rsm 'RCF STOP GROup=TCICS'                                              00029707
/*                                                                      00029807
//                                                                      00029907
EXEC SAPR2 'Start . T1 MODE(POVI)'                                      00030007
EXEC SAPR2 'Start . T1 MODE(Console)'                                   00030107
/*                                                                      00030207
//                                                                      00030307
EXEC SAPR2 'RUN  .  T1 CONS D1SI SBDC C=01,N=AUTO,D=BTCI MODE(POVI)'    00030407
EXEC SAPR2 'STOP  . T1 MODE(CONSOLE)'                                   00030507
EXEC SAPR2 'STOP  VSTP T1'                                              00030607
EXEC SAPR2 'START CONS T1'                                              00030707
EXEC SAPR2 'START POVI T1'                                              00030807
EXEC SAPR2 'T1 CONS D1SI SBDC C=01,N=AUTO,D=BTCI'                       00030907
EXEC SAPR2 'T1 POVI D1SI SBDC C=01,N=AUTO,D=BTCI'                       00031007
EXEC SAPR2 'T1 POVI D1SI START'                                         00031107
EXEC SAPR2 'T1 POVI D1SI VSTP STOP'                                     00031207
EXEC SAPR2 'T1 POVI D1SI STOP'                                          00031307
EXEC SAPR2 'T1 .    D1SI STOP'                                          00031407
/*                                                                      00031507
EXEC SAPR2 'RUN CONS CICST1   D1SI SBDC C=01,N=AUTO,D=BTCI'             00031607
EXEC SAPR2 'RUN POVI CICST1   D1SI SBDC C=01,N=AUTO,D=BTCI'             00031707
EXEC SAPR2 'START POVI T1'                                              00031807
EXEC SAPR2 'RUN . CICST4   D1SI SBDC C=01,N=AUTO,D=BTCI'                00031907
EXEC SAPR2 'START . CICST2'                                             00032007
EXEC SAPR2 'CICST1 STOP'                                                00032107
EXEC SAPR2 'CICST1 BIM  D1SI SBDC'                                      00032207
EXEC SAPR2 'CICST1 BIM  D1SI SBDC C=01,N=AUTO,D=BTCI'                   00032307
cmd 'f tcics1,d1si'                                                     00032407
cmd 'f tcics1,d1si vstp'                                                00032507
cmd 'f tcics1,d1si stop'                                                00032607
EXEC LSOFT                                                              00032707
EXEC LSOFT 'START SPOOL CICST4'                                         00032807
EXEC RXASCB '*', '*', 'FIFO'                                            00032907
AOM 'OPER ''d a,l'' RESP'                                               00033007
   mail                                                                 00033107
   to: kulovits@aua.com                                                 00033207
   cc: christian.kulovits@aua.com                                       00033307
   subject: TCICS2 IS AVAILABLE                                         00033407
   This mail was send via the AO/Batch interface to AF/Operator         00033507
   running on SY2 at Austrian Airlines.                                 00033607
   .                                                                    00033707
/*                                                                      00033807
//                                                                      00033907
CMD 'VARY WLM,APPLENV=DSNBSPA1,RESUME'                                  00034007
CMD 'F DFHSM,Query setsys'                                              00034107
CMD 'F DFHSM,Query active'                                              00034207
!AOM000A CMD('F DFHSM,SETSYS NOINTERVALMIGRATION') TIMEOUT(10)          00034307
!AOM000A CMD('F DFHSM,HOLD BACKUP (AUTO)') TIMEOUT(10)                  00034407
!AOM000A CMD('F DFHSM,HOLD MIGRATION(AUTO)') TIMEOUT(10)                00034507
!AOM000A CMD('F DFHSM,HOLD DUMP(AUTO)') TIMEOUT(10)                     00034607
!AOM000A CMD('F DFHSM,BACKVOL CDS') TIMEOUT(240)                        00034707
!AOM000A CMD('F DFHSM,RELEASE ALL') TIMEOUT(10)                         00034807
!AOM000A CMD('F DFHSM,SETSYS NOINTERVALMIGRATION') TIMEOUT(10)          00034907
TSO  'gqscan enq(maj(sysdsn) min(detec.lpdcntl.p2))'                    00035007
TSO 'LU'                                                                00035107
TSO 'LISTB'                                                             00035207
TSO 'koal'                                                              00035307
CMD 'd grs,enq,cont'                                                    00035407
/*                                                                      00035507
/*                                                                      00035607
//                                                                      00035707
set hostname =sy2                                                       00035807
set applid=*                                                            00035907
exci 'cemt i file(LPDCNTL)'                                             00036007
/*                                                                      00036107
//                                                                      00036207
exci 'cemt i tas' applid(t4)                                            00036307
SET HOSTNAME=SY2                                                        00036407
RSM 'RCF SHOW TCICS*' TIMEOUT(60) PROMPT(15 W)                          00036507
SET HOSTNAME=SY3                                                        00036607
RSM 'RCF SHOW TCICS*' TIMEOUT(60) PROMPT(15 W)                          00036707
/*                                                                      00036807
RSM 'RCF STOP TEST'                                                     00036907
SET MAXCC = 4                                                           00037007
IF MAXCC = 4 THEN DO                                                    00037107
   SET MAXCC = 1                                                        00037207
   IF MAXCC = 1 THEN DO                                                 00037307
      SET MAXCC = 2                                                     00037407
      END                                                               00037507
   ELSE DO                                                              00037607
      SET MAXCC = 80                                                    00037707
      DOm DELAY(60)                                                     00037807
      END                                                               00037907
   END                                                                  00038007
ELSE DO                                                                 00038107
   SET MAXCC = 4                                                        00038207
   END                                                                  00038307
SET MAXCC = 5                                                           00038407
*ghj                                                                    00038507
//                                                                      00038607
//AOM      EXEC AOMBTCH,DEBUG=NODEBUG,TRACE=NOTRACE                     00038707
//SYSIN    DD DSN=AOM.LIB.DATA(TEST),DISP=SHR                           00038807
//AOM      EXEC AOMBTCH,DEBUG=DEBUG,TRACE=NOTRACE                       00038907
//SYSIN    DD DSN=AOM.LIB.DATA(TEST),DISP=SHR                           00039007
//                                                                      00039107
APPLID T4                                                               00039207
IF LASTCC = 4 THEN DO                                                   00039307
   SET MAXCC = 2                                                        00039407
   RESETRC                                                              00039507
   END                                                                  00039607
ELSE DOM 1                                                              00039707
DOM 2                                                                   00039807
/*                                                                      00039907
//                                                                      00040007
   IF LASTCC = 4 THEN DO                                                00040107
      DOM                                                               00040207
      END                                                               00040307
   ELSE SET MAXCC = 8                                                   00040407
   END                                                                  00040507
ELSE WTO 'TCICS4 is already started, isn''t it?'                        00040607
DOM 60                                                                  00040707
EXCI 'CEMT SET FILE ALL OPE ENA'                                        00040807
/*                                                                      00040907
//                                                                      00041007
rsm 'rcf start tcics4' timeout(20) prompt(y,5)                          00041107
EXCI 'CEMT I FILE(LPD*)' APPLID(P5)                                     00041207
 SMS 069917662816 'THIS IS A TEST +                                     00041307
                  FROM THE WILD WEST'                                   00041407
   mail                                                                 00041507
   to: kulovits@aua.com                                                 00041607
   cc: christian.kulovits@aua.com                                       00041707
   subject: TCICS2 IS AVAILABLE                                         00041807
   This mail was send via the AO/Batch interface to AF/Operator         00041907
   running on SY2 at Austrian Airlines.                                 00042007
.                                                                       00042107
/*                                                                      00042207
//                                                                      00042307
CMD 'F TCICS4,CEMT I FILE(*)'                                           00042407
EXCI 'CEMT I FILE(*)' APPLID(t5)                                        00042507
RSM 'RCF STATUS *'                                                      00042607
WTOR 'TEST, please ignore' +                                            00042707
      TIMEOUT(5 U)                                                      00042807
   WTOR 'TEST, please ignore' +                                         00042907
         TIMEOUT(5 U)                                                   00043007
APPLID T2                                                               00043107
IF LASTCC = 0 THEN DO                                                   00043207
   mail                                                                 00043307
   to: kulovits@aua.com                                                 00043407
   cc: christian.kulovits@aua.com                                       00043507
   subject: TCICS2 IS AVAILABLE                                         00043607
   This mail was send via the AO/Batch interface to AF/Operator         00043707
   running on SY2 at Austrian Airlines.                                 00043807
   .                                                                    00043907
   End                                                                  00044007
                                                                        00044107
 APPLID T4                                                              00044207
 IF LASTCC = 4 THEN DO                                                  00044307
    WTO 'STARTING NOW TCICS4'                                           00044407
    RCF START TCICS4 +                                                  00044507
        TIMEOUT(300) PROMPT(120 W)                                      00044607
    APPLID T4                                                           00044707
    IF LASTCC = 0 THEN DO                                               00044807
       DOM                                                              00044907
       WTO 'TCICS4 is available now !!!'                                00045007
       END                                                              00045107
    END                                                                 00045207
/*                                                                      00045307
//                                                                      00045407
/*                                                                      00045507
//                                                                      00045607
 APPLID T4                                                              00045707
 IF LASTCC = 4 THEN DO                                                  00045807
    WTO STARTING NOW TCICS4                                             00045907
    RCF START TCICS4 +                                                  00046007
        TIMEOUT(300) PROMPT(120 W)                                      00046107
    APPLID T4                                                           00046207
    IF LASTCC = 0 THEN DO                                               00046307
       WTO TCICS4 is available now !!!                                  00046407
       END                                                              00046507
    END                                                                 00046607
 ELSE DO                                                                00046707
    WTO TCICS4 already started !!!                                      00046807
    END                                                                 00046907
/*                                                                      00047007
//                                                                      00047107
    WTO  This is the 1st line of a multi-line WTO                       00047207
    WTO  This is the 2nd line of a multi-line WTO                       00047307
    WTO  This is the 3rd line of a multi-line WTO +                     00047407
         continued on the next line                                     00048007
    WTO  'THIS IS A WTO'                                                00050000
 SMS PEPI         THIS IS A TEST +                                      00072000
                  FROM THE WILD WEST                                    00073000
/*                                                                      00074000
//                                                                      00075000
 SET APPLID=T4                                                          00076000
 IF LASTCC = 0 +                                                        00077000
 THEN DO                                                                00078000
    CEMT I FILE (LPD*)                                                  00079000
    RCF STOP TCICS4 +                                                   00079100
        TIMEOUT(300) PROMPT(120 W)                                      00079200
    END                                                                 00079300
 ELSE DO                                                                00079400
    RCF START TCICS4 -                                                  00079500
        TIMEOUT(30) PROMPT(120 W)                                       00079600
    END                                                                 00079700
 RESETRC                                                                00079800
 IF LASTCC = 0 THEN DO                                                  00080000
    WTO  'HELLO WORLD'                                                  00090000
    WTO  'THIS IS A REAL CHALLENGE'                                     00100000
    WTOR 'SAY YES OR NO' REPLY(120 NO)                                  00110000
    IF REPLY = 'NO' THEN DO                                             00111000
       WTO 'IGNORANT'                                                   00112000
       SMS 069917662816 THIS IS A TEST +                                00112100
                        FROM THE WILD WEST                              00112200
       END                                                              00113000
    ELSE WTO 'GOOD FELLOW'                                              00114000
    END                                                                 00120000
