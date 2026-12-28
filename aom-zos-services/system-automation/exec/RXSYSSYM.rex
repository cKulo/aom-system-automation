/* Rexx */                                                              00000100
/*%Copyright Copyright (c)  2004.  Christian Kulovits  */               00000200
/*%Copyright All Rights Reserved.  */                                   00000300
/*%Copyright Version 01.02  2004.08.12   13:17:32.147087 */             00000402
/*                                                                      00000500
  List Static System Symbols.                                           00000600
                                                                        00000700
  Sample Invocation:                                                    00000800
                                                                        00000900
      SysSym = RxSysSym()                                               00001000
      If length(SysSym) > 0 Then Do                                     00001100
         Parse Var SysSym NL 2 SysSym                                   00001200
         Do i = 1 By 1 Until length(SysSym) = 0                         00001300
            Parse Var SysSym dlm 2 SysSym.i.Name,                       00001400
                            (dlm)  SysSym.i.Value (NL) SysSym           00001500
            End                                                         00001600
         End                                                            00001700
                                                                        00001800
*/                                                                      00001900
                                                                        00002000
Parse Source . Mode .                                                   00002100
If Mode = 'COMMAND' ! Mode = 'SUBROUTINE' Then Do                       00003000
   StackOption = translate(arg(1))                                      00004000
   End                                                                  00005000
Else Parse Upper Arg StackOption                                        00006000
                                                                        00007000
Select                                                                  00008000
   When Mode = 'FUNCTION' Then StackOption = 'FUNCTION'                 00009000
   When StackOption = 'FIFO' Then Nop                                   00009100
   When StackOption = 'LIFO' Then Nop                                   00009200
   When StackOption = 'NONE' Then Nop                                   00009300
   When StackOption = 'FUNCTION' Then Nop                               00009400
   Otherwise                                                            00009500
   StackOption = 'NONE'                                                 00009600
   End                                                                  00009700
                                                                        00010000
NL = '15'x                                                              00070000
FuncResp = NL                                                           00071000
                                                                        00071100
Numeric digits 10                         /* allow for fullword addr */ 00071200
CVT = c2d(storage(10,4))                     /* point to CVT         */ 00071401
FMIDNUM = storage(d2x(CVT - 32),7)           /* point to fmid        */ 00071801
                                                                        00072100
/*                                                                      00072200
  Find System Symbols  - ASASYMBP MACRO                                 00072300
   ECVT+X'128' = ECVTSYMT                                               00072400
   2nd half word = # of symbols , after that each entry is 4 words      00072500
   1st word = offset to symbol name                                     00072600
   2nd word = length of symbol name                                     00072700
   3rd word = offset to symbol Value                                    00072800
   4th word = length of symbol Value                                    00072900
*/                                                                      00073000
If substr(FMIDNUM,4,4) >= 5520 Then Do                                  00073100
   ECVT = c2d(storage(d2x(CVT + 140),4))         /* point to CVTECVT  */00073201
   ECVTSYMT = c2d(storage(d2x(ECVT + 296),4))    /* point to ECVTSYMT */00073301
   Syms = c2d(storage(d2x(ECVTSYMT + 2),2))      /* number of symbols */00073401
   If StackOption = 'NONE' Then Do                                      00073500
      Say 'Static System Symbol Values:'                                00073600
      End                                                               00074000
   Do s = 1 to Syms                                                     00074301
      SymOff = s*16-16                                                  00074401
      NamOff = c2d(storage(d2x(ECVTSYMT+4+SymOff),4))                   00074501
      NamLen = c2d(storage(d2x(ECVTSYMT+8+SymOff),4))                   00074601
      ValOff = c2d(storage(d2x(ECVTSYMT+12+SymOff),4))                  00074701
      ValLen = c2d(storage(d2x(ECVTSYMT+16+SymOff),4))                  00074801
      SymName = storage(d2x(ECVTSYMT+4+NamOff),NamLen)                  00074900
      If ValLen = 0 Then SymValue = ''                                  00075000
      Else SymValue = storage(d2x(ECVTSYMT+4+ValOff),ValLen)            00075100
      Call Stack SymName, SymValue                                      00075302
      End                                                               00076700
   End                                                                  00076800
Call Stack '&DAY.'    ,MVSVAR('SYMDEF','DAY')                           00077002
Call Stack '&HHMMSS.' ,MVSVAR('SYMDEF','HHMMSS')                        00078002
Call Stack '&HR.'     ,MVSVAR('SYMDEF','HR')                            00079002
Call Stack '&JDAY.'   ,MVSVAR('SYMDEF','JDAY')                          00080002
Call Stack '&JOBNAME.',MVSVAR('SYMDEF','JOBNAME')                       00080102
Call Stack '&LDAY.'   ,MVSVAR('SYMDEF','LDAY')                          00080202
Call Stack '&LHHMMSS.',MVSVAR('SYMDEF','LHHMMSS')                       00080302
Call Stack '&LHR.'    ,MVSVAR('SYMDEF','LHR')                           00080402
Call Stack '&LJDAY.'  ,MVSVAR('SYMDEF','LJDAY')                         00080502
Call Stack '&LMIN.'   ,MVSVAR('SYMDEF','LMIN')                          00080602
Call Stack '&LMON.'   ,MVSVAR('SYMDEF','LMON')                          00080702
Call Stack '&LSEC.'   ,MVSVAR('SYMDEF','LSEC')                          00080802
Call Stack '&LWDAY.'  ,MVSVAR('SYMDEF','LWDAY')                         00080902
Call Stack '&LYR2.'   ,MVSVAR('SYMDEF','LYR2')                          00081002
Call Stack '&LYR4.'   ,MVSVAR('SYMDEF','LYR4')                          00081102
Call Stack '&LYYMMDD.',MVSVAR('SYMDEF','LYYMMDD')                       00081202
Call Stack '&MIN.'    ,MVSVAR('SYMDEF','MIN')                           00081302
Call Stack '&MON.'    ,MVSVAR('SYMDEF','MON')                           00081402
Call Stack '&SEC.'    ,MVSVAR('SYMDEF','SEC')                           00081502
Call Stack '&WDAY.'   ,MVSVAR('SYMDEF','WDAY')                          00082202
Call Stack '&YR2.'    ,MVSVAR('SYMDEF','YR2')                           00082302
Call Stack '&YR4.'    ,MVSVAR('SYMDEF','YR4')                           00082402
Call Stack '&YYMMDD.' ,MVSVAR('SYMDEF','YYMMDD')                        00082502
                                                                        00083000
If Mode = "FUNCTION" Then Return FuncResp                               00170000
                                                                        00180000
Return 0                                                                00190000
                                                                        00190102
Stack:                                                                  00190202
   Parse Arg SymName, SymValue                                          00190302
   Select                                                               00190402
      When StackOption = 'FIFO' Then Do                                 00190502
         Queue '>'SymName'>'SymValue                                    00190602
         End                                                            00190702
      When StackOption = 'LIFO' Then Do                                 00190802
         Push '>'SymName'>'SymValue                                     00190902
         End                                                            00191002
      When StackOption = 'FUNCTION' Then Do                             00191102
         FuncResp = FuncResp !! '>'SymName'>'SymValue !! NL             00191202
         End                                                            00191302
      Otherwise                                                         00191402
      Say left(SymName,10) '=' SymValue                                 00191502
      End                                                               00191602
   Return                                                               00192002
