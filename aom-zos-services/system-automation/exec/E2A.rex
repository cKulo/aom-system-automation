/* Rexx */                                                              01607001
/*%Copyright Copyright (c)  2005.  Christian Kulovits  */               01608002
/*%Copyright All Rights Reserved.  */                                   01609002
/*%Copyright Version 01.02  2005.03.15   09:59:01.616410 */             01609102
                                                                        01610000
   RC = SHARVGET("SYSTEM", "AOASCII")                                   01611003
   RC = SHARVGET("SYSTEM", "AOEBCDIC")                                  01612003
/* Call SYSVGET 'AOASCII', 'AOEBCDIC'*/                                 01620003
   Return translate(arg(1), AOASCII, AOEBCDIC)                          01630000
                                                                        01640000
                                                                        01650000
