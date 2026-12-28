//ASMSMFEX JOB (ACCT),'ASSEMBLE SMF EXITS',CLASS=A,MSGCLASS=X,          00010000
//             NOTIFY=&SYSUID,REGION=0M                                 00020000
//********************************************************************* 00030000
//*                                                                   * 00040000
//*  JOB:         ASMSMFEX                                            * 00050000
//*  AUTHOR:      CHRISTIAN KULOVITS                                  * 00060000
//*  DESCRIPTION: ASSEMBLE AND LINK-EDIT IFASMFDP USER EXITS          * 00070000
//*               SMFU1 (USER1), SMFU2 (USER2), AND SMFU3 (USER3)     * 00080000
//*                                                                   * 00090000
//*  NOTES:                                                           * 00100000
//*    - SMFU1: REENTRANT (RENT), AMODE=24, RMODE=24                  * 00110000
//*    - SMFU2: REENTRANT (RENT), AMODE=ANY, RMODE=ANY                * 00120000
//*    - SMFU3: REENTRANT (RENT), AMODE=24, RMODE=24 (BSAM 24-BIT)    * 00130000
//*    - ADJUST SRCLIB AND LOADLIB SYMBOLICS BEFORE SUBMITTING.       * 00140000
//*                                                                   * 00150000
//********************************************************************* 00160000
//         SET SRCLIB='SMF.SOURCE.ASM'                                  00170000
//         SET LOADLIB='SMF.LINKLIB.LOAD'                               00180000
//*                                                                     00190000
//********************************************************************* 00200000
//*  IN-STREAM PROCEDURE: ASMLKED                                     * 00210000
//********************************************************************* 00220000
//ASMLKED  PROC MBR=,                                                   00230000
//             ASMPARM='OBJECT,NODECK,LIST,XREF(SHORT),RENT',           00240000
//             LNKPARM='LIST,MAP,XREF,RENT,REUS'                        00250000
//*                                                                     00260000
//ASM      EXEC PGM=ASMA90,PARM='&ASMPARM'                              00270000
//SYSLIB   DD   DISP=SHR,DSN=SYS1.MACLIB                                00280000
//         DD   DISP=SHR,DSN=SYS1.MODGEN                                00290000
//SYSUT1   DD   UNIT=SYSALLDA,SPACE=(CYL,(5,5))                         00300000
//SYSUT2   DD   UNIT=SYSALLDA,SPACE=(CYL,(5,5))                         00310000
//SYSUT3   DD   UNIT=SYSALLDA,SPACE=(CYL,(5,5))                         00320000
//SYSPRINT DD   SYSOUT=*                                                00330000
//SYSLIN   DD   DISP=(,PASS),DSN=&&OBJ(&MBR),UNIT=SYSALLDA,             00340000
//             SPACE=(TRK,(5,5,5)),DCB=(BLKSIZE=3200,LRECL=80,RECFM=FB) 00350000
//SYSIN    DD   DISP=SHR,DSN=&SRCLIB(&MBR)                              00360000
//*                                                                     00370000
//LKED     EXEC PGM=IEWL,COND=(4,LT,ASM),PARM='&LNKPARM'                00380000
//SYSUT1   DD   UNIT=SYSALLDA,SPACE=(CYL,(5,5))                         00390000
//SYSPRINT DD   SYSOUT=*                                                00400000
//SYSLIN   DD   DISP=(OLD,DELETE),DSN=&&OBJ(&MBR)                       00410000
//         DD   DDNAME=SYSIN                                            00420000
//SYSLMOD  DD   DISP=SHR,DSN=&LOADLIB(&MBR)                             00430000
//SYSIN    DD   DUMMY                                                   00440000
//         PEND                                                         00450000
//*                                                                     00460000
//********************************************************************* 00470000
//*  STEP 1: ASSEMBLE & LINK SMFU1 (IFASMFDP USER1 EXIT)              * 00480000
//********************************************************************* 00490000
//STEP1    EXEC ASMLKED,MBR=SMFU1,                                      00500000
//             LNKPARM='LIST,MAP,XREF,RENT,REUS,AMODE=24,RMODE=24'      00510000
//*                                                                     00520000
//********************************************************************* 00530000
//*  STEP 2: ASSEMBLE & LINK SMFU2 (IFASMFDP USER2 EXIT - AMODE ANY)  * 00540000
//********************************************************************* 00550000
//STEP2    EXEC ASMLKED,MBR=SMFU2,                                      00560000
//             LNKPARM='LIST,MAP,XREF,RENT,REUS,AMODE=ANY,RMODE=ANY'    00570000
//*                                                                     00580000
//********************************************************************* 00590000
//*  STEP 3: ASSEMBLE & LINK SMFU3 (IFASMFDP USER3 EXIT - BSAM 24)    * 00600000
//********************************************************************* 00610000
//STEP3    EXEC ASMLKED,MBR=SMFU3,                                      00620000
//             LNKPARM='LIST,MAP,XREF,RENT,REUS,AMODE=24,RMODE=24'      00630000
//*                                                                     00640000
