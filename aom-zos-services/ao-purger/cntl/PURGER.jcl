//PURGER   PROC SIM=NO,LOGO=NO,MDB=NO,DEBUG=NO                          00010017
//STC      EXEC PGM=IKJEFT01,DYNAMNBR=300,REGION=8M,                    00031017
// PARM='%AOM$PURG &SIM.SIMULATE &LOGO.LOGO &MDB.SHOWMDB &DEBUG.DEBUG'  00032017
//SYSPROC  DD DISP=SHR,DSN=AOM.LIB.CEXEC                                00033017
//         DD DISP=SHR,DSN=AOM.LIB.IEXEC                                00034017
//         DD DISP=SHR,DSN=AOM.LIB.EXEC                                 00035017
//PURGESTC DD DISP=SHR,DSN=AOM.LIB.DATA(PURGESTC)                       00036017
//PURGEN1  DD DISP=SHR,DSN=AOM.LIB.DATA(PURGEN1)                        00037018
//SYSTSIN  DD DUMMY                                                     00038017
//SYSTSPRT DD SYSOUT=*                                                  00039017
