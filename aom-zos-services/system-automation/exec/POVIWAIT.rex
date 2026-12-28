/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00004000
                                                                        00005000
   POVIWAIT:                                                            00006000
                                                                        00006100
   Wait Until an environment returns data containing a string           00007006
   (asynchronously)                                                     00008000
                                                                        00008200
   Input:                                                               00008300
     arg1    WaitTime                                                   00008400
     arg2    count                                                      00008500
     arg3-argn pattern                                                  00008608
                                                                        00008800
   Output:                                                              00008900
     RC  0    not found                                                 00009007
         n    Number of pattern that matches first                      00009108
                                                                        00009200
*/                                                                      00010000
                                                                        00010100
/*%INCLUDE AO$TRACE */                                                  00010200
                                                                        00010402
                                                                        00010502
Parse Arg WaitTime, MaxCount                                            00019008
                                                                        00019100
p = 0                                                                   00019208
Do a = 3 to arg()                                                       00019308
   If arg(a,'E') Then Do                                                00019408
      p = p + 1                                                         00019508
      Pattern.p = arg(a)                                                00019608
      End                                                               00019708
   End                                                                  00019808
Pattern.0 = p                                                           00019908
                                                                        00020008
If datatype(WaitTime, 'Whole') = 0 Then WaitTime = 1                    00030006
If MaxCount = '' Then MaxCount = 1                                      00040006
                                                                        00050000
Call 'SYSVGET' 'AOPOVITG'                                               00220006
                                                                        00221000
found = 0                                                               00250006
Do MaxCount Until found > 0                                             00260009
                                                                        00261000
   Call 'GLBVGET' 'LINE#'                                               00270006
                                                                        00271000
   Do l = 1 to LINE# Until found > 0                                    00280008
      Call 'GLBVGET' 'LINE'l, 'NOTRUNC'                                 00290008
      Do p = 1 to Pattern.0                                             00290108
         If match(value('LINE'l),Pattern.p) Then Do                     00291008
            found = p                                                   00291108
            Leave                                                       00291208
            End                                                         00291308
         End                                                            00292008
      End                                                               00300006
                                                                        00310000
   If found = 0 Then "'"AOPOVITG"WAIT" WaitTime                         00350006
   End                                                                  00370006
                                                                        00380000
Return found                                                            00400006
