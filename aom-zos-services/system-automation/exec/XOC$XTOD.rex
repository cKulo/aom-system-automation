/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00030101
                                                                        00039300
   Define and process TRAP that is triggered by OMEGAMON for            00060001
   CICS exception messages.                                             00070001
                                                                        00070101
   Exception:  XTOD  CICS clock not updated                             00071001
                                                                        00071101
   Activities: ADD                                                      00071201
               ENABLE                                                   00072001
               DISABLE                                                  00073001
               DELETE                                                   00074001
               SHOW                                                     00080003
*/                                                                      00090000
                                                                        00100000
/*%INCLUDE AO$EXC */                                                    00110000
/*%INCLUDE AO$TRACE */                                                  00120000
                                                                        00120101
Call SYSVGET 'AOSYSID', 'AOSUBSYS'                                      00121007
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00122007
                                                                        00123001
If AOTTYPE = 'CMD',                                                     00124009
 ! AOTTYPE = 'TOD' Then Do                                              00125009
   /*%INCLUDE AO$ARG */                                                 00214001
   Parse Upper Var Arg arg1 arg2 .                                      00216007
                                                                        00217001
   If arg2 = '.' Then arg2 = ''                                         00218007
   activity = space(arg1 arg2)                                          00219007
                                                                        00220001
   Select                                                               00230007
      When abbrev('ADD',activity) Then Do                               00240007
         "TRAP DEL(XOC$XTOD*)"                                          00290001
         "TRAP ADD(XOC$XTOD)",                                          00300001
              "XOC('+ XTOD *')",                                        00310001
              "ACTION('EX XOC$XTOD')",                                  00340002
              "ENABLE"                                                  00360001
         End                                                            00640007
      When abbrev('DISABLE',activity,2) Then Do                         00648007
         "TRAP DISABLE(XOC$XTOD*)"                                      00649001
         End                                                            00649107
      When abbrev('DELETE',activity,2) Then Do                          00660007
         "TRAP DEL(XOC$XTOD*)"                                          00670001
         End                                                            00680007
      When abbrev('ENABLE',activity) Then Do                            00681007
         "TRAP ENABLE(XOC$XTOD*)"                                       00682001
         End                                                            00683007
      When abbrev('SHOW',activity) Then Do                              00684007
         aoendcc = 20                                                   00684106
         RC = GLBVPUT 'AOENDCC'                                         00684207
         "SHOW TRAPS(XOC$XTOD*)"                                        00685001
         End                                                            00686007
      Otherwise                                                         00700007
/*%INCLUDE AO$EVENT */                                                  00710008
      End                                                               00720007
   End                                                                  00721007
                                                                        00730000
If AOTTYPE = 'XOC' Then Do                                              00731009
   Call GLBVGET 'AOXANSID', 'AOJNAME'                                   00731107
   "AFADDR "AOXANSID                                                    00731204
   Call INFO "XTOD on CICS system "AOXANSID" Task=???? Number=????"     00731307
   End                                                                  00732007
                                                                        00733001
Return                                                                  00740007
                                                                        00750000
/*%INCLUDE AO$ERROR */                                                  01080000
                                                                        01090000
