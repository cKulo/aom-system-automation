//SMFDUMP  PROC MAN=,SID=&SYSNAME.                                      00000129
//*                                                                     00000206
//*                                                                     00001722
//*     S SMFDUMP,MAN=dsn,SID=sid                                       00001823
//*                                                                     00001922
//*       where "n" is the Suffix of SYS1.MANx                          00002022
//*         and "sid" is the SMF Identifier (IPO1, IPO2, IPO3)          00002122
//*                                                                     00003022
//*                                                                     00004022
//STEP1    EXEC PGM=IFASMFDP,REGION=4M,TIME=NOLIMIT                     00005022
//DUMPIN   DD DSN=&MAN,DISP=OLD                                         00005122
//DUMPOUT  DD DSN=SMF.&SID..SMFDUMP(+1),DISP=(,CATLG,DELETE),           00007022
//            DCB=BUFNO=20,                                             00008022
//            UNIT=SYSDA,SPACE=(TRK,(2000,500),RLSE)                    00009027
//*           UNIT=SYSDA,SPACE=(TRK,(6000,150),RLSE)                    00009128
//SYSPRINT DD SYSOUT=* DSN=SMF.&SID..SMFDUMP.LIST(0),DISP=MOD           00010022
//SYSIN    DD DSN=OS.PARMLIB(SMFDUMP),DISP=SHR                          00020024
//*                                                                     00030022
//STEP2    EXEC PGM=IEFBR14,COND=(4,GE,STEP1),TIME=1                    00040022
//ROLLOUT  DD DSN=SMF.&SID..SMFDUMP(+1),DISP=(OLD,DELETE)               00050022
