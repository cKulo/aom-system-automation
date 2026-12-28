/* Rexx                                                                 00000103
/*%Copyright Copyright (c)  2004.  Christian Kulovits  */               00000204
/*%Copyright All Rights Reserved.  */                                   00000304
/*%Copyright Version 01.04  2004.08.12   11:43:45.451255 */             00000404
                                                                        00000503
  Sample Invocation:                                                    00000603
                                                                        00000703
      TIOT = RxTIOT()                                                   00000803
      If length(TIOT) > 0 Then Do                                       00000903
         Parse Var TIOT NL 2 TIOT                                       00001003
         Do i = 1 By 1 Until length(TIOT) = 0                           00001103
            Parse Var TIOT dlm 2 TIOT.i.DdName,                         00001203
                          (dlm)  TIOT.i.DsName,                         00001303
                          (dlm)  TIOT.i.VolSer (NL) TIOT                00001403
            End                                                         00001503
         End                                                            00001603
                                                                        00001703
*/                                                                      00001803
                                                                        00001903
Parse Source . Mode .                                                   00002001
If Mode = 'COMMAND' ! Mode = 'SUBROUTINE' Then Do                       00002101
   /* Parse Upper Arg DDNAME DSNAME StackOption */                      00003003
   DDNAME = translate(arg(1))                                           00004001
   DSNAME = translate(arg(2))                                           00005001
   StackOption = translate(arg(3))                                      00006001
   End                                                                  00007001
Else Parse Upper Arg DDNAME, DSNAME, StackOption                        00008001
                                                                        00009001
Select                                                                  00009101
   When Mode = 'FUNCTION' Then StackOption = 'FUNCTION'                 00009201
   When StackOption = 'FIFO' Then Nop                                   00009301
   When StackOption = 'LIFO' Then Nop                                   00009401
   When StackOption = 'NONE' Then Nop                                   00009501
   When StackOption = 'FUNCTION' Then Nop                               00009601
   Otherwise                                                            00009701
   StackOption = 'NONE'                                                 00009802
   End                                                                  00009901
                                                                        00010001
                                                                        00020000
                                                                        00060000
Parse Var DDNAME DDNAME '*' .                                           00070000
lDDNAME = length(DDNAME)                                                00071000
If DSNAME = '*' Then lDSNAME = 0                                        00071100
                Else lDSNAME = length(DSNAME)                           00071200
                                                                        00071300
NL = '15'x                                                              00071400
FuncResp = NL                                                           00071500
                                                                        00071600
Numeric digits 10                         /* allow for fullword addr */ 00071700
TCB      = c2d(storage(21C,4))                                          00071800
TIOT     = c2d(storage(d2x(TCB+12),4))         /* ADDR TIOT          */ 00071900
                                                                        00072000
TIOCNJOB = storage(d2x(TIOT+0),8)                                       00072100
TIOCPSTN = storage(d2x(TIOT+8),8)                                       00072200
TIOCJSTN = storage(d2x(TIOT+16),8)                                      00072300
                                                                        00072400
If StackOption = 'NONE' Then Do                                         00072502
   Say '      Job-Name:' TIOCNJOB                                       00072600
   Say 'Proc-Step-Name:' TIOCPSTN                                       00072700
   Say ' Job-Step-Name:' TIOCJSTN                                       00072800
   Say 'DD-Name  DS-Name                                      Volser'   00072900
   End                                                                  00073002
                                                                        00073100
TIOENTRY = TIOT                                                         00073200
TIOELNGH = 24                                                           00073300
Do forever                                                              00073400
   TIOENTRY = TIOENTRY + TIOELNGH                                       00073500
   TIOELNGH = c2d(storage(d2x(TIOENTRY),1))                             00073600
   if TIOELNGH = 0 then leave                                           00073700
   TIOESTTA = storage(d2x(TIOENTRY+1),1)                                00073800
   If bitand(TIOESTTA,'80'x) = '80'x Then Iterate                       00073900
   TIOEDDNM = storage(d2x(TIOENTRY+4),8)                                00074000
   JFCB     = c2d(storage(d2x(TIOENTRY+12),3))                          00074100
   TIOEJFCB = storage(d2x(TIOENTRY+12),3)                               00075000
   JFCB = RXSWAREQ(TIOEJFCB)                                            00076000
   JFCBDSNM = storage(d2x(JFCB),44)                                     00077000
   JFCBVOLS = storage(d2x(JFCB+118),30)                                 00077100
                                                                        00077200
   If TIOEDDNM ^= '' Then ccDDN = TIOEDDNM                              00077300
   DDN = TIOEDDNM                                                       00077400
   DSN = JFCBDSNM                                                       00077500
   VOL = JFCBVOLS                                                       00077600
                                                                        00077700
   If lDSNAME > 0 Then Do                                               00077800
      If DSNAME /= substr(DSN,1,lDSNAME) Then Iterate                   00077900
      End                                                               00078000
                                                                        00079000
   If lDDNAME > 0 Then Do                                               00080000
      If DDNAME /= substr(ccDDN,1,lDDNAME) Then Iterate                 00081000
      End                                                               00082000
                                                                        00083000
   LINE  = '>'DDN'>'DSN'>'VOL                                           00084000
                                                                        00085000
   Select                                                               00086000
      When StackOption = 'FIFO' Then Do                                 00087000
         Queue Line                                                     00088000
         End                                                            00089000
      When StackOption = 'LIFO' Then Do                                 00090000
         Push Line                                                      00100000
         End                                                            00110000
      When StackOption = 'FUNCTION' Then Do                             00120000
         FuncResp = FuncResp !! Line !! NL                              00130000
         End                                                            00140000
      Otherwise                                                         00171002
      Say DDN DSN VOL                                                   00172002
      End                                                               00180000
                                                                        00190000
   End                                                                  00200000
                                                                        00210000
If Mode = "FUNCTION" Then Return FuncResp                               00220000
                                                                        00230000
Return 0                                                                00240004
