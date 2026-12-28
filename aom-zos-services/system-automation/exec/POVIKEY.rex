/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00004000
                                                                        00005000
   POVIKEY:                                                             00007000
                                                                        00007100
   Function to simulate a key entered to POVI environment               00008000
                                                                        00008100
   Input:                                                               00009001
      argstring contains the key                                        00009100
      arg1: the key to be entered                                       00009200
      arg2: stack_option                                                00009300
                                                                        00009400
   Output:                                                              00009501
      Returns a response buffer                                         00009601
                                                                        00009700
   Note: calling POVIKEY With a null arg1 implies just                  00009812
         Return the current screen image.  Used for                     00009912
         situations where the screen is updated asynch.                 00010000
                                                                        00010100
                                                                        00010200
*/                                                                      00010300
                                                                        00010400
/*%INCLUDE AO$EXC */                                                    00010508
/*%INCLUDE AO$TRACE */                                                  00010600
/*%INCLUDE AO$PARSE */                                                  00010703
                                                                        00010803
Parse Arg Key, option                                                   00130012
Upper Key                                                               00150012
                                                                        00151000
StackOption = word(zstack(Src.Mode,option),1)                           00160012
                                                                        00170000
If Key <> '' Then Do                                                    00300012
   ValidKeys = ,                                                        00330002
      'PF1  PF2  PF3  PF4  PF5  PF6  PF7  PF8  PF9  PF10 PF11 PF12',    00340010
      'PF13 PF14 PF15 PF16 PF17 PF18 PF19 PF20 PF21 PF22 PF23 PF24',    00350010
      'PA1  PA2  PA3',                                                  00360010
      'ENTER HOME CLEAR UP DOWN LEFT RIGHT',                            00370010
      'TAB BACKTAB ERASEEOF ERASEINP'                                   00371010
                                                                        00400000
   If wordpos(Key,ValidKeys) = 0 Then Do                                00410012
      Say 'POVIKEY: Invalid key "'Key'" - Ignored '                     00420012
      Return 0                                                          00430012
      End                                                               00440012
                                                                        00450000
/* lo = log('ACTIVE')                                                   00451018
   If lo = 'ON' Then Call log('OFF')*/                                  00452018
                                                                        00453018
   Call 'SYSVGET' 'AOPOVITG'                                            00460012
   "'"AOPOVITG"K"  Key "'"                                              00470015
                                                                        00470118
/* If lo = 'ON' Then Call log('ON')*/                                   00470218
                                                                        00470307
   End                                                                  00472012
Call POVITRAC "O"                                                       00473012
                                                                        00480000
Call "ZRESPBUF" 0, StackOption, 'LINE'                                  00510012
Return RESULT                                                           00520012
                                                                        00540008
/*%INCLUDE AO$ERROR */                                                  00550008
                                                                        00560008
