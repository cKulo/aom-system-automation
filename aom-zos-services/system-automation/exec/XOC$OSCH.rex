/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Define and process TRAP that is triggered by OMEGAMON for            00033000
   CICS exception messages.                                             00034000
                                                                        00035000
   Exception:  OSCH Maximum contiguous free area (OSCOR) = 1720K        00036001
                                                                        00037000
   Activities: ADD                                                      00038000
               ENABLE                                                   00039000
               DISABLE                                                  00040000
               DELETE                                                   00050000
               SHOW                                                     00060001
*/                                                                      00070000
                                                                        00080000
/*%INCLUDE AO$EXC */                                                    00090000
/*%INCLUDE AO$TRACE */                                                  00100000
                                                                        00110000
Call SYSVGET 'AOSYSID', 'AOSUBSYS'                                      00120009
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00121011
                                                                        00122000
If AOTTYPE = 'CMD',                                                     00123011
 ! AOTTYPE = 'TOD' Then Do                                              00123111
   /*%INCLUDE AO$ARG */                                                 00124000
   Parse Upper Var Arg arg1 arg2 .                                      00125009
                                                                        00126000
   If arg2 = '.' Then arg2 = ''                                         00127009
   activity = space(arg1 arg2)                                          00128009
                                                                        00129000
   Select                                                               00130009
      When abbrev('ADD',activity) Then Do                               00140009
         "TRAP DEL(XOC$OSCH*)"                                          00150001
         "TRAP ADD(XOC$OSCH)",                                          00160001
              "XOC('+ OSCH *')",                                        00170001
              "ACTION('EX XOC$OSCH')",                                  00180002
              "ENABLE"                                                  00190000
         End                                                            00200009
      When abbrev('DISABLE',activity,2) Then Do                         00210009
         "TRAP DISABLE(XOC$OSCH*)"                                      00220001
         End                                                            00230009
      When abbrev('DELETE',activity,2) Then Do                          00240009
         "TRAP DEL(XOC$OSCH*)"                                          00250001
         End                                                            00260009
      When abbrev('ENABLE',activity) Then Do                            00270009
         "TRAP ENABLE(XOC$OSCH*)"                                       00280001
         End                                                            00290009
      When abbrev('SHOW',activity) Then Do                              00300009
         "SHOW TRAPS(XOC$OSCH*)"                                        00310001
         End                                                            00320009
      Otherwise                                                         00330009
/*%INCLUDE AO$EVENT */                                                  00340010
      End                                                               00350009
   End                                                                  00360009
                                                                        00370000
If AOTTYPE = 'XOC' Then Do                                              00380011
   Call GLBVGET 'AOXANSID', 'AOJNAME'                                   00390009
   "AFADDR "AOXANSID                                                    00400003
   " TASK RUNNING"                                                      00400307
   "AFADDR "                                                            00400507
                                                                        00400607
   Call GLBVGET 'LINE#'                                                 00400709
   Do l = 1 to line# by 1                                               00400809
      Call GLBVGET 'LINE'l, 'NOTRUNC'                                   00400909
      Say value("LINE"l)                                                00401009
      End                                                               00401109
                                                                        00402007
   Call INFO "Exception OSCH on "AOXANSID                               00410009
   End                                                                  00420009
                                                                        00430000
Return                                                                  00440009
                                                                        00450000
/*%INCLUDE AO$ERROR */                                                  00460000
                                                                        00470000
