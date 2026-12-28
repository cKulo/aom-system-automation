/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00004000
                                                                        00005000
   ZSTACK:                                                              00006000
                                                                        00006100
   Calculate the way stack_option, given a string of text               00007000
                                                                        00007100
   Input:                                                               00007200
     arg1      invokation mode                                          00007300
     arg2      other parms                                              00007400
                                                                        00007500
   Output:                                                              00008000
     word1      either LIFO, FIFO, STACK, NONE, COMMAND                 00009000
     word2-n    the rest of the arg string that was passed              00009100
                                                                        00009700
*/                                                                      00009800
                                                                        00009900
/*%INCLUDE AO$TRACE */                                                  00010000
                                                                        00020000
                                                                        00030000
Parse Arg Mode, Parms                                                   00110001
                                                                        00120000
/* establish default way to Return information */                       00130001
Type = 'NONE'                                                           00140000
If Mode = 'FUNCTION' Then Type = 'FUNCTION'                             00150001
If Mode = 'COMMAND' Then  Type = 'COMMAND'                              00160001
                                                                        00170000
/* go thru each word in parm and search for new 'type' */               00180000
NewParms = ''                                                           00190000
Do i = 1 to words(Parms)                                                00200001
   Parm = word(Parms,i)                                                 00210001
   ParmUC = translate(Parm)                                             00220001
   Select;                                                              00230001
      When ParmUC ='LIFO'    Then Type = 'LIFO'                         00240001
      When ParmUC ='FIFO'    Then Type = 'FIFO'                         00270001
      When ParmUC ='STACK'   Then Type = 'FIFO'                         00300001
      When ParmUC ='NONE'    Then Type = 'NONE'                         00330001
      When ParmUC ='COMMAND' Then Type = 'COMMAND'                      00360001
      Otherwise                                                         00390001
         NewParms = NewParms Parm                                       00400000
      End                                                               00420001
   End                                                                  00430001
                                                                        00440000
Return Type NewParms                                                    00450001
