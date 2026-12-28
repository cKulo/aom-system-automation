/* Rexx */                                                              00010002
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020002
/*%Copyright All Rights Reserved.  */                                   00030002
/*%Copyright Version 01.63  2008.12.15   12:39:49.965618 */             00030162
/*                                                                      00031002
                                                                        00032002
   Send eMails for trapped system messages.                             00032102
   To add a trap for a new message, insert the following                00032202
   statement in the "START" activity section and reinit the Exec:       00032302
                                                                        00032402
      Call SetTrap 'pattern', 'Action', 'To', 'Cc'                      00032522
                                                                        00032702
           pattern .... system message text pattern                     00032802
           Action ..... Name of Exec to be called                       00032913
           To ......... To recipient                                    00033013
           Cc ......... Cc recipient                                    00033113
                                                                        00033213
*/                                                                      00033313
                                                                        00033413
/*%INCLUDE AO$EXC */                                                    00033513
/*%INCLUDE AO$TRACE */                                                  00033613
/*%INCLUDE AO$ARG */                                                    00033713
                                                                        00033813
Call SYSVGET 'AOSYSID', 'AOTASK'                                        00033922
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00034022
                                                                        00034113
If AOTTYPE = 'WTO' Then Do                                              00035022
                                                                        00035202
   Call GLBVGET 'AOTRAP', 'AOGDATE4', 'AOTIME', 'AOUSERID', 'AOMATNUM'  00035344
   TrapSuffix = substr(AOTRAP,length(Src.Exec)+3) /*AUTOMAILNR###*/     00035534
   RC = SHARVGET("SYSTEM", "AOM.Exec."Src.Exec"."TrapSuffix".")         00035634
   Action = value("AOM.Exec."Src.Exec"."TrapSuffix".Action")            00035734
   Tt = value("AOM.Exec."Src.Exec"."TrapSuffix".Tt")                    00035834
   Cc = value("AOM.Exec."Src.Exec"."TrapSuffix".Cc")                    00035934
   Lines = value("AOM.Exec."Src.Exec"."TrapSuffix".MsgLine.0")          00036034
                                                                        00036107
   Address MVS "NEWSTACK"                                               00036544
   Queue 'Trapped by 'AOTRAP 'Match number' AOMATNUM,                   00036649
         'at 'AOGDATE4'  'AOTIME' 'AOUSERID                             00036949
   Queue ' '                                                            00037022
   Queue AOTEXT                                                         00037122
   mlwto = GLBVGET('AOTXT#')                                            00037207
   If mlwto = 1 Then Do i = 2 to AOTXT#                                 00037322
      ret = GLBVGET('AOTXT'i)                                           00037407
      Queue value('AOTXT'i)                                             00037522
      End                                                               00037622
                                                                        00037722
   If Lines > 0 Then Do                                                 00037822
      Queue ' '                                                         00037922
      Do i = 1 To Lines                                                 00038022
         Line = value("AOM.Exec."Src.Exec"."TrapSuffix".MsgLine."i)     00038134
         Interpret 'Queue "'Line'"'                                     00038222
         End                                                            00038322
      Queue ' '                                                         00038422
      End                                                               00038522
                                                                        00038622
   If action >< '' Then Interpret 'Call 'Action                         00038722
                                                                        00038805
   Call aom$smtp '',,                                                   00039022
                 Tt,,                                                   00040007
                 Cc,,                                                   00050002
                 '',,                                                   00051059
                 AOTEXT,,                                               00060004
                 'QUEUE'                                                00070022
   Address MVS "DELSTACK"                                               00080044
   Return                                                               00150022
   End                                                                  00160022
                                                                        00170002
If AOTTYPE = 'CMD',                                                     00181035
 ! AOTTYPE = 'TOD' Then Do                                              00182035
   Parse Upper Var Arg arg1 arg2 arg3 .                                 00190022
   If arg2 = '.' Then arg2 = ''                                         00200022
   activity = space(arg1 arg2)                                          00210022
                                                                        00220002
   Select                                                               00230022
   /*%INCLUDE AO$HELP */                                                00231047
      When activity = 'START' Then Do                                   00240022
         "TRAP DEL("Src.TrapId"*)"                                      00250033
                                                                        00251015
/*                                                                      00251115
    EZB6473I TCP/IP STACK FUNCTIONS INITIALIZATION COMPLETE.            00251215
*/                                                                      00251315
         "TRAP ADD("Src.TrapId"ENABLE)",                                00251433
          "WTO('EZB6473I *')",                                          00251515
          "ACTION('TRAP ENABLE("Src.Exec"NR*)')",                       00251628
          "LOG",                                                        00251715
          "ENABLE"                                                      00251815
                                                                        00252015
/*                                                                      00253015
    EZZ4201I TCP/IP TERMINATION COMPLETE FOR TCPIP                      00254015
*/                                                                      00255015
         "TRAP ADD("Src.TrapId"DISABLE)",                               00256033
          "WTO('EZZ4201I *')",                                          00257015
          "ACTION('TRAP DISABLE("Src.Exec"NR*)')",                      00257128
          "LOG",                                                        00259015
          "ENABLE"                                                      00259115
                                                                        00259215
         id = 0                                                         00260002
                                                                        00590006
/*                                                                      00590123
    Sample Test definition                                              00590223
*/                                                                      00590323
         Queue "Hi Folks"                                               00591022
         Queue " "                                                      00591122
         Queue "This is a sample text appended to the e-mail",          00591222
               "send to the specified destination."                     00591322
         Queue "You can use REXX functions such as date() or time()",   00591422
               "to build variable text elements.",                      00591522
               "Put two quotation Marks before and after the function.",00591622
               "e.g.: ""date('N')"" at ""time()""."                     00591722
         Queue " "                                                      00593422
         Call SetTrap 'IEF404I D - ENDED*',,                            00594022
                      'D',,                                             00594122
                      'eMail(KUL)',,                                    00594256
                      'SMS(KUL)'                                        00594356
                                                                        00595022
/*                                                                      00595255
   ARC0026E JOURNALING DISABLED DUE TO errortext. MIGRATION, BACKUP,    00595355
            DUMP, TAPECOPY, TAPEREPL, RECYCLE, ARECOVER, AUDIT,         00595455
            AND EXPIREBV HELD                                           00595555
*/                                                                      00595655
         Call SetTrap 'ARC0026E *',,                                    00597255
                      ,,                                                00597323
                      'eMail(ZUK)',,                                    00597455
                      'eMail(KUL,ONCALL-MVS)'                           00597560
                                                                        00597623
/*                                                                      00597755
 ARC0717I {AUTOMATIC | COMMAND} BACKUP TERMINATED PRIOR TO COMPLETION,  00597855
        {DFSMSHSM SHUTDOWN | DFSMSHSM IN EMERGENCY MODE | BACKUP HELD | 00597955
        AUTOBACKUP HELD | QUIESCE TIME REACHED | BACKUP DISABLED}       00598055
                                                                        00599055
 ARC0717I AUTOMATIC BACKUP TERMINATED PRIOR TO                          00600055
 ARC0717I (CONT.) COMPLETION, AUTOBACKUP HELD                           00601055
 ARC0721I AUTOMATIC BACKUP ENDING                                       00602055
*/                                                                      00603055
         Queue "Hi Folks"                                               00603155
         Queue " "                                                      00603255
         Queue "DFSMShsm could not end its Automatic BACKUP",           00603355
               "within the specified processing window."                00603455
         Queue "Message ARC0717I was issued on",                        00603555
               """date('N')"" at ""time()""."                           00603655
         Queue " "                                                      00603755
         Queue "Please take preventive actions."                        00603855
         Queue " "                                                      00603955
         Call SetTrap 'ARC0717I AUTOMATIC *',,                          00604055
                      ,,                                                00604155
                      'eMail(ZUK, SED)',,                               00604255
                      'eMail(KUL,ONCALL-MVS)'                           00604360
                                                                        00604455
/*                                                                      00604555
   ARC0909E (MCDS CONTROL | BCDS CONTROL | OCDS CONTROL | JOURNAL)      00604655
            DATA SET IS ABOUT percent% FULL                             00604755
*/                                                                      00604855
         Call SetTrap 'ARC0909E *',,                                    00604955
                      ,,                                                00605055
                      'eMail(ZUK)',,                                    00605155
                      'eMail(KUL,ONCALL-MVS)'                           00605260
                                                                        00605355
/*                                                                      00605455
 CBR3750I Message from library ATLB: OP0124 Stacked volume 211811 is    00605555
 unavailable with a reason code of 106.                                 00605655
 CBR3750I Message from library MVTSB: OP0017 Load / unload failure on   00605755
 device 941. Empty the feed slot..                                      00605855
 ...                                                                    00605955
*/                                                                      00606055
         Call SetTrap 'CBR3750I Message from library *.: OP*',,,        00606155
                                     'eMail(KUL,ONCALL-MVS,ZUK)'        00606260
/*       Call SetTrap 'CBR3750I *',, 'eMail(KUL)'*/                     00606355
                                                                        00606455
/*                                                                      00606555
 CBR4099I Library MVTSB permanent I/O Error.                            00606655
*/                                                                      00606755
         Call SetTrap 'CBR4099I *',, 'eMail(KUL,ONCALL-MVS)'            00606860
                                                                        00606955
/*                                                                      00607055
 CBR4195I LACS retry possible for job DFHSM:                            00607155
 IEE763I NAME= CBRLLACS CODE= 140376                                    00607255
 CBR4000I LACS WAIT permanent error for drive 0941.                     00607355
 CBR4118I Library ATLB drive no longer available.                       00607455
 IEE764I END OF CBR4195I   RELATED MESSAGES                             00607555
 30 CBR4196D Job DFHSM, drive 0941, error code 140376. Reply 'R' to retr00607655
 or 'C' to cancel.                                                      00607755
*/                                                                      00607855
         Call SetTrap 'CBR4000I *',, 'eMail(KUL,ONCALL-MVS)'            00607960
         Call SetTrap 'CBR4118I *',, 'eMail(KUL,ONCALL-MVS)'            00608060
                                                                        00608155
/*                                                                      00608255
 CBR3756I Library ATLB has returned to the automated operational state. 00608355
*/                                                                      00608455
         Call SetTrap 'CBR3756I *',, 'eMail(KUL,ONCALL-MVS)'            00608560
                                                                        00608655
/*                                                                      00608755
 CBR3777I Volume 308180 now accessible in library ATLB.                 00608855
*/                                                                      00608955
         Call SetTrap 'CBR3777I *',, 'eMail(KUL,ONCALL-MVS)'            00609060
                                                                        00609155
/*                                                                      00609255
 CBR3752I Device 0941 in library ATLB is now available.                 00609355
*/                                                                      00609455
         Call SetTrap 'CBR3752I *',, 'eMail(KUL,ONCALL-MVS)'            00609560
                                                                        00609655
/*                                                                      00609755
 CBR3759E Library MVTSB safety enclosure interlock open.                00609855
*/                                                                      00609955
         Call SetTrap 'CBR3759I *',, 'eMail(KUL,ONCALL-MVS)'            00610060
                                                                        00610155
/*                                                                      00610255
 CBR3757E Library ATLB in paused operational state.                     00610355
*/                                                                      00610455
         Call SetTrap 'CBR3757E *',, 'eMail(KUL,ONCALL-MVS)'            00610560
                                                                        00610655
/*                                                                      00611055
 CSV210I LIBRARY LOOKASIDE REFRESHED                                    00620022
*/                                                                      00630022
         Call SetTrap 'CSV210I *',, 'eMail(KUL)'                        00640022
/*                                                                      00641022
+DFHAC2015 2008/10/26 03:00:02 CICSE5 Console INTERNAL has not been     00642061
defined to CICS. Input is ignored.                                      00642161
*/                                                                      00643022
         Call SetTrap 'DFHAC2015 *',,                                   00644061
                      , 'eMail(KUL,ONCALL_MVS)'                         00644161
         Call SetTrap '+DFHAC2015 *',,                                  00644261
                      , 'eMail(KUL,ONCALL_MVS)'                         00644361
/*                                                                      00644461
 ICH408I USER(   ) GROUP(   ) NAME(   )                                 00644561
   LOGON/JOB INITIATION - REVOKED USER ACCESS ATTEMPT                   00644661
*/                                                                      00644761
         Call SetTrap 'ICH408I * REVOKED USER ACCESS ATTEMPT',,         00644861
                      , 'eMail(KUL)'                                    00644961
/*                                                                      00645061
 *IAT1016 SPOOL PARTITION JES3PART HAS LESS THAN 10% SPACE REMAINING.   00645162
          SYSOUT BUFFER PROCESSING SUSPENDED                            00645262
 *IAT1017 SPOOL PARTITION JES3PART HAS LESS THAN 20% SPACE REMAINING.   00645362
          JOB SELECTION HAS BEEN SUSPENDED                              00645462
*/                                                                      00645661
         Call SetTrap 'IAT1016 *',,                                     00645762
                      , 'eMail(KUL,ONCALL-MVS)'                         00645861
         Call SetTrap 'IAT1017 *',,                                     00645962
                      , 'eMail(KUL,ONCALL-MVS)'                         00646062
/*                                                                      00646162
 IAT4801 JOB CA07LOGP (JOB05088) EXPRESS CANCELED BY INTERPRETER DSP    00646262
         Call SetTrap '?.IAT4801 *',,                                   00646362
                      , 'eMail(KUL)'                                    00646462
         Call SetTrap 'IAT4801 *',,                                     00646562
                      , 'eMail(KUL)'                                    00646662
*/                                                                      00646762
/*                                                                      00646862
 IEA480E 1000,SCU,SERVICE ALERT,MT=3990-6,SER=0503-00529,REFCODE=       00646962
 1472-0000-0000                                                         00647062
*/                                                                      00647162
         Call SetTrap 'IEA480E*',, 'eMail(KUL,ONCALL-MVS)'              00647262
/*                                                                      00647362
 IEE391A SMF ENTER DUMP FOR DATA SET                                    00647462
 IEE366I NO SMF DATA SETS AVAILABLE -- DATA BEING BUFFERED TIME = hh.mm.00647562
 IEE979W SMF DATA LOST - NO BUFFER SPACE AVAILABLE TIME=hh.mm.ss        00647662
 IEE986E SMF HAS USED nn% OF AVAILABLE BUFFER SPACE                     00647762
*/                                                                      00647862
         Call SetTrap 'IEE391*', 'DSMF', 'eMail(KUL)'                   00647962
         Call SetTrap 'IEE366I *',, 'eMail(KUL,ONCALL-MVS)',            00648062
                                    'SMS(ONCALL-MVS)'                   00648162
         Call SetTrap 'IEE979W *',, 'eMail(KUL,ONCALL-MVS)',            00648262
                                    'SMS(ONCALL-MVS)'                   00648362
         Call SetTrap 'IEE986E *',, 'eMail(KUL,ONCALL-MVS)',            00648462
                                    'SMS(ONCALL-MVS)'                   00648562
/*                                                                      00648662
 IEE501I CONSOLE CONSCB10 FAILED, REASON=IOER  .  ALL ALTERNATES        00648762
         UNAVAILABLE, CONSOLE IS NOT SWITCHED                           00648862
*/                                                                      00648962
         Call SetTrap 'IEE501I *',, 'eMail(KUL,ONCALL-MVS)'             00649062
/*                                                                      00649162
 IEF453I OPLOGAC - JOB FAILED - JCL ERROR - TIME=01.05.06               00649262
*/                                                                      00649362
         Call SetTrap 'IEF453I OPLOGAC *',, 'eMail(KUL,ONCALL-MVS),',   00649462
                                            'SMS(KUL)'                  00649562
/*                                                                      00649662
 *08 IGD070D SMS COMMUNICATION ERROR, REPLY 'U' TO RETRY, 'C' TO CANCEL,00649762
   'S' TO SUSPEND, 'T' TO TERMINATE                                     00649862
*/                                                                      00649962
         Call SetTrap '## IGD070D *',, 'eMail(KUL,ONCALL-MVS),',        00650062
                                       'SMS(KUL)'                       00650162
/*                                                                      00650262
 IOS000I 097B,**,SIM,**,**06,,**,,                                      00650362
*/                                                                      00650462
/*       Call SetTrap 'IOS000I *',, 'eMail(KUL)'*/                      00650562
/*                                                                      00650662
 IOS451I 097B, BOXED, NO ONLINE OPERATIONAL PATHS                       00650762
*/                                                                      00650862
         Call SetTrap 'IOS451I *',, 'eMail(KUL,ONCALL-MVS)'             00650962
/*                                                                      00651062
 IOS581E LINK FAILED REPORTING CHPID=96 ...                             00651162
*/                                                                      00651262
         Call SetTrap 'IOS581E *',, 'eMail(KUL,ONCALL-MVS)'             00651362
                                                                        00651462
/*                                                                      00651562
 IST105I S1305 NODE NOW INACTIVE                                        00652022
 IST105I P13051 NODE NOW INACTIVE                                       00652122
         Call SetTrap 'IST105I S1305 *',, 'eMail(KUL)'                  00654022
         Call SetTrap 'IST105I S1320 *',, 'eMail(KUL)'                  00654122
         Call SetTrap 'IST105I S1328 *',, 'eMail(KUL)'                  00654222
*/                                                                      00654360
                                                                        00655022
                                                                        00655122
/*                                                                      00656022
 LOD1050 * PROSMS NOT LICENSED ON CPU(110153) TYPE(9672) MODEL(73) *    00657022
 LOD1054 * PRODUCT PROSMS HAS EXPIRED AND IS NOT FUNCTIONAL *           00658022
*/                                                                      00659022
         Call SetTrap 'LOD1050 *',, 'eMail(KUL,ONCALL-MVS)'             00659160
         Call SetTrap 'LOD1054 *',, 'eMail(KUL,ONCALL-MVS)'             00659260
                                                                        00659822
/*                                                                      00659938
 KAO04006 The START for Resource CA11 has either timed out or ended     00660038
          unsuccessfully. (KAORREQ5)                                    00660138
*/                                                                      00660238
         Call SetTrap 'KAO04006 *',, 'eMail(KUL,ONCALL-MVS)'            00660360
                                                                        00660538
/*                                                                      00660639
 KAO02013 Request STOP ignored. Resource TIVSMCLS is unrecoverable and  00660739
          must be reset. (KAORRCFF)                                     00660839
*/                                                                      00661139
         Call SetTrap 'KAO02013 *',, 'eMail(KUL,ONCALL-MVS)'            00661260
                                                                        00661348
/*                                                                      00661450
 *NZZZ02 ** WARNING ** SOLVE FEATURE(S) DUE TO EXPIRE. SEE LOG FOR      00661550
                       DETAILS.                                         00661650
  N04E02 SOLVE FEATURE(S) DUE TO EXPIRE. SEE LOG FOR DETAILS.           00661750
*/                                                                      00661850
         Call SetTrap '*.NZZZ02 *',, 'eMail(KUL)'                       00661951
         Call SetTrap 'N04E02 *',, 'eMail(KUL)'                         00662050
                                                                        00662150
         If active('TCPIP') Then                                        00662250
         "TRAP ENABLE("Src.TrapId"NR*)"                                 00662350
                                                                        00662450
         End                                                            00663050
                                                                        00670022
      When activity = 'ENABLE' Then Do                                  00680022
         "TRAP ENABLE("Src.TrapId"NR*)"                                 00690033
         End                                                            00700022
                                                                        00710022
      When activity = 'DISABLE' Then Do                                 00720022
         "TRAP DISABLE("Src.TrapId"NR*)"                                00730033
         End                                                            00740022
                                                                        00750022
      When activity = 'STOP' Then Do                                    00760022
         "TRAP DEL("Src.TrapId"*)"                                      00770033
         End                                                            00771022
                                                                        00772022
      Otherwise                                                         00773022
         Call INFO "Exec" Src.Exec "does not support activity" activity 00774022
      End                                                               00775022
   End                                                                  00776022
                                                                        00777022
If Src.Mode = 'COMMAND' Then Do                                         00777247
/*%INCLUDE AO$INFO */                                                   00777347
   End                                                                  00777447
Return                                                                  00778022
                                                                        00779022
/* Returns an unique TRAP Identifier */                                 00780022
                                                                        00790022
SetTrap:                                                                00800022
                                                                        00810022
   Parse Arg MsgText, Act, To, Copy                                     00820022
                                                                        00830022
   TrapSuffix = value('id',id+1)                                        00830234
                                                                        00830322
   RC = value('AOM.Exec.'Src.Exec'.'TrapSuffix'.Action', Act)           00830434
   RC = value('AOM.Exec.'Src.Exec'.'TrapSuffix'.Tt', To)                00830634
   RC = value('AOM.Exec.'Src.Exec'.'TrapSuffix'.Cc', Copy)              00830734
   RC = value('AOM.Exec.'Src.Exec'.'TrapSuffix'.MsgLine.0', queued())   00830834
   Do i = 1 To queued()                                                 00830922
      parse pull Line                                                   00831022
      RC = value('AOM.Exec.'Src.Exec'.'TrapSuffix'.MsgLine.'i, Line)    00831134
      End                                                               00831222
   RC = SHARVPUT("SYSTEM", "AOM.Exec."Src.Exec"."TrapSuffix".")         00831334
                                                                        00832022
   "TRAP ADD("Src.TrapId"NR"TrapSuffix")",                              00840034
              "WTO('"MsgText"')",                                       00841022
              "SYSID("AOSYSID")",                                       00842022
              "DISABLE AOTRAP LOG",                                     00843022
              "ACTION('EX "Src.Exec"')"                                 00844022
   Return                                                               00845022
                                                                        00846022
                                                                        00850022
/*%INCLUDE AO$ERROR */                                                  00860022
                                                                        00870022
