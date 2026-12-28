//AOMA     PROC OGPARMS=$$340X                                          00001024
//OGEXEC   EXEC PGM=KAOSTART,TIME=1440,REGION=8M                        00002024
//STEPLIB  DD DISP=SHR,DSN=IBM.TIVOLI.AF.TKANMOD                        00003024
//RKANISP  DD DISP=SHR,DSN=IBM.TIVOLI.AF.RKANISP                        00004024
//RKANPAR  DD DISP=SHR,DSN=AOM.LIB.EXEC(&OGPARMS)                       00005024
//RKANHENU DD DISP=SHR,DSN=IBM.TIVOLI.AF.TKANHENU                       00006024
//RKOGCKP  DD DISP=SHR,DSN=AOM.&SYSNAME..RKOGCKP                        00007024
//*-------------------------------------------------------------------* 00008024
//RKOGLOGM DD SYSOUT=*                                                  00009024
//RKANCMD  DD DISP=SHR,DSN=IBM.TIVOLI.AF.TKANEXEC                       00009124
//         DD DISP=SHR,DSN=AOM.LIB.CEXEC                                00009224
//         DD DISP=SHR,DSN=AOM.LIB.IEXEC                                00009324
//         DD DISP=SHR,DSN=AOM.LIB.EXEC                                 00009424
//         DD DISP=SHR,DSN=AOM.TEST.EXEC                                00009524
//         DD DISP=SHR,DSN=IBM.TIVOLI.AF.TKANSAM                        00009625
//RKOGLM01 DD DISP=SHR,DSN=AOM.&SYSNAME..RKOGMS01                       00009724
//RKOGLM02 DD DISP=SHR,DSN=AOM.&SYSNAME..RKOGMS02                       00009824
//RKOGLH01 DD DISP=SHR,DSN=AOM.&SYSNAME..RKOGLH01                       00009924
//RKOGLH02 DD DISP=SHR,DSN=AOM.&SYSNAME..RKOGLH02                       00010024
//SYSTCPD  DD DISP=SHR,DSN=AOM.LIB.EXEC(TCPDATAC)                       00010124
//PROIGN   DD DUMMY  BYPASS STOP/X37                                    00010224
//TCPXLBIN DD DSN=AOM.AOM.TCPXLBIN,DISP=SHR                             00010324
//*TRANFILE DD DUMMY  BYPASS ALLOC FOR TCPIP TRANSLATE TABLE DS         00010424
//*TRANFILE DD DSN=TCPIP.STANDARD.TCPXLBIN,DISP=SHR                     00010524
