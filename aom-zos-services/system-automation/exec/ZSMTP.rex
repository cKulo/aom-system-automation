/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 2000.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.6  2008.09.22   08:53:06.763970 */              00003105
/*                                                                      00004000
                                                                        00005000
   ZSMTP:                                                               00005100
                                                                        00005200
   Issue a eMail                                                        00005300
                                                                        00005400
   Input:                                                               00005500
     arg1                                                               00005600
     arg2                                                               00005700
     arg3                                                               00005800
                                                                        00005900
   Output:                                                              00006000
                                                                        00006100
*/                                                                      00006200
                                                                        00006300
/*%INCLUDE AO$TRACE */                                                  00006400
                                                                        00110000
   Parse Arg Subject                                                    00120000
                                                                        00130000
   Call GLBVGET 'AOTEXT'                                                00140002
   Call GLBVGET 'AOTRAP', 'AOGDATE4', 'AOTIME', 'AOUSERID', 'AOMATNUM'  00141002
                                                                        00150000
   Address MVS "NEWSTACK"                                               00160000
   Queue 'Trapped by 'AOTRAP 'Match number' AOMATNUM,                   00161002
         'at 'AOGDATE4'  'AOTIME' 'AOUSERID                             00162002
   Queue ' '                                                            00190000
   Queue AOTEXT                                                         00200000
   mlwto = GLBVGET('AOTXT#')                                            00210000
   If mlwto = 1 Then Do i = 2 to AOTXT#                                 00220000
      ret = GLBVGET('AOTXT'i)                                           00230000
      Queue value('AOTXT'i)                                             00240000
      End                                                               00250000
   Queue ' '                                                            00260000
                                                                        00260101
   if Length(strip(Subject)) = 0 then Subject = AOTEXT                  00261001
                                                                        00270000
   Call aom$smtp '',,                                                   00280000
                 'eMail(ONCALL-MVS)',,                                  00290005
                 'eMail(KUL)',,                                         00300000
                 '',,                                                   00301004
                  Subject,,                                             00310000
                 'QUEUE'                                                00320000
   Address MVS "DELSTACK"                                               00330000
   Return                                                               00340000
