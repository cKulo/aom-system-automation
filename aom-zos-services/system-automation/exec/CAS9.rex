/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010205
/*%Copyright All Rights Reserved.  */                                   00010300
/*%Copyright Version 01.32  2007.09.18   11:31:32.083650 */             00010431
                                                                        00010500
/*                                                                      00010626
<help>                                                                  00010726
                                                                        00010826
   This script handles all request for the CA90 stc.                    00010926
                                                                        00011126
   Available activities                                                 00011226
      BUILD EKG                                                         00011526
      START                                                             00011728
      STOP                                                              00011828
                                                                        00011928
 mfg Kulovits / ITSOC                                                   00012028
                                                                        00012128
</help>                                                                 00012228
*/                                                                      00012328
                                                                        00012428
/*%INCLUDE AO$EXC */                                                    00012505
/*%INCLUDE AO$TRACE */                                                  00012607
/*%INCLUDE AO$ARG */                                                    00012705
                                                                        00012800
Call SYSVGET 'AOSYSID'                                                  00012925
                                                                        00013025
Parse Upper Var Arg arg1 arg2 .                                         00013118
                                                                        00013200
If arg2 = '.' Then arg2 = ''                                            00013318
activity = space(arg1 arg2)                                             00013418
                                                                        00013500
Select                                                                  00013618
/*%INCLUDE AO$HELP */                                                   00013726
   When activity = 'START' Then Do                                      00014018
      If SHARVGET("SYSTEM","AOM.Resource."Src.Exec".INFO") = 0 Then Do  00014127
         activity = 'EVENT START'                                       00014223
         End                                                            00014323
      Else Do                                                           00014423
         Keys = ""                                                      00014530
      /* If AOSYSID = "SY1" Then Keys = BuildCA90Key()*/                00014630
      /* "OPER 'S CAS9,,,EKPG,SUB=MSTR'" */                             00014730
         "OPER 'S CAS9,SUB=MSTR"Keys"'"                                 00014925
         End                                                            00015022
      End                                                               00015123
                                                                        00015223
   When activity = 'START SUCCESS' Then Do                              00015323
      RC = value("AOM.Resource."Src.Exec".Info",date('S') time())       00015423
      RC = value("AOM.Resource."Src.Exec".Status",activity)             00015523
      RC = SHARVPUT("SYSTEM","AOM.Resource.","CKPT")                    00015623
      End                                                               00015723
                                                                        00015823
   When activity = 'START FAILURE' Then Do                              00015923
      RC = value("AOM.Resource."Src.Exec".Status",activity)             00016023
      RC = SHARVPUT("SYSTEM","AOM.Resource.","CKPT")                    00016123
      RC = SHARVDEL("SYSTEM","AOM.Resource."Src.Exec".Info")            00016223
      End                                                               00016323
                                                                        00016423
   When activity = 'BUILD EKG' Then Do                                  00016526
      Call BuildCA90Key                                                 00016626
      End                                                               00016726
                                                                        00016826
   When activity = 'STOP' Then Do                                       00017726
      RC = value("AOM.Resource."Src.Exec".Status",activity)             00017826
      RC = SHARVPUT("SYSTEM","AOM.Resource.","CKPT")                    00017926
      activity = 'EVENT STOP'                                           00018026
      End                                                               00018126
                                                                        00018226
   Otherwise                                                            00018326
/*%INCLUDE AO$EVENT */                                                  00019023
   End                                                                  00022018
/*%INCLUDE AO$INFO */                                                   00022226
Return                                                                  00023018
                                                                        00024000
BuildCA90Key: Procedure expose Src.                                     00024126
                                                                        00024226
   Dsn = "CAI.CCS.PPOPTION"                                             00024331
   Mbr = "EKG"                                                          00024426
   RC = ENQUEUE('DDNAME','PPOPTION','STEP','EXCL','WAIT')               00024526
   "ALLOC DSN('"Dsn"("Mbr")') DDNAME(PPOPTION) SHR"                     00024626
   Address MVS "EXECIO * DISKR PPOPTION (STEM Line. FINIS)"             00024726
                                                                        00024826
   Queue "Current CA90 Emergency Key"                                   00024926
   Queue " "                                                            00025026
   Queue copies('-',25) "Top of data" copies('-',24)                    00025326
   Do l = 1 to Line.0                                                   00025626
      Queue Line.l                                                      00025726
      End                                                               00025826
   Queue copies('-',23) "Bottom of data" copies('-',23)                 00025926
   Call ZINFO " ", "ROUT(1) DESC(2,11,12)"                              00026026
   wtonr = RESULT                                                       00026126
                                                                        00026226
   Do Until Reply = 'OK'                                                00026326
      "WTOR 'Enter CA90 Emergency Key or ''CANCEL'''",                  00026426
           "REPLY(Reply)",                                              00026526
           "TIMEOUT(120,'CANCEL')"                                      00026626
      Call GLBVGET('REPLY')                                             00026726
      Upper Reply                                                       00026826
                                                                        00026926
      Select                                                            00027026
         When Reply = 'CANCEL' Then Do                                  00027126
            "DOM" wtonr                                                 00027226
            Call Info '++' Src.Exec 'CA90 Emergency Key not generated'  00027326
            Reply = 'OK'                                                00027426
            End                                                         00027526
                                                                        00027626
         When length(Reply) = 8 Then Do                                 00027726
            Line.0 = 4                                                  00027826
            Line.1 = "*"                                                00027926
            Line.2 = "* EKG build on" date() time()                     00028026
            Line.3 = "*"                                                00028126
            Line.4 = "EKG("Reply")"                                     00028226
                                                                        00028326
            Address MVS "EXECIO * DISKW PPOPTION (STEM Line. FINIS)"    00028426
                                                                        00028526
            Queue copies('-',25) "Top of data" copies('-',24)           00028626
            Do l = 1 to Line.0                                          00028726
               Queue Line.l                                             00028826
               End                                                      00028926
            Queue copies('-',23) "Bottom of data" copies('-',23)        00029026
                                                                        00029126
            "DOM" wtonr                                                 00029226
            Call ZINFO " ", "ROUT(1) DESC(2,11,12)"                     00029326
            wtonr = RESULT                                              00029428
            "TRAP ADD("Src.TrapId"DOM) TOD("RXTOD(time('S')+120)")",    00029828
                 "ACTION('DOM" wtonr"')"                                00029928
                                                                        00030028
            Reply = 'OK'                                                00030126
            End                                                         00030226
                                                                        00030326
         Otherwise                                                      00030426
            "WTO 'Invalid Reply: "Reply"'",                             00030526
                 "MSGID(!AOM000I)",                                     00030626
                 "ROUT(1)"                                              00030726
            Reply = 'BAD'                                               00030826
         End                                                            00030926
      End                                                               00031026
                                                                        00031126
   RC = DEQUEUE('DDNAME','PPOPTION','STEP')                             00031226
   "FREE DDNAME(PPOPTION)"                                              00031326
   Return ',KEYS='Mbr                                                   00031429
                                                                        00031526
                                                                        00031626
/*%INCLUDE AO$ERROR */                                                  00032026
                                                                        00040000
