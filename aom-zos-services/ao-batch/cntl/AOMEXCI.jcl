//B48835AK JOB ,KULOVITS,NOTIFY=B48835A,                                00010000
//         MSGCLASS=T,CLASS=S                                           00020000
//*                                                                     00030000
//******************************************************************    00040000
//*       CICS TRANSLATE                                           *    00050000
//******************************************************************    00060000
//TR       EXEC PGM=DFHEAP1$,COND=(4,LT),PARM='SP'                      00070000
//STEPLIB  DD DSN=CICSTS31.CICS.SDFHLOAD,DISP=SHR                       00080000
//SYSPRINT DD SYSOUT=*                                                  00090000
//*YSPUNCH DD SYSOUT=*                                                  00100000
//SYSPUNCH DD DSN=&&SYSCIN,DISP=(,PASS),UNIT=SYSWRK,                    00101000
//            DCB=BLKSIZE=3120,SPACE=(3120,(50,100))                    00102000
//SYSIN    DD DSN=AOM.LIB.ASM(AOMEXCI),DISP=SHR                         00103000
//*                                                                     00104000
//******************************************************************    00105000
//*       ASSEMBLER H                                              *    00106000
//******************************************************************    00107000
//*O       EXEC PGM=ASMA90,COND=(8,LT),                                 00108000
//CO       EXEC PGM=CWPAMAIN,COND=(8,LT),                               00109000
//         REGION=4M,                                                   00110000
//         PARM=('LANGUAGE(HLASM),NODECK,OBJECT,LIST')                  00120000
//SYSLIB   DD DSN=CICSTS31.CICS.SDFHMAC,DISP=SHR                        00130000
//         DD DSN=SYS1.MACLIB,DISP=SHR                                  00140000
//         DD DSN=SYS1.MODGEN,DISP=SHR                                  00150000
//         DD DSN=ASM.SASMMAC2,DISP=SHR                                 00160000
//SYSUT1   DD UNIT=SYSWRK,SPACE=(22528,(500,100))                       00170000
//SYSPRINT DD SYSOUT=*                                                  00180000
//SYSLIN   DD DSN=&&OBJSET,DISP=(,PASS),UNIT=SYSWRK,                    00190000
//            SPACE=(3120,(25,50)),DCB=BLKSIZE=3120                     00200000
//SYSIN    DD DSN=*.TR.SYSPUNCH,DISP=(OLD,DELETE)                       00210000
//CWPDDIO  DD DSN=PS10.TEST.XPED.DDIO,DISP=SHR                          00220000
//******************************************************************    00230000
//*       LINKAGE EDITOR                                           *    00240000
//******************************************************************    00250000
//LE       EXEC PGM=HEWL,                                               00260000
//         PARM='XREF,MAP,LIST,LET',                                    00270000
//       COND=((4,LT,TR),                                               00280000
//             (8,LT,CO))                                               00290000
//SYSLIB   DD DSN=CICSTS31.CICS.SDFHLOAD,DISP=SHR                       00300000
//SYSUT1   DD UNIT=SYSWRK,SPACE=(1024,(200,50))                         00310000
//SYSPRINT DD SYSOUT=*                                                  00320000
//SYSLMOD  DD DSN=AOM.LIB.LOAD,DISP=SHR                                 00330000
//OBJECT   DD DSN=*.CO.SYSLIN,DISP=(OLD,DELETE)                         00340000
//SYSLIN   DD *                                                         00350000
  INCLUDE OBJECT             APPLICATION PROGRAM                        00360000
    ORDER DFHEAI                                                        00370000
  INCLUDE SYSLIB(DFHEAI)                                                00380000
     NAME AOMEXCI(R)                                                    00390000
/*                                                                      00400000
//                                                                      00410000
