/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.4  2006.09.19   20:29:43.086829 */              00004003
/*                                                                      00005000
                                                                        00006000
   RXCA7I:                                                              00007000
                                                                        00008000
   Input:                                                               00009400
     arg1: CA7 instance or blank                                        00009500
                                                                        00009800
   Output:                                                              00009900
     normalized CA7 instance id                                         00010000
                                                                        00011000
*/                                                                      00011100
                                                                        00011200
Parse Arg CA7I                                                          00012000
Select                                                                  00030000
/* When CA7I = 'CA7' then Nop     delete after migration to r11 */      00040003
   When CA7I = 'CA71' then Nop                                          00041001
   When CA7I = 'CA72' then Nop                                          00050000
   When CA7I = 'PROD' Then CA7I = 'CA71'                                00060000
   When CA7I = 'TEST' Then CA7I = 'CA72'                                00061000
   Otherwise                                                            00062000
/* CA7I = 'CA7'    change to CA71 after migration */                    00063003
   CA7I = 'CA71'                                                        00063103
   End                                                                  00064000
Return CA7I                                                             00065000
