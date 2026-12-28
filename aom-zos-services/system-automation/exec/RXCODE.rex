/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 2002.  Christian Kulovits  */                00030001
/*%Copyright All Rights Reserved.  */                                   00031001
/*                                                                      00031101
                                                                        00031201
   RXCODE                                                               00031301
                                                                        00031401
   Convert a hexadecimal routing or descriptor code to a string         00031501
   suitable for TRAP ADD/UPD WTO command.                               00031601
                                                                        00031701
   Input:                                                               00031801
     arg1      Routing or Descriptor Codes (e.g. "80200000")            00031901
                                                                        00032201
   Output:     String with codes           (e.g. "1,11")                00032301
                                                                        00032401
*/                                                                      00032501
Parse Upper Arg HexCode .                                               00032600
                                                                        00032700
Code = ''                                                               00032800
BitCode = x2b(HexCode)                                                  00032900
Do i = 1 to length(BitCode)                                             00033000
   If substr(BitCode,i,1) = '1' Then Code = Code','i                    00033101
   End                                                                  00033500
Code = substr(Code, 2)                                                  00033601
                                                                        00034000
Return Code                                                             00420000
