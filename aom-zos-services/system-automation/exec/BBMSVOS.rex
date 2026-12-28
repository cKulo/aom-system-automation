/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00020100
/*                                                                      00020206
<help>                                                                  00020306
                                                                        00020406
BBMSVOS                                                                 00020507
                                                                        00020606
Introduction                                                            00020706
                                                                        00020806
   This started task performs a variety of functions for certain BMC    00020906
   Mainview SRM products; eg:  dynamic install of StopX37/II.           00021006
   StopX37/II functions provide enhancements to MVS space management,   00021106
   reducing the incidence of space-related processing problems. The     00021206
   StopX37/II functions operate at the system level to intercept abend  00021306
   conditions or standard violations, thus providing services without   00021406
   any JCL changes.                                                     00021506
                                                                        00021606
Available activities                                                    00021708
                                                                        00021806
   START                                                                00021906
   STOP                                                                 00022006
   INFO                                                                 00022106
                                                                        00022206
 Kulovits/ITSOC                                                         00022309
                                                                        00022406
</help>                                                                 00022506
*/                                                                      00022606
/*%INCLUDE AO$EXC */                                                    00022706
/*%INCLUDE AO$TRACE */                                                  00022806
/*%INCLUDE AO$ARG */                                                    00022906
                                                                        00023006
Parse Upper Var Arg arg1 arg2 .                                         00023106
                                                                        00023206
If arg2 = '.' Then arg2 = ''                                            00023306
activity = space(arg1 arg2)                                             00023406
                                                                        00023506
Call SYSVGET 'AOSYSID'                                                  00023606
                                                                        00023706
Select                                                                  00024003
/*%INCLUDE AO$HELP */                                                   00024106
   When activity = 'START' Then Do                                      00025003
      "OPER 'S BBMSVOS'"                                                00026107
      End                                                               00026203
                                                                        00026300
   When activity = 'STOP' Then Do                                       00028303
      "OPER 'P "jobstep('BBMSVOS')"'"                                   00029007
      End                                                               00030503
                                                                        00030603
   When activity = 'STOP old' Then Do                                   00030706
   /* 22 SVO0623I  REPLY 'FORCE' TO CONTINUE SHUTDOWN OF THE PRODUCT    00030806
         SVO0620I RESOLVE SRM/ALLOC - 5.1.1 HAS BEEN STOPPED ON ETIS    00030906
         SVO0620I SVOS COMPONENT REL 5.1.1 HAS BEEN STOPPED ON ETIS */  00031006
                                                                        00031106
      "WAIT WTO('* SVO0623I *',",                                       00031206
               "'SVO0620I *')",                                         00031306
           "AFTER('OPER ''P "jobstep('BBMSVOS')"''')",                  00031407
           "SYSID('"aosysid"')",                                        00031506
           "SECONDS(120)"                                               00031606
      RC=GLBVGET('AOCASE')                                              00031706
      Select                                                            00031806
         When AOCASE=1 Then Do                                          00031906
            replyid = repid("SVOS")                                     00032006
            If replyid <> '' Then "OPER 'R "replyid",FORCE'"            00032106
               Return 0                                                 00032206
            End                                                         00032306
         When AOCASE=11 Then Do   /* time out */                        00032406
            Call INFO "Exec" Src.Exec ": WAIT WTO has timed out"        00032506
            End                                                         00032606
         Otherwise Nop                                                  00032706
         End                                                            00032806
      End                                                               00032906
                                                                        00033006
   When activity = 'INFO' Then Do                                       00033106
      "OPER 'F BBMSVOS,STATUS'"                                         00033207
      End                                                               00033306
                                                                        00033406
   Otherwise                                                            00033506
/*%INCLUDE AO$EVENT */                                                  00033606
   End                                                                  00033706
                                                                        00033806
/*%INCLUDE AO$INFO */                                                   00033906
Return                                                                  00034006
                                                                        00034106
                                                                        00034206
/*%INCLUDE AO$ERROR */                                                  00034306
                                                                        00035006
