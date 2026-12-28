/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 2003.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
/*                                                                      00040001
                                                                        00050001
   U7SVC:                                                               00060001
                                                                        00070001
   Execute U7SVC to issue commands to CA7.                              00080001
                                                                        00090001
   Input:                                                               00100001
     arg1: Command String                                               00110001
                                                                        00120001
   Output:                                                              00130001
     RC    from U7SVC                                                   00140007
                                                                        00150001
*/                                                                      00160001
                                                                        00170001
/*%INCLUDE AO$EXC */                                                    00180001
/*%INCLUDE AO$TRACE */                                                  00190001
                                                                        00200001
Parse Source . Mode .                                                   00210007
If Mode = 'COMMAND' /*! Mode = 'SUBROUTINE'*/ Then Do                   00220008
/*%INCLUDE AO$ARG */                                                    00230008
   Arg = translate(Arg)                                                 00231008
   U7CMD = subword(Arg, 1, words(Arg)-1)                                00232008
   StackOption = word(Arg, words(Arg))                                  00233008
   End                                                                  00260007
Else Parse Upper Arg U7CMD, StackOption                                 00270007
                                                                        00280007
If Mode = 'FUNCTION' Then Do                                            00280110
   NL = '15'x                                                           00281010
   FuncResp = NL                                                        00282010
   End                                                                  00283010
                                                                        00284010
Select                                                                  00290007
   When StackOption = 'FIFO' Then Nop                                   00310007
   When StackOption = 'LIFO' Then Nop                                   00320007
   When StackOption = 'NONE' Then Nop                                   00330007
   When StackOption = 'FUNCTION' Then Nop                               00340007
   Otherwise Do                                                         00350009
      If Mode = 'COMMAND' Then U7CMD = U7CMD StackOption                00351009
      If Mode = 'FUNCTION' Then StackOption = 'FUNCTION'                00352009
                           Else StackOption = 'NONE'                    00353009
      End                                                               00370009
   End                                                                  00371009
                                                                        00380007
Call SYSVGET 'AOTASK'                                                   00390007
                                                                        00400004
If U7CMD = '' Then Signal HandleException                               00410007
                                                                        00420001
Parse Var U7CMD p1 'LOGON' id ';' p2                                    00430007
                                                                        00430108
Msg.0 = 1                                                               00440007
Msg.1 = '  'ZQUOTE(p1'LOGON ...;'p2)                                    00450008
                                                                        00460007
Address Linkmvs 'U7SVC U7CMD'                                           00490007
                                                                        00500001
U7RC = RC                                                               00501007
If U7RC = 0 Then Do                                                     00510008
   Msg.2 = "  U7SVC processing completed, RC="U7RC                      00520008
   Msg.0 = 2                                                            00530007
   End                                                                  00540007
Else Do                                                                 00540108
   Msg.2 = "  U7SVC processing was not successful, RC="U7RC             00541008
   Msg.0 = 2                                                            00542008
   End                                                                  00543008
                                                                        00550002
Select                                                                  00560007
   When StackOption = 'FIFO' Then Do                                    00570007
      Do i = 1 To Msg.0                                                 00580007
         Queue Msg.i                                                    00590007
         End                                                            00600007
      End                                                               00610007
                                                                        00620007
   When StackOption = 'LIFO' Then Do                                    00630007
      Do i = 1 To Msg.0                                                 00640007
         Push Msg.i                                                     00650007
         End                                                            00660007
      End                                                               00670007
                                                                        00680007
   When StackOption = 'FUNCTION' Then Do                                00690007
      Do i = 1 To Msg.0                                                 00720007
         FuncResp = FuncResp !! Msg.i !! NL                             00730007
         End                                                            00740007
      End                                                               00750007
                                                                        00760007
   When StackOption = 'NONE' Then Do                                    00770007
      Call GLBVGET "AOTTYPE", "AOCONNM"                                 00780007
                                                                        00790007
      If AOTTYPE = 'CMD' ! AOTTYPE = 'WTO' Then Do                      00800007
         Destination = "CONSOLE("AOCONNM")"                             00810007
         End                                                            00820007
      Else Do                                                           00830007
         RC = SHARVGET("SYSTEM","AOM.WTO.")                             00840007
         Destination = "ROUT("AOM.Wto.Rout")",                          00850007
                       "DESC("AOM.Wto.Desc")"                           00860007
         End                                                            00870007
      Z99W0 = Msg.0                                                     00891008
      RC = GLBVPUT("Z99W0")                                             00892008
      Do i = 1 to Msg.0                                                 00900007
         Call Value 'Z99W'i, Msg.i                                      00910012
         RC = GLBVPUT("Z99W"i)                                          00920007
         End                                                            00930007
      "MLWTO Z99W" Destination " MSGID(AOM..U7)"                        00940008
      End                                                               00950007
   Otherwise                                                            00951011
   End                                                                  00960007
                                                                        00970007
If Mode = "FUNCTION",                                                   00980011
 & StackOption = "FUNCTION" Then Return FuncResp                        00980111
                                                                        00990007
Return U7RC                                                             01000007
                                                                        01010007
/*%INCLUDE AO$ERROR */                                                  01020001
                                                                        01030001
