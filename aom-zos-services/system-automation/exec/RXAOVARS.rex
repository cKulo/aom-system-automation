/* Rexx */                                                              00010000
/*%Copyright Copyright (c)  2004.  Christian Kulovits  */               00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.02  2004.08.23   10:41:05.590911 */             00040002
/*                                                                      00050000
  List AF/Operator System and Global Match Variables.                   00060000
                                                                        00070000
  Sample Invocation:                                                    00080000
                                                                        00090000
      AoVars = RxAOVARS()                                               00100000
      If length(AoVars) > 0 Then Do                                     00110000
         Parse Var AoVars NL 2 AoVars                                   00120000
         Do i = 1 By 1 Until length(AoVars) = 0                         00130000
            Parse Var AoVars dlm 2 AoVars.i.Name,                       00140000
                            (dlm)  AoVars.i.Value (NL) AoVars           00150000
            End                                                         00160000
         End                                                            00170000
                                                                        00180000
*/                                                                      00190000
                                                                        00200000
Parse Source . Mode .                                                   00210000
If Mode = 'COMMAND' ! Mode = 'SUBROUTINE' Then Do                       00220000
   StackOption = translate(arg(1))                                      00230000
   End                                                                  00240000
Else Parse Upper Arg StackOption                                        00250000
                                                                        00260000
Select                                                                  00270000
   When Mode = 'FUNCTION' Then StackOption = 'FUNCTION'                 00280000
   When StackOption = 'FIFO' Then Nop                                   00290000
   When StackOption = 'LIFO' Then Nop                                   00300000
   When StackOption = 'NONE' Then Nop                                   00310000
   When StackOption = 'FUNCTION' Then Nop                               00320000
   Otherwise                                                            00330000
   StackOption = 'NONE'                                                 00340000
   End                                                                  00350000
                                                                        00360000
NL = '15'x                                                              00370000
FuncResp = NL                                                           00380000
                                                                        00390000
Call SystemVariable 'AOARM'                                             00400000
Call SystemVariable 'AOASCII'                                           00410000
Call SystemVariable 'AOCACHE'                                           00420000
Call SystemVariable 'AOCMSAD'                                           00430000
Call SystemVariable 'AOCMSLN'                                           00440000
Call SystemVariable 'AOCONSID'                                          00450000
Call SystemVariable 'AOCONUSE'                                          00460000
Call SystemVariable 'AOCPULIM'                                          00470000
Call SystemVariable 'AOCPUMOD'                                          00480000
Call SystemVariable 'AOCPUSER'                                          00490000
Call SystemVariable 'AOCSAFRE'                                          00500000
Call SystemVariable 'AOCSASIZ'                                          00510000
Call SystemVariable 'AOEBCDIC'                                          00520000
Call SystemVariable 'AOLINKID'                                          00530000
Call SystemVariable 'AOLSYSNM'                                          00540000
Call SystemVariable 'AOMAXMAT'                                          00550000
Call SystemVariable 'AOMAXTRP'                                          00560000
Call SystemVariable 'AOMSGLIM'                                          00570000
Call SystemVariable 'AONVICMD'                                          00580000
Call SystemVariable 'AONVICTM'                                          00590000
Call SystemVariable 'AORLS'                                             00600000
Call SystemVariable 'AOSMFID'                                           00610000
Call SystemVariable 'AOSSCTAD'                                          00620000
Call SystemVariable 'AOSUBSYS'                                          00630000
Call SystemVariable 'AOSYSCNM'                                          00640000
Call SystemVariable 'AOSYSCON'                                          00650000
Call SystemVariable 'AOSYSID'                                           00660000
Call SystemVariable 'AOSYSNUM'                                          00670000
Call SystemVariable 'AOTASK'                                            00680000
Call SystemVariable 'AOTASKAS'                                          00690000
Call SystemVariable 'AOVSADD'                                           00700000
Call SystemVariable 'AOVSDEL'                                           00710000
Call SystemVariable 'AOVSMOD'                                           00720000
Call SystemVariable 'AOVSN'                                             00730000
                                                                        00740000
Call GlobalMatchVariable 'AOAREAID'                                     00750000
Call GlobalMatchVariable 'AOASID'                                       00760000
Call GlobalMatchVariable 'AOAUTOTK'                                     00770000
Call GlobalMatchVariable 'AOCASE'                                       00780000
Call GlobalMatchVariable 'AOCLNTEX'                                     00790000
Call GlobalMatchVariable 'AOCLNTID'                                     00800000
Call GlobalMatchVariable 'AOCMDNO'                                      00810000
Call GlobalMatchVariable 'AOCONNID'                                     00820000
Call GlobalMatchVariable 'AOCONNM'                                      00830000
Call GlobalMatchVariable 'AOCONS'                                       00840000
Call GlobalMatchVariable 'AOCOUNT'                                      00850000
Call GlobalMatchVariable 'AOCTLFLG'                                     00860000
Call GlobalMatchVariable 'AOCPULIM'                                     00870000
Call GlobalMatchVariable 'AODESC'                                       00880000
Call GlobalMatchVariable 'AODOMNO'                                      00890000
Call GlobalMatchVariable 'AODOMWTN'                                     00900000
Call GlobalMatchVariable 'AODSPFLG'                                     00910000
Call GlobalMatchVariable 'AOECBFLG'                                     00920000
Call GlobalMatchVariable 'AOENDCC'                                      00930000
Call GlobalMatchVariable 'AOERRLN'                                      00940000
Call GlobalMatchVariable 'AOGDATE'                                      00950000
Call GlobalMatchVariable 'AOGDATE4'                                     00960000
Call GlobalMatchVariable 'AOHCPYID'                                     00970000
Call GlobalMatchVariable 'AOJCLAS'                                      00980000
Call GlobalMatchVariable 'AOJID'                                        00990000
Call GlobalMatchVariable 'AOJNAME'                                      01000000
Call GlobalMatchVariable 'AOJTYPE'                                      01010000
Call GlobalMatchVariable 'AOLASTCC'                                     01020000
Call GlobalMatchVariable 'AOLID'                                        01030000
Call GlobalMatchVariable 'AOLINTYP'                                     01040000
Call GlobalMatchVariable 'AOMATENT'                                     01050000
Call GlobalMatchVariable 'AOMATNUM'                                     01060000
Call GlobalMatchVariable 'AOMAXCC'                                      01070000
Call GlobalMatchVariable 'AOMCSFLG'                                     01080000
Call GlobalMatchVariable 'AOMLWFLG'                                     01090000
Call GlobalMatchVariable 'AOMSCFLG'                                     01100000
Call GlobalMatchVariable 'AOMSGPFX'                                     01110000
Call GlobalMatchVariable 'AOMSGTYP'                                     01120000
Call GlobalMatchVariable 'AONVCLST'                                     01130000
Call GlobalMatchVariable 'AOPTYPE'                                      01140000
Call GlobalMatchVariable 'AOREPID'                                      01150000
Call GlobalMatchVariable 'AOROUT'                                       01160000
Call GlobalMatchVariable 'AOSID'                                        01170000
Call GlobalMatchVariable 'AOSTATUS'                                     01180000
Call GlobalMatchVariable 'AOTEXT'                                       01190000
Call GlobalMatchVariable 'AOTIME'                                       01200000
Call GlobalMatchVariable 'AOTRAP'                                       01210000
Call GlobalMatchVariable 'AOTTYPE'                                      01220002
Call GlobalMatchVariable 'AOUSERID'                                     01230000
Call GlobalMatchVariable 'AOUSR'                                        01240000
Call GlobalMatchVariable 'AOVERSN'                                      01250000
Call GlobalMatchVariable 'AOVUTIMO'                                     01260000
Call GlobalMatchVariable 'AOWTONO'                                      01270000
Call GlobalMatchVariable 'AOXANSID'                                     01280000
Call GlobalMatchVariable 'CP'                                           01290000
If Mode = "FUNCTION" Then Return FuncResp                               01300000
Return 0                                                                01310000
                                                                        01320000
SystemVariable:                                                         01330000
   Parse Arg VarName                                                    01340000
   If 'SYSVGET'(VarName) Then Call Stack "&"VarName".", value(VarName)  01350001
   Return                                                               01400000
                                                                        01410000
GlobalMatchVariable:                                                    01420000
   Parse Arg VarName                                                    01430000
   If 'GLBVGET'(VarName) Then Call Stack "&"VarName".", value(VarName)  01440001
   Return                                                               01490000
                                                                        01500000
Stack:                                                                  01510000
   Parse Arg VarName, VarValue                                          01520000
   Select                                                               01530000
      When StackOption = 'FIFO' Then Do                                 01540000
         Queue '>'VarName'>'VarValue                                    01550000
         End                                                            01560000
      When StackOption = 'LIFO' Then Do                                 01570000
         Push '>'VarName'>'VarValue                                     01580000
         End                                                            01590000
      When StackOption = 'FUNCTION' Then Do                             01600000
         FuncResp = FuncResp !! '>'VarName'>'VarValue !! NL             01610000
         End                                                            01620000
      Otherwise                                                         01630000
      Say left(VarName,10) '=' VarValue                                 01640000
      End                                                               01650000
   Return                                                               01660000
