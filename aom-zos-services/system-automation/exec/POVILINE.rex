/* Rexx */                                                              00001003
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002003
/*%Copyright All Rights Reserved.  */                                   00003003
/*                                                                      00004003
                                                                        00005003
   POVILINE:                                                            00006003
                                                                        00006103
   Return the requested line from the response buffer                   00008003
                                                                        00008103
   Input:                                                               00009003
     arg1: response buffer                                              00009103
     arg2: line number (1 is top line )                                 00009203
                                                                        00009303
   Output:                                                              00009403
     a line of text                                                     00009503
                                                                        00009703
*/                                                                      00009803
                                                                        00009903
/*%INCLUDE AO$TRACE */                                                  00010103
                                                                        00110002
Parse Arg Buffer, LineNo                                                00120006
                                                                        00120106
If arg(1,'O') Then Do                                                   00121006
   If 'GLBVGET'('LINE#') = 1 Then Do                                    00121106
      If LINE# >= LineNo Then Do                                        00121206
         Call 'GLBVGET' 'LINE'LineNo, 'NOTRUNC'                         00121406
         Line = value('LINE'LineNo)                                     00122006
         End                                                            00123006
      Else Line = ''                                                    00123106
      End                                                               00123206
   End                                                                  00123306
                                                                        00123406
Else Do                                                                 00124006
   RC = SHARVGET("SYSTEM","AOM.ENV.AFGATE.DLM")                         00140007
   dlm = AOM.ENV.AFGATE.DLM                                             00150007
                                                                        00160006
   Do i = 1 To LineNo                                                   00170006
      Parse Var Buffer Line (dlm) Buffer                                00180006
      End                                                               00190006
   End                                                                  00191006
                                                                        00200002
Return Line                                                             00210005
