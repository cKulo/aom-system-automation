/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.64  2008.04.24   11:15:28.428257 */             00031063
/*                                                                      00040000
                                                                        00050000
     POVISEL:                                                           00060000
                                                                        00070000
     Setup a POVI environment and supply support for                    00080036
     application specific security logon.                               00081036
                                                                        00090000
     Input:                                                             00100000
       arg1:     environment name (optional)                            00110000
       arg2:     appl name        (optional)                            00120000
       arg3:     option on the AF Logon stmt                            00130038
                    and/or                                              00130138
                 APPLID(applid)     APPLID of POVI application          00130238
                 RECONNECT(Y/N)     reuse existing environment          00130338
                                                                        00131036
            If arg1 & arg2 specified, full logon                        00140036
            If only arg1 - assumes already logged on                    00150036
            If only arg2 - full logon, autoname                         00160036
                                                                        00170000
     Return Code:                                                       00180014
       0      session was created                                       00190000
       4      session was already active                                00200000
       8      Unable to logon to appl                                   00210000
      12      Unable to logon to AFGATE                                 00220000
                                                                        00230000
                                                                        00231041
     The following Rexx shared variables are used:                      00240041
                                                                        00240141
        AOM.ENV.AFGATE.Applid                                           00240254
        AOM.ENV.AFGATE.DiagnoseLevel                                    00240354
        AOM.ENV.AFGATE.ReturnOnError                                    00240454
        AOM.ENV.xxxxxxxx.DiagnoseLevel                                  00240554
        AOM.ENV.xxxxxxxx.ReturnOnError                                  00240654
        AOM.ENV.xxxxxxxx.LogonScript                                    00240754
        AOM.ENV.xxxxxxxx.Userid                                         00240854
        AOM.ENV.xxxxxxxx.Password                                       00240954
                                                                        00241041
*/                                                                      00250000
                                                                        00260000
/*%INCLUDE AO$TRACE */                                                  00270000
/*%INCLUDE AO$PARSE */                                                  00271000
                                                                        00280000
                                                                        00290000
Parse Upper Arg EnvName, Appl, Option                                   00300032
                                                                        00301001
Retry = 0                                                               00302055
RetryLimit = 1                                                          00303055
                                                                        00304055
If Appl = '' Then Signal AlreadyLoggedOn                                00430014
                                                                        00440000
/* check for APPLID keyword in Option                   */              00450032
Parse Upper Var Option opt1 'APPLID(' POVIAPPL ')' opt2                 00460032
If POVIAPPL <> '' Then Option = opt1 opt2                               00470032
                                                                        00480000
If POVIAPPL = '' Then Do                                                00500014
   POVIAPPL = POVIRSVS("SYSTEM", "Applid")                              00501042
   End                                                                  00503014
                                                                        00510000
If POVIAPPL = '' Then Do                                                00520014
   Say '++ POVISEL:  Unable to Logon, AFGATE applid not defined'        00530037
   Exit 12                                                              00550014
   End                                                                  00560014
                                                                        00570000
Parse Upper Var Option opt1 'RECONNECT(' POVIRCON ')' opt2              00571047
If POVIRCON <> '' Then Do                                               00572047
   Select                                                               00572138
      When POVIRCON = 'Y' Then Nop                                      00572247
      When POVIRCON = 'N' Then Nop                                      00572347
      Otherwise                                                         00572438
      POVIRCON = 'N'                                                    00572547
      End                                                               00572638
   Option = opt1 opt2                                                   00572738
   End                                                                  00572838
Else POVIRCON = 'N'                                                     00572947
Call 'GLBVPUT'('POVIRCON')                                              00573047
                                                                        00574038
If EnvName = '' Then Do                                                 00580014
   Call 'GLBVGET'('AOMATNUM')                                           00581036
   EnvName = 'MAT'right(AOMATNUM,5,'0')                                 00590036
   End                                                                  00600014
                                                                        00610000
POVIENV = EnvName                 /* needed by POVI....  functions */   00620047
Call 'GLBVPUT'('POVIENV')                                               00630047
                                                                        00640036
'AFADDR' EnvName                                                        00670008
If RC = 0 Then Do                                                       00690040
   If POVIRCON = 'Y' Then /*Return 4*/ Signal AlreadyLoggedOn           00691055
   Call POVIEND EnvName                                                 00693040
   Call 'GLBVPUT'('POVIENV')                                            00693147
   End                                                                  00694040
                                                                        00700032
LogOn:                                                                  00720039
"LOGON AFGATE APPLID("POVIAPPL") NAME("EnvName")" Option                00730036
                                                                        00770000
If RC > 0 Then Do                                                       00780032
   If RC = 16 & Retry < RetryLimit Then Do                              00790042
      If POVIRCON = 'Y' Then Signal AlreadyLoggedOn                     00790147
      Call POVIEND EnvName                                              00790339
      Retry = Retry + 1                                                 00790442
      Signal LogOn                                                      00790539
      End                                                               00792038
   Say '++ POVISEL:  Unable to logon to AFGATE' POVIAPPL 'RC='RC        00800037
   Call POVIEND EnvName                                                 00810014
   Exit 12                                                              00820014
   End                                                                  00830014
                                                                        00831001
/* Try to get into the application */                                   00870000
"AFADDR" EnvName                                                        00880008
Status = POVISTAT(Appl)                                                 00890036
If Status <> 'ACTIVE' Then Do                                           00900032
   /* refresh AOMPOVI Application status */                             00901059
   "OPER 'RO *ALL,F AOMPOVI,NTD KABGSTAT'"                              00901159
   "WAIT SECONDS(10)"                                                   00902050
   Status = POVISTAT(Appl)                                              00903050
   If Status <> 'ACTIVE' Then Do                                        00904050
      Say '++ POVISEL:  Unable to logon to appl',                       00910050
          Appl', status is 'Status                                      00911050
      Call POVIEND EnvName                                              00920050
      Exit 8                                                            00930050
      End                                                               00940050
   End                                                                  00941050
                                                                        00950000
/* Now logged onto OVIAO.  Select an application               */       00960014
/* Examine screen before and after 'S' to make sure appl is up */       00970000
Call 'GLBVGET' 'LINE1', 'NOTRUNC'   /* get POVI/Menu top line? */       00980015
PoviMenu = LINE1                                                        00990032
Call 'SYSVGET'('AOPOVITG')                                              00991036
AOPOVITG"S" Appl                                                        01000036
                                                                        01000157
SelAppl:                                                                01001057
Call 'GLBVGET' 'LINE1', 'NOTRUNC'   /* Is this unchanged?      */       01010015
If PoviMenu = LINE1 Then Do         /* yes? Then Error         */       01020032
   Say '++ POVISEL:  Unable to logon to' Appl                           01030037
   Call ZRESPBUF                                                        01032050
   Call POVIEND EnvName                                                 01040014
   Return 16                                                            01050014
   End                                                                  01090014
                                                                        01100000
Call 'GLBVGET'('AOMATNUM')                                              01101048
Call POVIVPUT 'AOMATNUM', AOMATNUM                                      01102548
                                                                        01103441
TYPE = POVIRSVS("SYSTEM", EnvName, "Type")                              01103558
If TYPE = '' Then Do                                                    01103658
   Say '++ POVISEL:  Warning .........................................' 01103758
   Say '++ POVISEL:  AOM.ENV.'EnvName'.Type not defined, check AOM$RSV' 01103858
   Say '++ POVISEL:  .................................................' 01103958
   End                                                                  01104058
                                                                        01104158
KABLOG = POVIRSVS("SYSTEM", EnvName, "DiagnoseLevel")                   01104258
If KABLOG >< '' Then Call POVIVPUT 'KABLOG', KABLOG                     01104358
                                                                        01104458
KABRMENU = POVIRSVS("SYSTEM", EnvName, "ReturnOnError")                 01104558
If KABRMENU >< '' Then Call POVIVPUT 'KABRMENU', KABRMENU               01104658
                                                                        01104758
LogonScr = POVIRSVS("SYSTEM", EnvName, "LogonScript")                   01104858
If LogonScr >< '' Then Do                                               01104958
   Uid = POVIRSVS("SYSTEM", EnvName, "Userid")                          01105058
   Psw = POVIRSVS("SYSTEM", EnvName, "Password")                        01105158
   Select                                                               01105258
      When LogonScr = 'TSO'      Then RC = LogonTSO(Uid, Psw)           01105358
      When LogonScr = 'CICS'     Then RC = LogonCICS(Uid, Psw)          01105458
      When LogonScr = 'CADS'     Then RC = LogonCADS(Uid, Psw)          01105558
      When LogonScr = 'CA7'      Then RC = LogonCA7(Uid, Psw)           01105658
      Otherwise                                                         01105758
         Say '++ POVISEL:  Logon Script 'LogonScr' is not available'    01105858
         RC = 16                                                        01105958
      End                                                               01106041
   End                                                                  01109532
Else RC = 8                                                             01109632
                                                                        01109732
Return RC                                                               01130025
                                                                        01140000
                                                                        01150001
LogonTSO:                                                               01151008
                                                                        01152008
   Parse Arg Userid, Password                                           01152141
                                                                        01152241
   MAXCC = 0                                                            01152353
   Call POVIVPUT 'USERID', Userid                                       01154044
   Call POVIVPUT 'PASSWORD', Password                                   01154144
   Call POVIKEY                                                         01154244
   Call POVITYPE 'HERE', 'VAR USERID'                                   01154344
   Call POVIKEY 'ENTER'                                                 01155014
   Call POVITYPE 'HERE', 'VAR PASSWORD'                                 01156144
   Call POVIKEY 'ENTER'                                                 01157014
/*                                                                      01157151
IKJ56425I LOGON rejected, UserId ... already logged on to system ...    01157251
IKJ56400A ENTER LOGON OR LOGOFF-                                        01157351
*/                                                                      01157451
   If pos('IKJ56400A', ZRESPBUF()) > 0 Then Do                          01157551
      Say '++ POVISEL:  TSO Logon failed'                               01157851
      Call ZRESPBUF                                                     01157951
      Call POVITYPE 'HERE', 'LOGOFF'                                    01158051
      Call POVIKEY 'ENTER'                                              01158152
      MAXCC = 8                                                         01158251
      End                                                               01158351
   Return MAXCC                                                         01158453
                                                                        01159008
                                                                        01161008
LogonCICS:                                                              01162018
                                                                        01163010
   Parse Arg Userid, Password                                           01163141
                                                                        01163241
   Call POVIKEY 'CLEAR'                                                 01164024
   If pos('Signon to CICS',POVILINE(,1)) > 0 Then Do                    01164120
      /* GMTRAN=CSNE is specified in SIT, then a                        01164220
         BMS MAP is displayed at the screen */                          01164320
      Call POVIVPUT 'USERID', Userid                                    01164444
      Call POVIVPUT 'PASSWORD', Password                                01164544
      Call POVITYPE 'FIELD# 1', 'VAR USERID'                            01164644
      Call POVITYPE 'FIELD# 3', 'VAR PASSWORD'                          01164744
      Call POVIKEY 'ENTER'                                              01164824
      If pos('DFHCE3549', ZRESPBUF()) > 0 Then MAXCC = 0                01164925
      Else Do                                                           01165025
         Say '++ POVISEL:  CESN failed'                                 01165137
         Call ZRESPBUF                                                  01165222
         Call POVIKEY 'PF3'                                             01165324
         MAXCC = 8                                                      01165425
         End                                                            01165522
      End                                                               01165619
   Else Do                                                              01165719
      Call POVIVPUT 'PASSWORD', "CESN USERID="Userid",PS="Password      01165849
      Call POVITYPE 'HERE', "VAR PASSWORD"                              01166149
      Call POVIKEY 'ENTER'                                              01166344
      If pos('DFHCE3549', ZRESPBUF()) > 0 Then MAXCC = 0                01166425
      Else Do                                                           01166525
         Say '++ POVISEL:  CESN failed'                                 01166637
         Call ZRESPBUF                                                  01166722
         MAXCC = 8                                                      01166825
         End                                                            01166922
      End                                                               01168222
   Call POVIKEY 'CLEAR'                                                 01168346
   Return MAXCC                                                         01169025
                                                                        01169110
                                                                        01169210
LogonCICS410:                                                           01169318
                                                                        01169418
   Parse Arg Userid, Password                                           01169541
                                                                        01169641
   Call POVIKEY 'CLEAR'                                                 01169718
   Call POVIVPUT 'PASSWORD', "CESN USERID="Userid",PS="Password         01169849
   Call POVITYPE 'HERE', "VAR PASSWORD"                                 01169949
   Call POVIKEY 'ENTER'                                                 01170218
   Return 0                                                             01170325
                                                                        01170418
                                                                        01170518
LogonCADS:                                                              01170624
                                                                        01170724
   Parse Arg Userid, Password                                           01170841
                                                                        01170941
   Call POVIVPUT 'PASSWORD',"LOGON" Userid Password                     01172249
   Call POVITYPE 'HOME', "VAR PASSWORD"                                 01172349
   Screen = POVIKEY('ENTER')                                            01172445
   If pos('DC258003', POVILINE(Screen,1)) > 0 Then MAXCC = 0            01172545
   Else Do                                                              01172645
      Say '++ POVISEL:  Logon to CADS failed'                           01172745
      Call ZRESPBUF                                                     01172845
      MAXCC = 8                                                         01172945
      End                                                               01173045
   Return MAXCC                                                         01173525
                                                                        01173624
                                                                        01173724
LogonCA7:                                                               01173833
                                                                        01173933
   Parse Arg Userid, Password                                           01174041
                                                                        01174141
   Call POVIVPUT 'USERID', Userid                                       01174244
   Call POVIVPUT 'PASSWORD', Password                                   01174344
   Call POVITYPE 'FIELD# 1', 'VAR USERID'                               01174444
   Call POVITYPE 'FIELD# 2', 'VAR PASSWORD'                             01174544
   Screen = POVIKEY('ENTER')                                            01174644
/* CA-7.023 LOGON ACCEPTED, PRESS ENTER FOR MENU OR ENTER COMMAND */    01174744
   Token = "CA-7.023 LOGON ACCEPTED"                                    01174844
   If pos(Token, POVILINE(Screen,4)) > 0 Then MAXCC = 0                 01174944
   Else Do                                                              01175044
      Say '++ POVISEL:  Logon to CA7 failed'                            01175144
      Call ZRESPBUF                                                     01175244
      MAXCC = 8                                                         01175344
      End                                                               01175444
   Return MAXCC                                                         01175544
                                                                        01175644
                                                                        01175744
AlreadyLoggedOn:                                                        01176033
                                                                        01180000
   POVIENV = EnvName                 /* needed by POVIVGET */           01190047
   Call 'GLBVPUT'('POVIENV')                                            01200055
                                                                        01210036
   "AFADDR" EnvName                                                     01220008
   If RC = 0 Then Do                                                    01240032
      If Appl >< '' Then Do                                             01240156
         Status = POVISTAT(Appl)                                        01241056
         If Status = 'ACTIVE' Then Do                                   01242056
            Screen = ZRESPBUF(,,'LINE')                                 01243057
            PanelId = POVILINE(Screen, 3)                               01243157
            Token = "KABGMAIN"                                          01243257
            If pos(Token, PanelId) > 0 Then Do                          01243357
/*             PoviMenu = POVILINE(Screen, 1)                           01243457
               Call POVIKEY 'HOME'                                      01244057
               Call POVIKEY 'BACKTAB'                                   01245057
               Call POVITYPE 'HERE', "S" Appl                           01246057
               Call POVIKEY 'ENTER'                                     01246157
               Signal SelAppl*/                                         01247057
               "LOGOFF" EnvName                                         01247157
               Signal LogOn                                             01247257
               End                                                      01248057
            Exit 4                                                      01250456
            End                                                         01250556
                                                                        01250856
         Else Do                                                        01250956
            Screen = ZRESPBUF(,,'LINE')                                 01251057
/**/        Token = "TERMINAL INPUT ERROR. PRESS ENTER TO RECOVER."     01251162
            If pos(Token, Screen) > 0 Then Do                           01252257
/*             Screen = POVIKEY('F1')  */                               01252362
               Screen = POVIKEY('ENTER')                                01252461
               PoviMenu = POVILINE(Screen, 3)                           01252561
               Token = "KABGMAIN"                                       01252657
               If pos(Token, PoviMenu) > 0 Then Do                      01252757
                  "LOGOFF" EnvName                                      01252857
                  Signal LogOn                                          01252957
                  End                                                   01253061
               End                                                      01253257
            Token = "KABGMAIN"                                          01253861
            PoviMenu = POVILINE(Screen, 3)                              01253961
            If pos(Token, PoviMenu) > 0 Then Do                         01254061
               "LOGOFF" EnvName                                         01254161
               Say '++ POVISEL:  Reconnect to' EnvName 'failed'         01254463
               Say '++ POVISEL:  Screen Buffer'                         01254563
               Say Screen                                               01254663
               Signal LogOn                                             01254763
               End  /**/                                                01254863
            Exit 4                                                      01254963
            End                                                         01255061
         End                                                            01256061
      End                                                               01260032
                                                                        01270000
   Exit 16                                                              01300057
