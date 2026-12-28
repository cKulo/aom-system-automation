//SASMFA1  JOB (S0,ZDS),TIME=1440,                                      00010003
//             MSGLEVEL=(1,1),                                          00020003
//             COND=(1,LT),                                             00030003
//             MSGCLASS=X,                                              00040007
//             CLASS=C,                                                 00050003
//             REGION=4M                                                00060003
//S1       EXEC PGM=IKJEFT01,DYNAMNBR=50                                00070003
//SYSPROC  DD DSN=SMF.LIB.CNTL,DISP=SHR                                 00080003
//SYSTSIN  DD DSN=SMF.LIB.CNTL(DAILY),DISP=SHR                          00090003
//JCLIN    DD DSN=SMF.LIB.CNTL(SASMFA2J),DISP=SHR                       00100009
//INTRDR   DD DSN=SMF.LIB.CNTL(SASMFA2),DISP=OLD                        00110003
//CONTROL  DD DSN=SMF.IPO1.CONTROL,DISP=OLD                             00120003
//SYSTSPRT DD SYSOUT=*                                                  00130003
//*                                                                     00140003
//S2       EXEC PGM=LIBRPROG,PARM='NRJS,NJTA'                           00150003
//MASTER   DD DSN=UCC7.JCL.LIBRARY,DISP=SHR                             00160003
//JCLIN    DD DSN=SMF.LIB.CNTL,DISP=SHR                                 00170003
//SYSPRINT DD SYSOUT=*                                                  00180003
//OSJOB    DD SYSOUT=*                                                  00190003
//SYSIN    DD *                                                         00200003
-SEL SASMFA2,MDCO                                                       00210003
-REP ALL                                                                00220003
-AUX JCLIN(SASMFA2)                                                     00230003
-EMOD                                                                   00240003
-END                                                                    00250003
/*                                                                      00260003
//*                                                                     00270003
//S3       EXEC PGM=U7SVC                                               00280003
//CA7DATA  DD *                                                         00290003
/LOGON C7PROD                                                           00300003
DEMAND,JOB=SASMFA2                                                      00310011
/LOGOFF                                                                 00320003
