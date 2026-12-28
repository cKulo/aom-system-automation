/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
/*%Copyright Version 01.04  2005.01.25   22:53:28.390565 */             00031005
/*                                                                      00040001
   Use this REXX EXEC to define SYS. variables in the REXX Shared       00050001
   Variable Pool.                                                       00060001
                                                                        00090001
   Activities:    START                                                 00100001
*/                                                                      00160001
                                                                        00170001
/*%INCLUDE AO$EXC */                                                    00180001
/*%INCLUDE AO$TRACE */                                                  00190001
/*%INCLUDE AO$ARG */                                                    00200001
                                                                        00210001
parse upper var arg arg1 arg2 .                                         00220001
                                                                        00230001
if arg2 = '.' then arg2 = ''                                            00240001
activity = space(arg1 arg2)                                             00250001
                                                                        00260001
select                                                                  00280002
   when activity = 'START' then do                                      00290002
                                                                        00291002
/*    cpcn =  MVSVAR('SYMDEF','CPCN')*/                                 00291704
      dfhsm = "DFHSM"MVSVAR('SYMDEF','CPCN')                            00291802
                                                                        00291902
/*    SYS.SYSAPPCLU =  MVSVAR('SYSAPPCLU')*/                            00292003
      SYS.SYSDFP    =  MVSVAR('SYSDFP')                                 00293002
      SYS.SYSMVS    =  MVSVAR('SYSMVS')                                 00294002
      SYS.SYSNAME   =  MVSVAR('SYSNAME')                                00295002
      SYS.SYSOPSYS  =  MVSVAR('SYSOPSYS')                               00296002
      SYS.SYSSECLAB =  MVSVAR('SYSSECLAB')                              00297002
      SYS.SYSSMFID  =  MVSVAR('SYSSMFID')                               00298002
      SYS.SYSSMS    =  MVSVAR('SYSSMS')                                 00299002
      SYS.SYSCLONE  =  MVSVAR('SYSCLONE')                               00300002
      SYS.SYSPLEX   =  MVSVAR('SYSPLEX')                                00301002
                                                                        00302002
/*    SYS.SYSPREF   =  SYSVAR('SYSPREF')                                00320002
      SYS.SYSPROC   =  SYSVAR('SYSPROC')                                00330002
      SYS.SYSUID    =  SYSVAR('SYSUID')                                 00340002
      SYS.SYSLTERM  =  SYSVAR('SYSLTERM')                               00350002
      SYS.SYSWTERM  =  SYSVAR('SYSWTERM')                               00360002
      SYS.SYSENV    =  SYSVAR('SYSENV')                                 00370002
      SYS.SYSICMD   =  SYSVAR('SYSICMD')                                00380002
      SYS.SYSISPF   =  SYSVAR('SYSISPF')                                00390002
      SYS.SYSNEST   =  SYSVAR('SYSNEST')                                00400002
      SYS.SYSPCMD   =  SYSVAR('SYSPCMD')                                00410002
      SYS.SYSSCMD   =  SYSVAR('SYSSCMD')                                00420002
      SYS.SYSCPU    =  SYSVAR('SYSCPU')                                 00430002
      SYS.SYSHSM    =  SYSVAR('SYSHSM')                                 00440002
      SYS.SYSJES    =  SYSVAR('SYSJES')                                 00440102
      SYS.SYSLRACF  =  SYSVAR('SYSLRACF')                               00460002
      SYS.SYSNODE   =  SYSVAR('SYSNODE')                                00460102
      SYS.SYSRACF   =  SYSVAR('SYSRACF')                                00480002
      SYS.SYSSRV    =  SYSVAR('SYSSRV')                                 00490002
      SYS.SYSTSOE   =  SYSVAR('SYSTSOE')                                00510002
      SYS.SYSDTERM  =  SYSVAR('SYSDTERM')                               00520002
      SYS.SYSKTERM  =  SYSVAR('SYSKTERM')                               00530002
      SYS.SYSPLANG  =  SYSVAR('SYSPLANG')                               00540002
      SYS.SYSSLANG  =  SYSVAR('SYSSLANG') */                            00550002
                                                                        00550104
      Numeric digits 10                                                 00555402
      CVT      = c2d(storage(10,4))                                     00555504
      JESCT    = c2d(storage(d2x(CVT+296),4))     /* A(JESCT) */        00555604
      JESPJESN = storage(d2x(JESCT+28),4)   /* Name of primary JES  */  00555704
                                                                        00555802
      SSCT     = c2d(storage(d2x(JESCT+24),4))    /* A(SSCT) */         00555904
      JESPNAM = storage(d2x(SSCT+8),4)   /* Primary Subsystem Name */   00556004
      SSCTSNAM = storage(d2x(SSCT+8),4)           /* Subsystem Name */  00556104
      SSCTSSVT = c2d(storage(d2x(SSCT+16),4))                           00556204
                                                                        00556302
      JESSSVT  = SSCTSSVT   /* save SSVTSSVT for "version" section    */00556402
      JES3FMID = storage(d2x(JESSSVT+644),8)      /* JES3 FMID */       00556504
                                                                        00556602
      If JESPJESN = 'JES3' Then Do                                      00556702
         Select  /* determine JES3 version from FMID  */                00556802
            When JES3FMID = 'HJS5521' Then v = 'SP5.2.1'                00556902
            When JES3FMID = 'HJS6601' Then v = 'OS1.1.0'                00557002
            When JES3FMID = 'HJS6604' Then v = 'OS2.4.0'                00557102
            When JES3FMID = 'HJS6606' Then v = 'OS2.6.0'                00557202
            When JES3FMID = 'HJS6608' Then v = 'OS2.8.0'                00557302
            When JES3FMID = 'HJS6609' Then v = 'OS2.9.0'                00557402
            When JES3FMID = 'HJS7703' Then v = 'OS2.10.0'               00557502
            Otherwise v = JES3FMID                                      00557602
            End                                                         00557702
         SYS.SYSJES = 'JES3' v                                          00557802
         End                                                            00557902
      Else SYS.SYSJES = JESPNAME                                        00558002
                                                                        00558104
      /*                                                                00558204
         Find System Symbols  - ASASYMBP MACRO                          00558304
         ECVT+X'128' = ECVTSYMT                                         00558404
         2nd half word = # of symbols , after that each entry is 4 words00558504
         1st word = offset to symbol name                               00558604
         2nd word = length of symbol name                               00558704
         3rd word = offset to symbol value                              00558804
         4th word = length of symbol value                              00558904
      */                                                                00559004
      ECVT     = c2d(storage(d2x(CVT+140),4))  /* point to CVTECVT */   00559404
      FMIDNUM  = Storage(D2x(CVT-32),7)                                 00559504
      If substr(FMIDNUM,4,4) >= 5520 then do                            00559604
         ECVTSYMT = c2d(storage(d2x(ECVT+296),4))                       00559704
         Symbols = c2d(storage(d2x(ECVTSYMT+2),2))                      00559804
                                                                        00559904
         Do i = 1 to Symbols                                            00560004
            SOFF = i*16-16                                              00560104
            NAMOFF  = c2d(storage(d2x(ECVTSYMT+4+SOFF),4))              00560204
            NAMLEN  = c2d(storage(d2x(ECVTSYMT+8+SOFF),4))              00560304
            VALOFF  = c2d(storage(d2x(ECVTSYMT+12+SOFF),4))             00560404
            VALLEN  = c2d(storage(d2x(ECVTSYMT+16+SOFF),4))             00560504
            SYMNAME = storage(d2x(ECVTSYMT+4+NAMOFF),NAMLEN)            00560604
            SYMNAME = 'SYS.'strip(translate(SYMNAME, '  ', '&.'))       00560704
            If VALLEN = 0 Then SYMVALUE = ''           /* null value */ 00560804
            Else SYMVALUE = storage(d2x(ECVTSYMT+4+VALOFF),VALLEN)      00560904
            rc = value(SYMNAME, SYMVALUE)                               00561004
/*          Interpret 'SYS.'SYMNAME '= "'SYMVALUE'"'*/                  00561104
            End                                                         00561204
         End                                                            00561304
                                                                        00561402
      rc = SHARVPUT("SYSTEM","SYS.")                                    00561502
      end                                                               00561602
                                                                        00561702
   otherwise                                                            00561802
      call INFO "Exec" Src.Exec "does not support activity" activity    00561902
   end                                                                  00562002
                                                                        00562102
return                                                                  00562202
                                                                        00562302
/*%INCLUDE AO$ERROR */                                                  00563002
                                                                        00570002
