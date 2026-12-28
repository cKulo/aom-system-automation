/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00004000
                                                                        00005000
   ZQUOTE:                                                              00006000
                                                                        00006100
   Use two consecutive single quotation marks ('') to represent         00006201
   a ' character within a string delimited by single quotation marks.   00006301
                                                                        00006500
   Input:                                                               00006600
     arg1      any string                                               00006701
                                                                        00006800
   Output:                                                              00006900
               string with doubled single quotation marks               00007001
                                                                        00008000
*/                                                                      00009000
                                                                        00009100
/*%INCLUDE AO$TRACE */                                                  00009200
                                                                        00009300
                                                                        00009400
Parse arg String                                                        00009503
                                                                        00009600
n = pos("'",String)                                                     00070003
                                                                        00071001
Do While n > 0                                                          00080003
   String = insert("'",String,n)                                        00090003
   n = pos("'",String,n+2)                                              00110003
   End                                                                  00120003
                                                                        00121001
Return String                                                           00130003
