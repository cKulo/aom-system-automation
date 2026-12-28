/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
                                                                        00010300
/*%INCLUDE AO$EXC */                                                    00010400
/*%INCLUDE AO$TRACE */                                                  00010500
/*%INCLUDE AO$ARG */                                                    00010600
                                                                        00010700
Parse Upper Var Arg arg1 arg2 .                                         00010805
                                                                        00010900
If arg2 = '.' Then arg2 = ''                                            00011005
activity = space(arg1 arg2)                                             00011105
                                                                        00011200
Call SYSVGET 'AOSYSID'                                                  00011305
                                                                        00011401
Select                                                                  00011505
   When activity = 'START' Then Do                                      00011605
      End                                                               00011805
                                                                        00011900
   When activity = 'STOP' Then Do                                       00018005
/*                                                                      00018100
90 IXC371D CONFIRM REQUEST TO VARY SYSTEM SY3 OFFLINE. REPLY SYSNAME=SY300018200
TO REMOVE SY3 OR C TO CANCEL.                                           00018300
*/                                                                      00018400
      RC = SHARVGET("SYSTEM", "AOM.System.")                            00018508
/*    If value("AOM.System.AOSYSID.Status") = "IN SHUTDOWN" Then Do*/   00018705
         "WAIT WTO('##REPID IXC371D * SYSTEM "AOSYSID" OFFLINE. * ')",  00019502
              "AFTER('OPER ''V XCF,"AOSYSID",OFFLINE''')",              00020002
              "SYSID('"aosysid"')",                                     00030002
              "SECONDS(20)"                                             00030102
         RC=GLBVGET('AOCASE')                                           00030305
         Select                                                         00030405
            When AOCASE=1 Then Do                                       00030505
               Call GLBVGET 'REPID'                                     00030906
               Call ZREPLY REPID, 'SYSNAME='AOSYSID, 30                 00031006
               End                                                      00031205
            When AOCASE=11 Then Do   /* time out */                     00031305
               Call INFO "Exec" Src.Exec ": WAIT WTO has timed out"     00031405
               End                                                      00031505
            Otherwise Nop                                               00031605
            End                                                         00031705
/*       End                                                            00031805
      Else Do                                                           00031905
         Call INFO "Exec" Src.Exec ": System has Status >",             00032005
              AOM.System.AOSYSID.Status"<, Command ignored !"           00032103
         End*/                                                          00032205
      End                                                               00032305
                                                                        00032400
   Otherwise                                                            00032505
/*%INCLUDE AO$EVENT */                                                  00032607
   End                                                                  00032705
Return                                                                  00032805
                                                                        00032900
/*%INCLUDE AO$ERROR */                                                  00033000
                                                                        00034000
