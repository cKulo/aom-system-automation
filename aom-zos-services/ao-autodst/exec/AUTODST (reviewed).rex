/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998, 2026.  Christian Kulovits  */          00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.35  2026.12.27   18:56:00.000000 */             00031035
/*                                                                      00040000
<help>                                                                  00050000
                                                                        00060000
   Automate switch to or from Daylight Saving Time                      00070002
                                                                        00080000
   Available activities                                                 00090025
      START     Start monitoring for DST transitions                    00100013
      STATUS    Display date, time and TRAP information                 00110013
      INFO    [ DST | ST ]                                              00120013
                Display setup values for the Sysplex Timer              00121013
                Console application for transition to DST or ST         00130013
                rescpectifely.                                          00140013
      DOM       Delete Operator Message issued from AUTODST             00180013
      STOP      Stop monitoring for DST transitions                     00190013
                                                                        00200011
      ....   internal use only                                          00210005
                                                                        00220011
      PREPARE [ DST | ST ] level                                        00230013
      CHECK   [ DST | ST ]                                              00240013
      SET     [ DST | ST ]                                              00250013
      PASSED  ST                                                        00251013
                                                                        00260000
                                                                        00310000
 mfg Kulovits/ITSOC                                                     00320028
                                                                        00330000
</help>                                                                 00340000
*/                                                                      00350000
/*%INCLUDE AO$EXC */                                                    00360000
/*%INCLUDE AO$TRACE */                                                  00370000
/*%INCLUDE AO$ARG */                                                    00380000
                                                                        00390000
Parse Upper Var Arg arg1 arg2 arg3 .                                    00400001
                                                                        00410000
If arg2 = '.' Then arg2 = ''                                            00420001
activity = space(arg1 arg2)                                             00430001
                                                                        00440000
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOREPID'                             00450001
Call SYSVGET 'AOSYSID'                                                  00460003
                                                                        00470000
                                                                        00480001
RXJID = "EXEC."Src.Exec".JOB"                                           00490004
JNL. = ''                                                               00500004
                                                                        00510004
                                                                        00520001
If AOTTYPE = 'WTO' Then Do                                              00520001
   If AOREPID \= '' Then Parse Var AOTEXT . msgid .                     00530035
                    Else Parse Var AOTEXT msgid .                       00540035
   Select                                                               00560001
      When msgid = 'IEA271I' Then Call IEA271I                          00570005
      Otherwise                                                         00580001
      End                                                               00590001
   End                                                                  00600001
                                                                        00610000
If AOTTYPE = 'CMD',                                                     00620001
 ! AOTTYPE = 'TOD' Then Do                                              00630001
                                                                        00640001
   Call DOMLM                                                           00650003
                                                                        00660003
   Select                                                               00670001
/*%INCLUDE AO$HELP */                                                   00680001
      When activity = 'START' Then Do                                   00690001
         "TRAP DEL("Src.TrapId"*)"                                      00700000
                                                                        00710010
/* START >>>  Setup for CET/CEST */                                     00720010
                                                                        00730010
         TZST     = "CET  (UTC +01:00)  Central European Time"          00740010
         TZSTOFF  = 1                                                   00750010
         TZDST    = "CEST (UTC +02:00)  Central European Summer Time"   00760010
         TZDSTOFF = 2                                                   00770010
                                                                        00780010
/* END   >>>  Setup for CET/CEST */                                     00790010
                                                                        00800010
         RC = value("AOM.Exec."Src.Exec".TZ.ST", TZST)                  00810010
         RC = value("AOM.Exec."Src.Exec".TZ.STOFF", TZSTOFF)            00820010
         RC = value("AOM.Exec."Src.Exec".TZ.DST", TZDST)                00830010
         RC = value("AOM.Exec."Src.Exec".TZ.DSTOFF", TZDSTOFF)          00840010
         RC = SHARVPUT("SYSTEM", "AOM.Exec."Src.Exec".TZ.")             00850010
                                                                        00860010
         RC = SHARVDEL("SYSTEM", "AOM.Exec."Src.Exec".Job.")            00870004
         RC = SHARVDEL("SYSTEM", "AOM.Exec."Src.Exec".TOD.")            00880005
                                                                        00890000
/*       Call SetResource 'DFHSM',   'RSM', 'DST ST'*/                  00900012
/*       Call SetResource 'AFOP*',   'RSM', 'DST ST'*/                  00910012
         Call SetResource 'OMHIST',  'RSM', 'ST'                        00920012
         Call SetResource 'CADSI1',  'RSM', 'DST ST'                    00921032
/*       Call SetResource 'SASSRV*', 'RSM', 'DST ST'*/                  00922026
                                                                        00930004
         Select                                                         00940003
            When AOSYSID = 'SY1' Then Do                                00950003
/*             Call SetResource 'DSNA',    'RSM', 'ST' */               00960012
/* now TS1.3   Call SetResource 'TCICS*',  'STC', 'ST' */               00970023
/*             Call SetResource 'ECICS*',  'STC', 'ST' */               00980016
               Call SetResource 'CA72',    'RSM', 'DST ST'              00990031
               End                                                      01010003
            When AOSYSID = 'SY2' Then Do                                01020003
/* now TS1.3   Call SetResource 'PCICS*',  'STC', 'ST' */               01030023
/*             Call SetResource 'DSNB',    'RSM', 'ST' */               01040012
               Call SetResource 'CA71',    'RSM', 'DST ST'              01050031
               Call SetResource 'CA72',    'RSM', 'DST ST'              01051031
               End                                                      01060003
            When AOSYSID = 'SY3' Then Do                                01070003
/*             Call SetResource 'TCICS*',  'STC', 'ST'*/                01080016
/*             Call SetResource 'DSNC',    'RSM', 'ST'*/                01090012
               Call SetResource 'CA72',    'RSM', 'DST ST'              01091031
               End                                                      01100003
            When AOSYSID = 'SY5' Then Do                                01110003
               Call SetResource 'X01CI',    'RSM', 'ST'                 01120012
               Call SetResource 'Y01CI',    'RSM', 'ST'                 01130012
               End                                                      01140003
            Otherwise                                                   01150003
            End                                                         01160003
                                                                        01170003
         CurrentYear = left(date('S'), 4)                               01180005
         DST2ST = GetLastSundayOfMonth(CurrentYear, 10)                 01190005
         /* if current date beyond DST2ST                               01200005
            perform next year processing */                             01210005
         If date('B') >= date('B', DST2ST, 'Usa') Then Do               01220005
            If time('S') > 00+60*(00+60*03) Then Do                     01230015
               CurrentYear = left(CurrentYear+1, 4)                     01240005
               DST2ST = GetLastSundayOfMonth(CurrentYear, 10)           01250005
               End                                                      01260005
            End                                                         01270005
         ST2DST = GetLastSundayOfMonth(CurrentYear, 3)                  01280005
         RC = value("AOM.Exec."Src.Exec".TOD.ST", DST2ST)               01290005
         RC = value("AOM.Exec."Src.Exec".TOD.DST", ST2DST)              01300005
         RC = SHARVPUT("SYSTEM", "AOM.Exec."Src.Exec".TOD.")            01310005
                                                                        01320010
         "TRAP ADD("Src.TrapId"PREPAREDST)",                            01330003
              "TOD(00:05:00  "ST2DST")",                                01340003
              "ACTION('EX "Src.Exec" ''PREPARE DST'' ')"                01350005
         Do i = 1 to 1                                                  01360011
            "TRAP ADD("Src.TrapId"INFODST"i")",                         01370011
                 "TOD(09:00:00  ",                                      01380011
                  date('U',date('B',ST2DST,'U')-7+i,'B')")",            01390011
                 "ACTION('EX "Src.Exec" ''INFO DST'' ')"                01400011
            End                                                         01410011
         "TRAP ADD("Src.TrapId"PREPAREST)",                             01420003
              "TOD(00:05:00  "DST2ST")",                                01430003
              "ACTION('EX "Src.Exec" ''PREPARE ST'' ')"                 01440005
         Do i = 1 to 1                                                  01450011
            "TRAP ADD("Src.TrapId"INFOST"i")",                          01460011
                 "TOD(09:00:00  ",                                      01470011
                  date('U',date('B',DST2ST,'U')-7+i,'B')")",            01480011
                 "ACTION('EX "Src.Exec" ''INFO ST'' ')"                 01490011
            End                                                         01500011
         "TRAP ADD("Src.TrapId"IEA271I)",                               01510000
              "WTO('IEA271I ETR TIME OFFSET CHANGES HAVE OCCURRED*')",  01520002
              "ACTION('EX "Src.Exec"')",                                01530002
              "LOG ENABLE"                                              01540002
                                                                        01550011
         Call DisplayTime                                               01560011
         Call DisplayTraps                                              01570011
         End                                                            01580001
                                                                        01590000
      When activity = 'DOM' Then Do                                     01600011
         End                                                            01610011
                                                                        01620011
      When activity = 'STATUS' Then Do                                  01630011
         Call DisplayTime                                               01640010
         Call DisplayTraps                                              01650011
         End                                                            01660011
                                                                        01670010
      When activity = 'INFO DST' Then Do                                01680011
         Call InfoDaylightSavingTime                                    01690011
         If AOTTYPE = 'TOD' Then "TRAP DEL("Src.TrapId"INFODST*)"       01700011
         End                                                            01710011
                                                                        01720011
      When activity = 'PREPARE DST' Then Do                             01730010
         Call GetST2DST                                                 01740012
         If arg3 = '' Then Do                                           01750005
            RC = SHARVGET("SYSTEM", "AOM."RXJID".")                     01760005
            Do i = 1 to AOM.RXJID.0                                     01770005
               If pos('DST', AOM.RXJID.i.JobFlag) = 0 Then Iterate      01780005
               Trap = Src.TrapId"PREPAREDST"                            01790005
               "TRAP DEL("Trap"*)"                                      01800005
               "TRAP ADD("Trap"01) TOD(01:00:00 "ST2DST")",             01810008
                    "INTERVAL(00:10:00) MATCHLIM(5)",                   01820008
                    "ACTION('EX "Src.Exec" ''PREPARE DST 1''')",        01830005
                    "ALTACT('TRAP DEL(&&AOTRAP)')"                      01840008
               "TRAP ADD("Trap"02) TOD(01:45:00 "ST2DST")",             01850008
                    "ACTION('EX "Src.Exec" ''PREPARE DST 2''')"         01860005
               "TRAP ADD("Trap"03) TOD(01:55:00 "ST2DST")",             01870008
                    "ACTION('EX "Src.Exec" ''PREPARE DST 3''')"         01880005
               "TRAP ADD("Trap"04) TOD(01:58:00 "ST2DST")",             01890008
                    "ACTION('EX "Src.Exec" ''PREPARE DST 3''')"         01900005
               "TRAP ADD("Trap"05) TOD(03:01:00 "ST2DST")",             01910010
                    "ACTION('EX "Src.Exec" ''CHECK DST''')"             01920005
               "TRAP ADD("Trap"99)",                                    01930005
                    "WTO('IEA271I ETR TIME OFFSET CHANGES *')",         01940005
                    "ACTION('TRAP ADD("Trap"99T) TOD(*)",               01950005
                            "ACTION(''EX "Src.Exec" ''''SET DST'''''')",01960005
                            "LOG ENABLE')",                             01970005
                    "LOG ENABLE"                                        01980005
               Leave                                                    01990005
               End                                                      02000005
            End                                                         02010005
         Else Call PrepareDaylightSavingTime arg3                       02020003
         End                                                            02030003
                                                                        02040003
      When activity = 'CHECK DST' Then Do                               02050002
         Call GetST2DST                                                 02060012
         Call CheckOffsetChange 'DST'                                   02070012
         "TRAP ADD("Src.TrapId"CHECKDSTDOM)",                           02080035
              "TOD("((time('S')+30)//86400)")",                         02081035
              "ACTION('EX "Src.Exec" ''DOM''')"                         02090012
         End                                                            02100001
                                                                        02110000
      When activity = 'SET DST' Then Do                                 02120005
         Call GetST2DST                                                 02130012
         Call SetDaylightSavingTime                                     02140005
         "TRAP ADD("Src.TrapId"START)",                                 02150035
              "TOD("((time('S')+120)//86400)")",                        02151035
              "ACTION('EX "Src.Exec" ''START''')"                       02160005
         End                                                            02170005
                                                                        02180005
                                                                        02190005
                                                                        02200005
      When activity = 'INFO ST' Then Do                                 02210011
         Call InfoStandardTime                                          02220011
         If AOTTYPE = 'TOD' Then "TRAP DEL("Src.TrapId"INFOST*)"        02230011
         End                                                            02240011
                                                                        02250011
      When activity = 'PREPARE ST' Then Do                              02260002
         Call GetDST2ST                                                 02270012
         If arg3 = '' Then Do                                           02280002
            RC = SHARVGET("SYSTEM", "AOM."RXJID".")                     02290005
            Do i = 1 to AOM.RXJID.0                                     02300005
               If pos('ST', AOM.RXJID.i.JobFlag) = 0 Then Iterate       02310005
               Trap = Src.TrapId"PREPAREST"                             02320005
               "TRAP DEL("Trap"*)"                                      02330005
               "TRAP ADD("Trap"01) TOD(01:00:00 "DST2ST")",             02340012
                    "INTERVAL(00:10:00) MATCHLIM(5)",                   02341022
                    "ACTION('EX "Src.Exec" ''PREPARE ST 1''')",         02360022
                    "ALTACT('TRAP DEL(&&AOTRAP)')"                      02370008
               "TRAP ADD("Trap"02) TOD(01:45:00 "DST2ST")",             02380019
                    "ACTION('EX "Src.Exec" ''PREPARE ST 2''')"          02390005
               "TRAP ADD("Trap"03) TOD(01:55:00 "DST2ST")",             02400012
                    "ACTION('EX "Src.Exec" ''PREPARE ST 3''')"          02410005
               "TRAP ADD("Trap"04) TOD(01:58:00 "DST2ST")",             02420012
                    "ACTION('EX "Src.Exec" ''PREPARE ST 3''')"          02430005
               "TRAP ADD("Trap"05) TOD(03:01:00 "DST2ST")",             02440008
                    "ACTION('EX "Src.Exec" ''CHECK ST''')"              02450005
               "TRAP ADD("Trap"99)",                                    02460005
                    "WTO('IEA271I ETR TIME OFFSET CHANGES *')",         02470005
                    "ACTION('TRAP ADD("Trap"99T) TOD(*)",               02480005
                            "ACTION(''EX "Src.Exec" ''''SET ST'''''')", 02490005
                            "LOG ENABLE')",                             02500005
                    "LOG ENABLE"                                        02510005
               Leave                                                    02520005
               End                                                      02530005
            End                                                         02540005
         Else Call PrepareStandardTime arg3                             02550002
         End                                                            02560001
                                                                        02570001
      When activity = 'CHECK ST' Then Do                                02580002
         Call GetDST2ST                                                 02590012
      /* Call CheckStandardTime */                                      02600005
         Call CheckOffsetChange 'ST'                                    02610012
         End                                                            02620001
                                                                        02630001
      When activity = 'SET ST' Then Do                                  02640012
         Call GetDST2ST                                                 02650012
         "TRAP ADD("Src.TrapId"STARTST) TOD(03:01:00 "DST2ST")",        02660012
              "ACTION('EX "Src.Exec" ''PASSED ST''')"                   02670013
         Call SetStandardTime                                           02680012
         "WAIT SECONDS(300)"                                            02690012
         Call DOMLM                                                     02700012
         End                                                            02710012
                                                                        02720012
      When activity = 'PASSED ST' Then Do                               02730013
         Call GetDST2ST                                                 02740012
         Call StartStandardTime                                         02750012
         "WAIT SECONDS(120)"                                            02760012
         Call DOMLM                                                     02770012
                                                                        02780012
         "TRAP ADD("Src.TrapId"SETDST02) TOD(*)",                       02790012
              "ACTION('EX "Src.Exec" ''START''')"                       02800012
         End                                                            02810012
                                                                        02820012
      When activity = 'TEST' Then Do                                    02830012
         Trap = Src.Exec"TEST"                                          02840005
         Call IEA271I                                                   02850006
/*                                                                      02860006
         "TRAP ADD("Trap"99)",                                          02870005
              "TOD(*)",                                                 02880005
              "ACTION('TRAP ADD("Trap"99T) TOD(*)",                     02890005
                      "ACTION(''EX "Src.Exec" ''''SET DST'''''')",      02900005
                      "LOG ENABLE')",                                   02910005
              "LOG ENABLE"                                              02920005
*/                                                                      02930006
/*                                                                      02940006
            "TRAP ADD("Src.TrapId"01) TOD(*)",                          02950006
                 "INTERVAL(00:05:00) MATCHLIM(5)",                      02960004
                 "ACTION('EX "Src.Exec" ''PREPARE DST 1'' ')",          02970003
                 "ALTACT('TRAP DEL(&&AOTRAP)')"                         02980006
*/                                                                      02990006
         End                                                            03000001
                                                                        03010001
      When activity = 'STOP' Then Do                                    03020002
         "TRAP DEL("Src.TrapId"*)"                                      03030002
         RC = SHARVDEL("SYSTEM", "AOM.Exec."Src.Exec".Job.")            03040004
         RC = SHARVDEL("SYSTEM", "AOM.Exec."Src.Exec".TOD.")            03050005
         End                                                            03060002
                                                                        03070002
      Otherwise                                                         03080001
/*%INCLUDE AO$EVENT */                                                  03081014
      End                                                               03090001
   End                                                                  03100001
                                                                        03110000
/*%INCLUDE AO$INFO */                                                   03120001
Return                                                                  03130001
                                                                        03140000
                                                                        03150002
                                                                        03160002
GetVars:                                                                03170011
   RC = SHARVGET("SYSTEM", "AOM.Exec."Src.Exec".TOD.")                  03180011
   DST2ST = value("AOM.Exec."Src.Exec".TOD.ST")                         03190011
   ST2DST = value("AOM.Exec."Src.Exec".TOD.DST")                        03200011
                                                                        03210011
   RC = SHARVGET("SYSTEM", "AOM.Exec."Src.Exec".TZ.")                   03220011
   TZST = value("AOM.Exec."Src.Exec".TZ.ST")                            03230011
   TZSTOFF = value("AOM.Exec."Src.Exec".TZ.STOFF")                      03240011
   TZDST = value("AOM.Exec."Src.Exec".TZ.DST")                          03250011
   TZDSTOFF = value("AOM.Exec."Src.Exec".TZ.DSTOFF")                    03260011
                                                                        03270011
   CVT = C2d(Storage(10,4))                                             03280011
   CVTTZ = c2d(Storage(D2x(CVT + 304),4))                               03290011
   CVTTZ = format(CVTTZ * 1.048576 / 3600,, 0)                          03300011
   Return                                                               03310011
                                                                        03320011
                                                                        03330011
DisplayTime:                                                            03340011
                                                                        03350010
   Call GetVars                                                         03360011
                                                                        03370011
   Select                                                               03380010
      When CVTTZ = TZSTOFF Then TZ = TZST                               03390010
      When CVTTZ = TZDSTOFF Then TZ = TZDST                             03400010
      Otherwise                                                         03410010
      TZ = 'LCL  (UTC 'O2C(CVTTZ)')  Local Time'                        03420011
      End                                                               03430010
                                                                        03440010
   Queue '         ' TZ                                                 03450010
   Queue ' '                                                            03460010
   Queue '                 Time Zone: ' O2C(TZSTOFF)                    03470011
   Queue '      Daylight Saving Time: ' O2C(CVTTZ-TZSTOFF)              03480011
   Queue ' '                                                            03490010
   Queue '        Current Local Date: ' date('N')                       03500010
   Queue '        Current Local Time: ' time('N')                       03510010
   Queue '             Offset to UTC: ' O2C(CVTTZ)                      03520011
                                                                        03530010
   Queue ' '                                                            03540010
   Queue ' Daylight Saving Time from: ',                                03550010
          date('N', ST2DST, 'Usa')', 02:00  Local Time'                 03560010
                                                                        03570010
   Queue '                        to: ',                                03580010
          date('N', DST2ST, 'Usa')', 03:00  Local Time'                 03590010
   Queue '   Offset to Standard Time: ' O2C(TZDSTOFF-TZSTOFF)           03600011
   If CVTTZ = TZDSTOFF Then,                                            03610010
   Queue '                             DST is active'                   03620010
                                                                        03630010
   Return                                                               03640010
                                                                        03650011
                                                                        03660011
DisplayTraps:                                                           03670011
                                                                        03680011
   RC = AFSHOW("SHOW TRAP("Src.Exec"*)",                                03690011
               "TITLE('')",                                             03700011
               "FORMAT('&&TYPE &&NAME &&STATUS  &&TEXT')")              03710011
   If RC = 0 Then Do                                                    03720011
      Queue ' '                                                         03730011
      P = ' Trap Status: '                                              03740011
      Do i = 1 To AFSHOW.0-1                                            03750011
         Parse Var AFSHOW.i msgid tType tName tStat tText               03760011
         Queue P left(tName,24) tStat                                   03770011
         If i = 1 Then P = left(' ',length(P))                          03780011
         Queue P '  ' tType  tText                                      03790011
         End                                                            03800011
      End                                                               03810011
                                                                        03820011
   Return                                                               03830011
                                                                        03840011
                                                                        03850011
InfoStandardTime:                                                       03860011
                                                                        03870011
   Call GetVars                                                         03880011
                                                                        03890011
   P = "(Info) "                                                        03900011
                                                                        03910011
   Queue P"Attn:  Time Offset Change from DST to ST at",                03920012
         date('N', DST2ST, 'Usa')", 03:00"                              03930011
   Queue P"Verify setup of Sysplex Timer Console Application"           03940011
   Queue P"  in Configure Offsets dialog box !"                         03950011
   Queue P                                                              03960011
   Queue P"   Current Offsets"                                          03970011
   Queue P"     Time Zone:                " O2C(TZSTOFF)                03980011
   Queue P"     Daylight Savings Time:    " O2C(TZDSTOFF-TZSTOFF)       03990011
   Queue P"     Leap Seconds:              +0"                          04000011
   Queue P                                                              04010011
   Queue P"   New Offsets"                                              04020011
   Queue P"     Daylight Savings Time:    " O2C(0)                      04030011
   Queue P"     Leap Seconds:"                                          04040011
   Queue P                                                              04050011
   Queue P"     Change offsets immediately"                             04060011
   Queue P"   * Change offsets on schedule"                             04070011
   Queue P                                                              04080011
   Queue P"   Offset Change Schedule"                                   04090011
   Queue P"     Daylight Savings Time  Date:       ",                   04100011
   translate('78.56.1234',date('S', DST2ST, 'Usa'),'12345678')          04110011
   Queue P"                            Local Time:  03:00:00"           04120027
                                                                        04130011
   Call DoWTO                                                           04140012
   Return                                                               04150011
                                                                        04160011
                                                                        04170010
PrepareStandardTime:                                                    04180002
                                                                        04190002
   parse arg Stage                                                      04200012
                                                                        04210012
   RC = SHARVGET("SYSTEM", "AOM."RXJID".")                              04220012
                                                                        04230012
   P = "("Stage") "                                                     04240012
   TransTo = "ST"                                                       04250012
                                                                        04260012
   Queue P"Attn:  Time Offset Change from DST to ST at",                04270012
         date('N', DST2ST, 'Usa')", 03:00"                              04280012
   Call PrepareTransition                                               04290012
                                                                        04300002
   Return                                                               04310002
                                                                        04320002
                                                                        04330002
SetStandardTime:                                                        04340012
                                                                        04350012
   RC = SHARVGET("SYSTEM", "AOM."RXJID".")                              04360012
                                                                        04370012
   P = "(ST) "                                                          04380012
                                                                        04390012
   Queue P"Attn:  Time Offset Change from DST to ST has occured"        04400012
   Queue P"       Transition from DST to ST has started"                04410012
   Queue P"  Status of Systems with special handling requirements:"     04420012
   Call VerifyJobs P, 0, 'ST'                                           04430012
   Queue P"  *** End of list"                                           04440012
   Queue P                                                              04450012
   Queue P"Note: Listed Tasks may not be started before 03:00:00 ST"    04460016
                                                                        04470012
   Call DoWTO                                                           04480012
   Return                                                               04490012
                                                                        04500012
                                                                        04510012
StartStandardTime:                                                      04520012
                                                                        04530012
   RC = SHARVGET("SYSTEM", "AOM."RXJID".")                              04540012
                                                                        04550012
   P = "(ST) "                                                          04560012
                                                                        04570012
   Queue P"Attn:  Time Offset Change from DST to ST has occured"        04580012
   Queue P"       Transition from DST to ST has completed"              04590012
   Queue P"  Status of Systems with special handling requirements:"     04600012
   Call VerifyJobs P, 0, 'ST'                                           04610012
   Queue P"  *** End of list"                                           04620012
   Queue P                                                              04630012
   Queue P"System Automation will start now any listed RSM Tasks"       04640012
   Do j = 1 To AOM.RXJID.0                                              04650012
      JN = AOM.RXJID.j.JobName                                          04660012
      JT = AOM.RXJID.j.JobType                                          04670012
      JF = AOM.RXJID.j.JobFlag                                          04680012
      If pos('ST', JF) > 0 Then Do                                      04690012
         JS = AOM.RXJID.j.JobState                                      04700012
         If JT = 'RSM' Then Do                                          04710012
            If JS = 0 Then "OPER 'RCF START "JN"'"                      04720012
            End                                                         04730012
         End                                                            04740012
      End                                                               04750012
                                                                        04760012
   Call DoWTO                                                           04770012
   Return                                                               04780012
                                                                        04790012
                                                                        04800012
InfoDaylightSavingTime:                                                 04810012
                                                                        04820002
   Call GetVars                                                         04830011
                                                                        04840011
   P = "(Info) "                                                        04850011
                                                                        04860004
   Queue P"Attn:  Time Offset Change from ST to DST at",                04870012
         date('N', ST2DST, 'Usa')", 02:00"                              04880004
   Queue P"Verify setup of Sysplex Timer Console Application"           04890011
   Queue P"  in Configure Offsets dialog box !"                         04900011
   Queue P                                                              04910011
   Queue P"   Current Offsets"                                          04920011
   Queue P"     Time Zone:                " O2C(TZSTOFF)                04930011
   Queue P"     Daylight Savings Time:    " O2C(0)                      04940011
   Queue P"     Leap Seconds:              +0"                          04950011
   Queue P                                                              04960011
   Queue P"   New Offsets"                                              04970011
   Queue P"     Daylight Savings Time:    " O2C(TZDSTOFF-TZSTOFF)       04980011
   Queue P"     Leap Seconds:"                                          04990011
   Queue P                                                              05000011
   Queue P"     Change offsets immediately"                             05010011
   Queue P"   * Change offsets on schedule"                             05020011
   Queue P                                                              05030011
   Queue P"   Offset Change Schedule"                                   05040011
   Queue P"     Daylight Savings Time  Date:       ",                   05050011
   translate('78.56.1234',date('S', ST2DST, 'Usa'),'12345678')          05060011
   Queue P"                            Local Time:  02:00:00"           05070027
                                                                        05080004
   Call DoWTO                                                           05090012
   Return                                                               05100004
                                                                        05110004
                                                                        05120003
PrepareDaylightSavingTime:                                              05130011
                                                                        05140011
   parse arg Stage                                                      05150011
                                                                        05160011
   RC = SHARVGET("SYSTEM", "AOM."RXJID".")                              05170011
                                                                        05180011
   P = "("Stage") "                                                     05190011
   TransTo = "DST"                                                      05200012
                                                                        05210011
   Queue P"Attn:  Time Offset Change from ST to DST at",                05220012
         date('N', ST2DST, 'Usa')", 02:00"                              05230011
   Call PrepareTransition                                               05240012
                                                                        05250011
   Return                                                               05260011
                                                                        05270011
                                                                        05280011
SetDaylightSavingTime:                                                  05290011
                                                                        05300005
   RC = SHARVGET("SYSTEM", "AOM."RXJID".")                              05310005
                                                                        05320005
   P = "(DST) "                                                         05330012
                                                                        05340005
   Queue P"Attn:  Time Offset Change from ST to DST has occured"        05350012
   Queue P"  Status of Systems with special handling requirements:"     05360005
   Call VerifyJobs P, 0, 'DST'                                          05370012
   Queue P"  *** End of list"                                           05380005
   Queue P                                                              05390005
   Queue P"System Automation will start now any listed RSM Tasks"       05400005
   Do j = 1 To AOM.RXJID.0                                              05410005
      JN = AOM.RXJID.j.JobName                                          05420005
      JT = AOM.RXJID.j.JobType                                          05430005
      JF = AOM.RXJID.j.JobFlag                                          05440005
      If pos('DST', JF) > 0 Then Do                                     05450005
         JS = AOM.RXJID.j.JobState                                      05460005
         If JT = 'RSM' Then Do                                          05470005
            If JS = 0 Then "OPER 'RCF START "JN"'"                      05480005
            End                                                         05490005
         End                                                            05500005
      End                                                               05510005
                                                                        05520005
   Call DoWTO                                                           05530012
   Return                                                               05540005
                                                                        05550012
                                                                        05560012
PrepareTransition:                                                      05570012
                                                                        05580012
   Queue P"  Following Systems have to be stopped:"                     05590012
   Call VerifyJobs P, 1, TransTo                                        05600012
   Queue P"  *** End of list"                                           05610012
   Queue P                                                              05620012
                                                                        05630012
   Select                                                               05640012
      When Stage = 1 Then Do                                            05650012
         Queue P"System Automation will NOT stop any tasks in Stage(1)" 05660012
         Queue P"System Automation will     stop RSM tasks in Stage(2)" 05670012
         Queue P"System Automation will cancel other tasks in Stage(3)" 05680012
         End                                                            05690012
                                                                        05700012
      When Stage = 2 Then Do                                            05710012
         Queue P"System Automation will stop now any listed RSM Tasks"  05720012
         Queue P"System Automation will cancel other tasks in Stage(3)" 05730012
         Do j = 1 To AOM.RXJID.0                                        05740012
            JN = AOM.RXJID.j.JobName                                    05750012
            JT = AOM.RXJID.j.JobType                                    05760012
            JF = AOM.RXJID.j.JobFlag                                    05770012
            If pos(TransTo, JF) > 0 Then Do                             05780012
               JS = AOM.RXJID.j.JobState                                05790012
               If JT = 'RSM' Then Do                                    05800012
                  If JS = 1 Then "OPER 'RCF STOP "JN"'"                 05810012
                  End                                                   05820012
               End                                                      05830012
            End                                                         05840012
         End                                                            05850012
                                                                        05860012
      When Stage = 3 Then Do                                            05870012
         Queue P"System Automation will cancel NOW any active Tasks"    05880012
         Do j = 1 To AOM.RXJID.0                                        05890012
            JN = AOM.RXJID.j.JobName                                    05900012
            JT = AOM.RXJID.j.JobType                                    05910012
            JF = AOM.RXJID.j.JobFlag                                    05920012
            If pos(TransTo, JF) > 0 Then Do                             05930012
               JS = AOM.RXJID.j.JobState                                05940012
               If JS = 1 Then Do                                        05950012
                  If JT = 'STC' Then Do l = 1 to AOM.RXJID.j.Jobs.0     05960012
                     Call ZCANCEL AOM.RXJID.j.Jobs.l.JobName            05970012
                     End                                                05980012
                  If JT = 'RSM' Then Do                                 05990012
                     "OPER 'RCF STOP "JN" CANCEL'"                      06000012
                     End                                                06010012
                  End                                                   06020012
               End                                                      06030012
            End                                                         06040012
         End                                                            06050012
                                                                        06060012
      Otherwise                                                         06070012
      Queue P"Invalid stage count specified !!"                         06080012
      End                                                               06090012
                                                                        06100012
   Call DoWTO                                                           06110012
   Return                                                               06120012
                                                                        06130005
                                                                        06140005
CheckOffsetChange:                                                      06150005
                                                                        06160005
   parse arg TransTo                                                    06170012
                                                                        06180012
   RC = SHARVGET("SYSTEM", "AOM."RXJID".")                              06190005
                                                                        06200005
   P = "(CK) "                                                          06210005
                                                                        06220005
   Queue P"Attn:  Time Offset Change Status Check"                      06230012
   Queue P"  Status of Systems with special handling requirements:"     06240005
   Call VerifyJobs P, ' ', TransTo                                      06250012
   Queue P"  *** End of list"                                           06260005
                                                                        06270005
   Call DoWTO                                                           06280012
   Return                                                               06290005
                                                                        06300005
                                                                        06310005
VerifyJobs:                                                             06320005
                                                                        06330005
   Parse Arg P, SS, TransTo                                             06340012
                                                                        06350005
   Do j = 1 To AOM.RXJID.0                                              06360005
      JN = AOM.RXJID.j.JobName                                          06370005
      JT = AOM.RXJID.j.JobType                                          06380005
      JF = AOM.RXJID.j.JobFlag                                          06390005
      If pos(TransTo, JF) > 0 Then Do                                   06400012
         JS = QueryJobStatus(JN, JT)                                    06410005
         AOM.RXJID.j.JobState = JS                                      06420005
         If JS = 0 Then AOM.RXJID.j.Jobs.0 = 0                          06430005
                   Else AOM.RXJID.j.Jobs.0 = JNL.0                      06440005
         Do l = 1 to JNL.0                                              06450005
            If l = 1 Then Do                                            06460005
               If JS = SS Then S = '>>'                                 06470005
                          Else S = '  '                                 06480005
               Queue P" "S" "left(JN,8)" ("JT"):" JNL.l                 06490005
               End                                                      06500005
            Else Queue P"                  :" JNL.l                     06510005
            If JS = 1 Then ,                                            06520005
               AOM.RXJID.j.Jobs.l.JobName = word(JNL.l, 1)              06530021
            End                                                         06540005
         End                                                            06550005
      End                                                               06560005
                                                                        06570005
   Return                                                               06580005
                                                                        06590005
                                                                        06600005
QueryJobStatus: Procedure expose JNL.                                   06610004
                                                                        06620002
   Parse Arg JN, JT                                                     06630002
                                                                        06640002
   JNL.0 = 0                                                            06650004
   JNL.1 = ''                                                           06660004
                                                                        06670004
   Select                                                               06680004
      When JT = "STC" Then Do                                           06690004
         j = 0                                                          06700004
         ASCB = RxASCB(JN, JT)                                          06710004
         If length(ASCB) > 1 Then Do                                    06720004
            Parse Var ASCB NL 2 ASCB                                    06730004
            Do Until length(ASCB) = 0                                   06740004
               Parse Var ASCB dlm 2 ASCB.JobName,                       06750004
                             (dlm)  ASCB.StepName,                      06760004
                             (dlm)  ASCB.ProcStep,                      06770004
                             (dlm)  ASCB.JobType,                       06780004
                             (dlm)  ASCB.Asid,                          06790004
                             (dlm)  ASCB.aASCB (dlm) . (NL) ASCB        06800029
               j = j + 1                                                06810004
               JNL.j =        ASCB.JobName,                             06820004
                       "Step("strip(ASCB.StepName)")",                  06830004
                       "Proc("strip(ASCB.ProcStep)")",                  06840004
                       "A("ASCB.Asid")"                                 06850004
               End                                                      06860004
            End                                                         06870004
         If j > 0 Then Do                                               06880004
            JNL.0 = j                                                   06890004
            Status = 1                                                  06900004
            End                                                         06910004
         Else Do                                                        06920004
            JNL.0 = 1                                                   06930004
            JNL.1 = "not found"                                         06940004
            Status = 0                                                  06950004
            End                                                         06960004
         End                                                            06970004
                                                                        06980004
      When JT = "RSM" Then Do                                           06990004
         RC = REDIRECT("Line.", "*")                                    07000004
/*>>>>>  "OPER 'RCF CHECK "JN"' RESP TIMEOUT(3,0) ENDMSG('   ') "*/     07010008
         "OPER 'RCF STATUS "JN"' RESP TIMEOUT(3,0) ENDMSG('   ') "      07020008
         j = 0                                                          07030004
         Status = 0                                                     07040008
         Do l = 1 To Line.0                                             07050004
            Skip = left(word(Line.l,1),3)                               07060004
            If Skip = 'RCF' Then Iterate                                07070004
            If Skip = 'KAO' Then Iterate                                07080004
            If Skip = 'Pro' Then Iterate                                07090004
            If Skip = 'Res' Then Iterate                                07100004
            If Skip = 'Nam' Then Iterate                                07110004
            Parse Var Line.l Name 14 Group,                             07120004
                                  27 Desired Actual Traps Recovery .    07130004
            j = j + 1                                                   07140004
            JNL.j = left(strip(Name), 12),                              07150004
                    "Status("Actual") Desired("Desired")"               07160004
            If Actual = 'START' Then Status = 1                         07170004
            End                                                         07180004
         If j = 0 Then Do                                               07190004
            JNL.1 = "Resource/Group name is invalid"                    07200004
            j = 1                                                       07210004
            Status = 0                                                  07220004
            End                                                         07230004
         JNL.0 = j                                                      07240004
         End                                                            07250004
                                                                        07260004
      Otherwise                                                         07270004
      JNL.0 = 1                                                         07280004
      JNL.1 = " n/a "                                                   07290004
      Status = 0                                                        07300004
      End                                                               07310004
                                                                        07320004
   Return Status                                                        07330004
                                                                        07340004
                                                                        07350004
IEA271I: Procedure expose Src. RXJID                                    07360010
                                                                        07370000
   RC = CCMD('CMS',    'TIME RESET')                                    07380006
   RC = CCMD('OCCUA',  'TIME RESET')                                    07390033
   RC = CCMD('OC5',    'TIME RESET')                                    07391033
   RC = CCMD('OM',     'TIME RESET')                                    07400006
   RC = CCMD('OM3',    'TIME RESET')                                    07401017
   RC = CCMD('ON',     'TIME RESET')                                    07410006
   RC = CCMD('ON3',    'TIME RESET')                                    07411017
   RC = CCMD('OS',     'TIME RESET')                                    07420006
   RC = CCMD('O2',     'TIME RESET')                                    07430006
   RC = CCMD('O25',    'TIME RESET')                                    07431033
   RC = CCMD('OVW',    'TIME RESET')                                    07440006
   RC = CCMD('AOMPOVI','TIME RESET')                                    07450030
   RC = CCMD('NMP',    'TIME')                                          07460006
   RC = CCMD('NM',     'TIME')                                          07470006
   RC = CCMD('ECICS*', 'CEMT PERFORM RESET')                            07480007
   RC = CCMD('PCICS*', 'CEMT PERFORM RESET')                            07490007
   RC = CCMD('TCICS*', 'CEMT PERFORM RESET')                            07500007
/* Call CheckOffsetChange*/                                             07510010
                                                                        07520007
                                                                        07530007
   Return                                                               07540005
                                                                        07550005
                                                                        07560005
CCMD: Procedure                                                         07570006
                                                                        07580006
   Parse Arg Name, Command                                              07590006
                                                                        07600006
   ASCB = RxASCB(left(Name,8), 'STC')                                   07610006
   If length(ASCB) > 1 Then Do                                          07620006
      Parse Var ASCB NL 2 ASCB                                          07630006
      Do Until length(ASCB) = 0                                         07640006
         Parse Var ASCB dlm 2 ASCB.JobName,                             07650006
                       (dlm)  ASCB.StepName,                            07660006
                       (dlm)  ASCB.ProcStep,                            07670006
                       (dlm)  ASCB.JobType,                             07680006
                       (dlm)  ASCB.Asid,                                07690006
                       (dlm)  ASCB.aASCB (dlm) . (NL) ASCB              07700029
         "OPER 'F "strip(ASCB.StepName)","Command"'"                    07710006
         End                                                            07720006
      End                                                               07730006
                                                                        07740006
   Return 0                                                             07750006
                                                                        07760006
                                                                        07770006
SetResource: Procedure expose Src. RXJID                                07780004
                                                                        07790003
   Parse Arg JN, JT, JF                                                 07800003
                                                                        07810003
   SrcExec = Src.Exec                                                   07820004
   RC = SHARVGET("SYSTEM", "AOM."RXJID".0")                             07830004
   If RC = 8 Then AOM.RXJID.0 = 0                                       07840004
                                                                        07850003
   j = AOM.RXJID.0 + 1                                                  07860004
   AOM.RXJID.0 = j                                                      07870004
   AOM.RXJID.j.JobName = JN                                             07880004
   AOM.RXJID.j.JobType = JT                                             07890004
   AOM.RXJID.j.JobFlag = JF                                             07900004
                                                                        07910003
   RC = SHARVPUT("SYSTEM", "AOM."RXJID".")                              07920004
                                                                        07930004
   Return                                                               07940003
                                                                        07950012
                                                                        07960012
GetDST2ST:                                                              07970012
                                                                        07980012
   RC = SHARVGET("SYSTEM", "AOM.Exec."Src.Exec".TOD.")                  07990012
   DST2ST = value("AOM.Exec."Src.Exec".TOD.ST")                         08000012
   Return                                                               08010012
                                                                        08020003
                                                                        08030003
GetST2DST:                                                              08040012
                                                                        08050012
   RC = SHARVGET("SYSTEM", "AOM.Exec."Src.Exec".TOD.")                  08060012
   ST2DST = value("AOM.Exec."Src.Exec".TOD.DST")                        08070012
   Return                                                               08080012
                                                                        08090012
                                                                        08100012
GetLastSundayOfMonth: Procedure                                         08110024
                                                                        08120024
   Parse Arg yyyy, Month                                                08130024
                                                                        08140024
   Month = right(Month, 2, '0')                                         08150024
   If Month = 12 Then Do                                                08160024
      NextMonth = '01'                                                  08170024
      yyyy = yyyy + 1                                                   08180024
      End                                                               08190024
   Else NextMonth = right(Month+1, 2, '0')                              08200024
   lom = date('S', date('B', yyyy !! NextMonth !! '01', 'S')-1, 'B')    08210024
   completeDays = date('B', lom, 'S') + 1                               08220024
   DayOfWeek = completeDays // 7                                        08221024
   lsom = date('Usa', completeDays - DayOfWeek - 1, 'B')                08222024
                                                                        08223024
   Return lsom                                                          08224024
                                                                        08230000
                                                                        08240000
O2C: Procedure                                                          08250011
                                                                        08260010
   Parse Arg Offset                                                     08270010
                                                                        08280010
   cOffset = right(format(Offset*sign(Offset),, 0),2,'0')":00"          08290010
   If Offset >= 0 Then cOffset = '+'cOffset                             08300010
                  Else cOffset = '-'cOffset                             08310010
                                                                        08320010
   Return cOffset                                                       08330010
                                                                        08340010
                                                                        08350010
DoWTO:                                                                  08360012
                                                                        08370012
   Call ZINFO " ", "ROUT(1) DESC(2,11,12)"                              08380012
   RC = value('AOM.Exec.'Src.Exec'.WTONR', RESULT)                      08390012
   RC = SHARVPUT("SYSTEM", "AOM.Exec."Src.Exec".WTONR")                 08400012
                                                                        08410012
   Return                                                               08420012
                                                                        08430012
                                                                        08440012
DOMLM: Procedure expose Src.                                            08450012
                                                                        08460012
   RC = SHARVGET("SYSTEM", "AOM.Exec."Src.Exec".WTONR")                 08470012
   If RC = 0 Then Do                                                    08480012
      "DOM" value("AOM.Exec."Src.Exec".WTONR")                          08490012
      RC = SHARVDEL("SYSTEM", "AOM.Exec."Src.Exec".WTONR")              08500012
      End                                                               08510012
   Return                                                               08520012
                                                                        08530012
                                                                        08540012
/*%INCLUDE AO$ERROR */                                                  08550000
                                                                        08560000
