/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Define and process TRAP that is triggered by OMEGAMON for            00033000
   CICS exception messages.                                             00034000
                                                                        00035000
   Exception:  AMXT  CICS clock not updated                             00036000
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
Call SYSVGET 'AOSYSID', 'AOSUBSYS'                                      00120005
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00121005
                                                                        00122000
If AOTTYPE = 'CMD',                                                     00123007
 ! AOTTYPE = 'TOD' Then Do                                              00123107
   /*%INCLUDE AO$ARG */                                                 00124000
   Parse Upper Var Arg arg1 arg2 .                                      00125005
                                                                        00126000
   If arg2 = '.' Then arg2 = ''                                         00127005
   activity = space(arg1 arg2)                                          00128005
                                                                        00129000
   Select                                                               00130005
      When abbrev('ADD',activity) Then Do                               00140005
         "TRAP DEL(XOC$AMXT*)"                                          00150000
         "TRAP ADD(XOC$AMXT)",                                          00160000
              "XOC('+ AMXT *')",                                        00170000
              "ACTION('EX XOC$AMXT')",                                  00180002
              "ENABLE"                                                  00190000
         End                                                            00200005
      When abbrev('DISABLE',activity,2) Then Do                         00210005
         "TRAP DISABLE(XOC$AMXT*)"                                      00220000
         End                                                            00230005
      When abbrev('DELETE',activity,2) Then Do                          00240005
         "TRAP DEL(XOC$AMXT*)"                                          00250000
         End                                                            00260005
      When abbrev('ENABLE',activity) Then Do                            00270005
         "TRAP ENABLE(XOC$AMXT*)"                                       00280000
         End                                                            00290005
      When abbrev('SHOW',activity) Then Do                              00300005
         "SHOW TRAPS(XOC$AMXT*)"                                        00310000
         End                                                            00320005
      Otherwise                                                         00330005
/*%INCLUDE AO$EVENT */                                                  00340006
      End                                                               00350005
   End                                                                  00360005
                                                                        00370000
If AOTTYPE = 'XOC' Then Do                                              00380007
   Call GLBVGET 'AOXANSID', 'AOJNAME'                                   00390005
   "AFADDR "AOXANSID                                                    00400003
   Call INFO "AMXT on CICS system "AOXANSID                             00410005
   End                                                                  00420005
                                                                        00430000
Return                                                                  00440005
                                                                        00450000
/*%INCLUDE AO$ERROR */                                                  00460000
                                                                        00470000
