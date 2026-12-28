/* Rexx */                                                              00001001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002001
/*%Copyright All Rights Reserved.  */                                   00003001
/*                                                                      00004001
                                                                        00005001
   ZRESPBUF:                                                            00006001
                                                                        00006101
     Used internally to create response buffers                         00007001
                                                                        00007101
   Input:                                                               00008001
     arg1:   return code                                                00009001
             (ignored for NONE,COMMAND,FUNCTION)                        00009101
     arg2:   How to return information:                                 00009302
             FIFO, LIFO, COMMAND, FUNCTION, NONE                        00009401
             optional option NOEMPTY deletes empty lines                00009511
             e.g.: 'FIFO NOEMPTY'                                       00009611
     arg3:   prefix for 'LINE' variables                                00009702
             (default is "LINE")                                        00009801
                                                                        00009901
   Output:                                                              00010001
     if arg2 = NONE       return return code                            00010102
     if arg2 = FIFO       return LINE.* FIFO                            00010202
     if arg2 = LIFO       return LINE.* LIFO                            00010302
     if arg3 = COMMAND    wto responses to cons                         00010401
     if arg3 = FUNCTION   concat LINE.* using delimiter char between    00010502
                          lines                                         00010602
                                                                        00010701
*/                                                                      00010801
                                                                        00010901
/*%INCLUDE AO$TRACE */                                                  00011001
                                                                        00012001
                                                                        00180001
Parse Arg ReturnCode, StackOption, VarPrefix                            00190005
                                                                        00200001
If StackOption = '' Then Do                                             00211007
   Parse Source . Mode .                                                00212008
   If Mode = 'FUNCTION' Then StackOption = Mode                         00213009
                        Else StackOption = 'COMMAND'                    00213109
   End                                                                  00214007
If VarPrefix = '' Then VarPrefix = 'LINE'                               00215007
                                                                        00220001
Call 'GLBVGET' VarPrefix'#'                                             00230005
If result = 0 Then line# = 0  /* If variable does not exist */          00240005
              Else line# = value(VarPrefix !! '#')                      00250005
                                                                        00260001
Select                                                                  00300005
   When pos('FIFO',StackOption) > 0 Then Do                             00310011
      Do i = 1 to line#                                                 00320005
         Call 'GLBVGET' VarPrefix !! i, 'NOTRUNC'                       00330006
         If pos('NOEMPTY',StackOption) > 0 Then,                        00331011
            If value(VarPrefix!!i) = '' Then Iterate                    00332011
         Queue left(value(VarPrefix !! i),132)                          00340005
         End                                                            00350005
      Return ReturnCode                                                 00370005
      End                                                               00380005
                                                                        00381001
   When pos('LIFO',StackOption) > 0 Then Do                             00390011
      Do i = 1 to line#                                                 00400005
         Call 'GLBVGET' VarPrefix !! i, 'NOTRUNC'                       00410006
         If pos('NOEMPTY',StackOption) > 0 Then,                        00411011
            If value(VarPrefix!!i) = '' Then Iterate                    00412011
         Push  left(value(VarPrefix !! i),132)                          00420005
         End                                                            00430005
      Return ReturnCode                                                 00450005
      End                                                               00460005
                                                                        00461001
   When pos('COMMAND',StackOption) > 0 Then Do                          00470011
      Do i = 1 to line#                                                 00471010
         Call 'GLBVGET' VarPrefix !! i, 'NOTRUNC'                       00472010
         If pos('NOEMPTY',StackOption) > 0 Then,                        00472111
            If value(VarPrefix!!i) = '' Then Iterate                    00472211
         Say left(value(VarPrefix !! i),132)                            00473010
         End                                                            00474010
      Return ReturnCode                                                 00480005
      End                                                               00490005
                                                                        00491001
   When pos('FUNCTION',StackOption) > 0 Then Do                         00500011
      Return_Value = ''                                                 00510005
      RC = SHARVGET("SYSTEM","AOM.ENV.AFGATE.DLM")                      00511012
      dlm = AOM.ENV.AFGATE.DLM                                          00512012
      Do i = 1 to line#                                                 00570005
         Call 'GLBVGET' VarPrefix !! i, 'NOTRUNC'                       00580006
         If pos('NOEMPTY',StackOption) > 0 Then,                        00581011
            If value(VarPrefix!!i) = '' Then Iterate                    00582011
         Return_Value = Return_Value !!,                                00590005
                        left(value(VarPrefix !! i),132) !! ,            00600005
                        dlm                                             00610001
         End                                                            00620005
      Return Return_Value                                               00640011
      End                                                               00650005
                                                                        00651001
   When pos('NONE',StackOption) > 0 Then Do                             00660011
      Return  ReturnCode                                                00730005
      End                                                               00740005
                                                                        00741001
   Otherwise Return 0                                                   00750005
   End                                                                  00760005
