/* Rexx */                                                              01606201
/*%Copyright Copyright (c)  2005.  Christian Kulovits  */               01606302
/*%Copyright All Rights Reserved.  */                                   01606402
/*%Copyright Version 01.02  2005.03.15   09:58:46.277577 */             01606502
                                                                        01606600
   RC = SHARVGET("SYSTEM", "AOASCII")                                   01606703
   RC = SHARVGET("SYSTEM", "AOEBCDIC")                                  01606803
/* Call SYSVGET 'AOASCII', 'AOEBCDIC'*/                                 01606903
   Return translate(arg(1), AOEBCDIC, AOASCII)                          01607000
                                                                        01607100
                                                                        01608000
