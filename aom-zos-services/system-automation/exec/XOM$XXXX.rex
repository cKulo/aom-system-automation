/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Define and process TRAP that is triggered by OMEGAMON for            00033000
   MVS exception messages.                                              00034000
                                                                        00035000
   Exception:  any                                                      00036000
                                                                        00037000
   Activities: ADD                                                      00038000
               ENABLE                                                   00039000
               DISABLE                                                  00040000
               DELETE                                                   00050000
               SHOW                                                     00060000
*/                                                                      00070000
                                                                        00080000
/*%INCLUDE AO$EXC */                                                    00090000
/*%INCLUDE AO$TRACE */                                                  00100000
                                                                        00110000
Call SYSVGET 'AOSYSID', 'AOSUBSYS'                                      00120004
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00121004
                                                                        00122000
If AOTTYPE = 'CMD',                                                     00122106
 ! AOTTYPE = 'TOD' Then Do                                              00122206
   /*%INCLUDE AO$ARG */                                                 00124000
   Parse Upper Var Arg arg1 arg2 .                                      00125004
                                                                        00126000
   If arg2 = '.' Then arg2 = ''                                         00127004
   activity = space(arg1 arg2)                                          00128004
                                                                        00129000
   Select                                                               00130004
      When abbrev('ADD',activity) Then Do                               00140004
         "TRAP DEL(XOM$XXXX*)"                                          00150000
         "TRAP ADD(XOM$XXXX)",                                          00160000
              "XOM('+ *')",                                             00170000
              "ACTION('EX XOM$XXXX')",                                  00180000
              "ENABLE"                                                  00190000
         End                                                            00200004
      When abbrev('DISABLE',activity,2) Then Do                         00210004
         "TRAP DISABLE(XOM$XXXX*)"                                      00220000
         End                                                            00230004
      When abbrev('DELETE',activity,2) Then Do                          00240004
         "TRAP DEL(XOM$XXXX*)"                                          00250000
         End                                                            00260004
      When abbrev('ENABLE',activity) Then Do                            00270004
         "TRAP ENABLE(XOM$XXXX*)"                                       00280000
         End                                                            00290004
      When abbrev('SHOW',activity) Then Do                              00300004
         "SHOW TRAPS(XOM$XXXX*)"                                        00310000
         End                                                            00320004
      Otherwise                                                         00330004
/*%INCLUDE AO$EVENT */                                                  00340005
      End                                                               00350004
   End                                                                  00360004
                                                                        00370000
If AOTTYPE = 'XOM' Then Do                                              00380006
   Call GLBVGET 'AOXANSID', 'AOJNAME'                                   00390004
   "AFADDR "AOXANSID                                                    00400000
/* "LEXSY" */                                                           00400102
   "AFADDR "                                                            00400200
                                                                        00400300
/* Call GLBVGET 'LINE#'                                                 00400404
   Do l = 1 to line# by 1                                               00400504
      Call GLBVGET 'LINE'l, 'NOTRUNC'                                   00400604
      Say value("LINE"l)                                                00400704
      End */                                                            00400804
                                                                        00400900
/* Call INFO "Exception xxxx on "AOXANSID */                            00401004
   End                                                                  00402004
                                                                        00403000
Return                                                                  00404004
                                                                        00405000
/*%INCLUDE AO$ERROR */                                                  00406000
                                                                        00407000
