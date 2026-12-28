//B48835AB JOB ,'KULOVITS',NOTIFY=&SYSUID,                              00010000
//             CLASS=1,                                                 00020003
//             REGION=8M,                                               00030000
//             MSGCLASS=T                                               00040000
//*                                                                     00050012
//PACK     EXEC PGM=TRSMAIN,PARM=PACK                                   00060013
//SYSPRINT DD SYSOUT=*                                                  00070013
//INFILE   DD DISP=SHR,DSN=OS.SY5.DMP00008                              00080013
//OUTFILE  DD DISP=(NEW,CATLG),UNIT=3390,                               00090013
//            DSN=B48835A.SR1.A9167612.SVC2.TRS,                        00100013
//            SPACE=(TRK,(1000,150),RLSE)                               00110013
//*                                                                     00120010
//PACK     EXEC PGM=TRSMAIN,PARM=PACK                                   00121003
//SYSPRINT DD SYSOUT=*                                                  00122003
//INFILE   DD DISP=SHR,DSN=B48835A.AOM320.WAIT.RKOGMSXX.#2              00130013
//OUTFILE  DD DISP=(NEW,CATLG),UNIT=3390,                               00140001
//            DSN=B48835A.SR1.A9167612.AOJ2.TRS,                        00150013
//            SPACE=(TRK,(1000,150),RLSE)                               00160008
//*                                                                     00170010
//PACK     EXEC PGM=TRSMAIN,PARM=PACK                                   00180008
//SYSPRINT DD SYSOUT=*                                                  00190008
//INFILE   DD DISP=SHR,DSN=B48835A.AOM320.WAIT.SYSLOG                   00200013
//OUTFILE  DD DISP=(NEW,CATLG),UNIT=3390,                               00210008
//            DSN=B48835A.SR1.A9167612.CON2.TRS,                        00220013
//            SPACE=(TRK,(1000,150),RLSE)                               00230008
//                                                                      00240008
