/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00040000
<help>                                                                  00050000
                                                                        00060000
   Manage System Logger ....                                            00070000
                                                                        00080000
      D LOGGER,STATUS                                                   00090000
               CONNECTION                                               00100000
               LOGSTREAM                                                00110000
               STRUCTURE                                                00120000
                                                                        00130000
D LOGGER                                                                00140000
   [,STATUS | ST ]                                                      00150000
   [,Connection[,LSName=logstreamname[[,Jobname=mvsjobname][,SUMM  ]]]] 00160000
                                                           [,Detail]    00170000
             |,Jobname=mvsjobname[[,LSNAME|,LSN=logstreamname][,SUMM] ] 00180000
                                                              [,Detail] 00190000
                    |,SYSPLEX[,LSName=logstreamname]                    00200000
                    |,DASDONLY                                          00210000
   [,Logstream[,LSName=logstreamname][,STRNAME|,STRN=structurename]]    00220000
                                           |,DASDONLY                   00230000
   [,STRUCTURE|,STR[,STRNAME|STRN=structurename]]                       00240000
                                                                        00250000
   Available activities                                                 00260001
                                                                        00270000
      START                                                             00280000
      ENABLE                                                            00290000
      DISABLE                                                           00300000
      STOP                                                              00310000
                                                                        00320000
 mfg Kulovits/ITSOC                                                     00330002
                                                                        00340000
</help>                                                                 00350000
*/                                                                      00360000
                                                                        00370000
/*%INCLUDE AO$EXC */                                                    00380000
/*%INCLUDE AO$TRACE */                                                  00390000
/*%INCLUDE AO$ARG */                                                    00400000
                                                                        00410000
Call SYSVGET 'AOSYSID', 'AOTASK', 'AOSUBSYS'                            00420000
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOCONNM'                             00430000
                                                                        00440000
If AOTTYPE = 'WTO' Then Do                                              00450000
   Return                                                               00460000
   End                                                                  00470000
                                                                        00480000
If AOTTYPE = 'CMD' ! AOTTYPE = 'TOD' Then Do                            00490000
   Parse Upper Var Arg arg1 arg2 .                                      00500000
   Parse Var Arg . . arg3                                               00510000
   If arg2 = '.' Then arg2 = ''                                         00520000
   activity = space(arg1 arg2)                                          00530000
                                                                        00540000
   Select                                                               00550000
/*%INCLUDE AO$HELP */                                                   00560000
                                                                        00570000
      When activity = 'START' Then Do                                   00580000
         End                                                            00590000
                                                                        00600000
      When activity = 'ENABLE' Then Do                                  00610000
         "TRAP ENABLE("Src.Trapid"0*)"                                  00620000
         End                                                            00630000
                                                                        00640000
      When activity = 'DISABLE' Then Do                                 00650000
         "TRAP DISABLE("Src.Trapid"0*)"                                 00660000
         End                                                            00670000
                                                                        00680000
                                                                        00690000
      When activity = 'STOP' Then Do                                    00700000
         "TRAP DEL("Src.Trapid"*)"                                      00710000
         End                                                            00720000
                                                                        00730000
      Otherwise                                                         00740000
         Queue "Exec" Src.Exec "does not support activity" activity     00750000
      End                                                               00760000
   End                                                                  00770000
                                                                        00780000
/*%INCLUDE AO$INFO */                                                   00790000
Return                                                                  00800000
                                                                        00810000
                                                                        00820000
                                                                        00830000
                                                                        00840000
/*%INCLUDE AO$ERROR */                                                  00850000
                                                                        00860000
