/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00040000
                                                                        00050000
                                                                        00060000
*/                                                                      00070000
                                                                        00080000
/*%INCLUDE AO$EXC */                                                    00090000
/*%INCLUDE AO$TRACE */                                                  00100000
/*%INCLUDE AO$ARG */                                                    00110000
                                                                        00120000
Parse Upper Var Arg arg1 arg2 arg3 .                                    00130012
                                                                        00140000
If arg2 = '.' Then arg2 = ''                                            00150009
activity = space(arg1 arg2)                                             00160009
                                                                        00170000
Call GLBVGET 'AOTTYPE'                                                  00180029
Call SYSVGET 'AOSYSID'                                                  00190049
                                                                        00200001
If AOTTYPE = 'CMD',                                                     00201046
 ! AOTTYPE = 'TOD' Then Do                                              00202046
   Select                                                               00220021
      When activity = 'START' Then Do                                   00230021
         RC = SHARVDEL("SYSTEM","RSV."Src.Exec".")                      00240039
         "TRAP DEL("Src.TrapId"*)"                                      00250040
                                                                        00260021
         "TRAP ADD("Src.TrapId"AOM000A)",                               00270041
          "WTO('!AOM000A *')",                                          00280021
          "ACTION('EX "Src.Exec" ''EXEC''')",                           00290021
          "LOG",                                                        00300021
          "ENABLE"                                                      00310021
                                                                        00320021
         "TRAP ADD("Src.TrapId"AOM000I)",                               00330041
          "WTO('!AOM000I *')",                                          00340021
          "SUP ENA NORETAIN NOLOG NOHCOPY"                              00350044
         End                                                            00360021
                                                                        00370021
      When activity = 'STOP' Then Do                                    00380021
         RC = SHARVDEL("SYSTEM","RSV."Src.Exec".")                      00390039
         "TRAP DEL("Src.TrapId"*)"                                      00400040
         End                                                            00410021
                                                                        00420021
      When activity = 'CLEANUP MATCH' Then Do                           00430027
         Call CleanupMatch arg3                                         00440027
         End                                                            00450027
                                                                        00460027
      Otherwise                                                         00470027
      Call INFO "Exec" Src.Exec "does not support activity" activity    00480027
      End                                                               00490027
   End                                                                  00500012
                                                                        00510023
                                                                        00520023
If AOTTYPE = 'COM' Then Do                                              00530028
                                                                        00540029
   Call GLBVGET 'AOCLNTID', 'AOMATNUM'                                  00550029
   Parse Upper Var Arg arg1 arg2 Data                                   00560029
                                                                        00570029
   If arg2 = '.' Then arg2 = ''                                         00580029
   activity = space(arg1 arg2)                                          00590029
                                                                        00600029
   Select                                                               00610029
                                                                        00620029
      When activity = 'EXEC RCFCMD' Then Do                             00630029
         Parse Var Data dlm 2 JobName (dlm),                            00640029
                              JobId   (dlm),                            00650029
                              Command (dlm),                            00660029
                              Timeout (dlm),                            00670029
                              Seconds (dlm),                            00680029
                              Default (dlm)                             00690029
                                                                        00700029
         LinkId = "SYSID("AOCLNTID")"                                   00710029
         COMReply = ""                                                  00720029
                                                                        00730029
         Call SetupMatch AOMATNUM                                       00740029
         Call PerformRCFCMD Command,,                                   00750029
                            AOSYSID,,                                   00760029
                            Timeout,,                                   00770029
                            Seconds,,                                   00780029
                            Default                                     00790029
                                                                        00800029
         "TRAP DEL("Src.TrapId!!AOMATNUM"*)"                            00810040
         RC = SHARVDEL("SYSTEM","RSV."Src.Exec"."AOMATNUM".")           00820039
                                                                        00830029
         RC = COMSDRCV(, COMReply, 'DATARPLY')                          00840029
         End                                                            00850029
                                                                        00860029
      Otherwise                                                         00870029
      Reply = "Exec" Src.Exec "does not support activity" activity      00880029
      RC = COMSDRCV(, Reply, 'DATARPLY')                                00890029
      End                                                               00900029
   End                                                                  00910029
                                                                        00920029
                                                                        00930029
If AOTTYPE = 'WTO' Then Do                                              00940029
                                                                        00950029
   Call GLBVGET 'AOSID', 'AOTEXT', 'AOMATNUM', 'AOWTONO'                00960029
   Call GLBVGET 'AOJNAME', 'AOJOBID', 'AOJTYPE', 'AOASID'               00970029
                                                                        00980029
   LinkId = ""                                                          00990029
   JobName = AOJNAME                                                    01000029
   JobId = AOJOBID                                                      01010029
                                                                        01020029
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                01030029
                         Else Parse Var AOTEXT msgid .                  01040029
   mlwto = GLBVGET('AOTXT#')                                            01050029
   If mlwto = 1 Then Do i = 2 To AOTXT#                                 01060029
      Call 'GLBVGET' 'AOTXT'i, 'NOTRUNC'                                01070029
      say value('AOTXT'i)                                               01080036
      AOTEXT = AOTEXT !! value('AOTXT'i)                                01081036
      End                                                               01090021
   Else Do                                                              01091029
      /* Ignore WTO if not multi line WTO !! */                         01091129
      Return                                                            01091229
      End                                                               01092029
                                                                        01100021
   Select                                                               01110021
      When activity = 'EXEC' Then Do                                    01120021
         Call ParseCommand                                              01130023
         Call SetupMatch AOMATNUM                                       01140023
         Call PerformRequest                                            01150021
         "TRAP DEL("Src.TrapId!!AOMATNUM"*)"                            01160040
         RC = SHARVDEL("SYSTEM","RSV."Src.Exec"."AOMATNUM".")           01170039
         End                                                            01180021
                                                                        01190021
      When activity = 'WTO MATCH' Then Do                               01200021
         Call AddWTONum arg3                                            01210021
         End                                                            01220021
                                                                        01230021
      When activity = 'CLEANUP MATCH' Then Do                           01240021
         Call CleanupMatch arg3                                         01250021
         End                                                            01260021
                                                                        01270021
      Otherwise                                                         01280021
      Call INFO "Exec" Src.Exec "does not support activity" activity    01290021
      End                                                               01300021
   End                                                                  01310021
                                                                        01320012
Return                                                                  01330012
                                                                        01340012
                                                                        01350012
SetupMatch:                                                             01360012
                                                                        01370012
   Parse Arg MatchId                                                    01380012
                                                                        01390012
   RC = SHARVDEL("SYSTEM","RSV."Src.Exec"."MatchId".")                  01400039
   "TRAP DEL("Src.TrapId !! MatchId"õ*)"                                01420047
                                                                        01430012
   "TRAP ADD("Src.TrapId !! MatchId"õWTO)",                             01440047
    "WTO('!AOM001? *')",                                                01450012
    "ACTION('EX "Src.Exec" ''WTO MATCH "MatchId"''')",                  01460012
    "DESC(2)",                                                          01490012
    "AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID)",                           01500048
    "LOG",                                                              01510012
    "ENABLE"                                                            01520012
                                                                        01530012
   "TRAP ADD("Src.TrapId !! MatchId"õWTOR)",                            01540047
    "WTO('## !AOM001? * "JobName JobId" *')",                           01550029
    "ACTION('EX "Src.Exec" ''WTO MATCH "MatchId"''')",                  01560013
    "AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID)",                           01590048
    "LOG",                                                              01600013
    "ENABLE"                                                            01610013
                                                                        01620013
   If AOTTYPE = 'WTO' Then Do                                           01630029
      "TRAP ADD("Src.TrapId !! MatchId"õIEF404I)",                      01640047
       "WTO('IEF404I *')",                                              01650029
       "ACTION('EX "Src.Exec" ''CLEANUP MATCH "MatchId"''')",           01660029
       "ASID("AOASID")",                                                01670029
       "JOBNAME("AOJNAME")",                                            01680029
       "LOG",                                                           01690029
       "ENABLE"                                                         01700029
                                                                        01710029
      "TRAP ADD("Src.TrapId !! MatchId"õIEF450I)",                      01720047
       "WTO('IEF450I *')",                                              01730029
       "ACTION('EX "Src.Exec" ''CLEANUP MATCH "MatchId"''')",           01740029
       "ASID("AOASID")",                                                01750029
       "JOBNAME("AOJNAME")",                                            01760029
       "LOG",                                                           01770029
       "ENABLE"                                                         01780029
      End                                                               01790029
                                                                        01800013
   Return                                                               01810013
                                                                        01820013
                                                                        01830013
CleanupMatch:                                                           01840013
                                                                        01850013
   Parse Arg MatchId                                                    01860013
                                                                        01870013
   "AF CANCEL("MatchId")"                                               01880013
   "TRAP DEL("Src.TrapId!!MatchId"õ*)"                                  01890047
   SrcExec = Src.Exec                                                   01900013
   RC = SHARVGET("SYSTEM","RSV."Src.Exec"."MatchId".WTONO")             01910039
   If RC = 0 Then Do i = 1 to words(RSV.SrcExec.MatchId.WTONO)          01920013
      "DOM" word(RSV.SrcExec.MatchId.WTONO,i)                           01930013
      End                                                               01940013
                                                                        01950013
   RC = SHARVDEL("SYSTEM","RSV."Src.Exec"."MatchId".")                  01960039
   Return                                                               01970013
                                                                        01980013
                                                                        01990013
AddWTONum:                                                              02000013
                                                                        02010013
   Parse Arg MatchId                                                    02020013
                                                                        02030013
   SrcExec = Src.Exec                                                   02040013
   RSV.SrcExec.MatchId.WTONO = ''                                       02050013
                                                                        02060013
   RC = enqueue('AFOPER', SrcExec!!MatchId, 'STEP', 'EXCL', 'WAIT')     02070013
   RC = SHARVGET("SYSTEM","RSV."Src.Exec"."MatchId".WTONO")             02080039
   RSV.SrcExec.MatchId.WTONO = RSV.SrcExec.MatchId.WTONO AOWTONO        02090013
   RC = SHARVPUT("SYSTEM","RSV."Src.Exec"."MatchId".WTONO")             02100039
   RC = dequeue('AFOPER', SrcExec!!MatchId, 'STEP')                     02110013
                                                                        02120013
   Return                                                               02130013
                                                                        02140013
                                                                        02150013
ParseCommand:                                                           02160023
                                                                        02170013
/*                                                                      02180013
     !AOM000A TYPE(RCFCMD) ENVIRONMENT(SY1)                             02190025
              CMD('RCF STOP DSNC') TIMEOUT(600) PROMPT(60 W)            02200014
*/                                                                      02210013
   Number   = "0123456789"                                              02220013
   RemoteId = ""                                                        02230025
                                                                        02240013
   CmdBuf = subword(AOTEXT,2)                                           02250019
   Parse Var CmdBuf p "TYPE(" Type ")" s                                02260019
   CmdBuf = p s                                                         02270019
   Parse Var CmdBuf p "ENVIRONMENT(" Environment ")" s                  02280019
   CmdBuf = p s                                                         02290019
   Parse Var CmdBuf p "CMD('" Command "')" s                            02300019
   CmdBuf = p s                                                         02310019
   Parse Var CmdBuf p "TIMEOUT(" Timeout ")" s                          02320019
   CmdBuf = p s                                                         02330019
   Parse Var CmdBuf p "PROMPT(" Seconds Default")" s                    02340019
   CmdBuf = p s                                                         02350019
   Parse Var CmdBuf p "LIST(" List")" s                                 02360019
   CmdBuf = p s                                                         02370019
   Parse Var CmdBuf p "SUPPRESS(" Suppress")" s                         02380019
   CmdBuf = p s                                                         02390019
                                                                        02400018
   Select                                                               02410018
      When List = '' Then List = 'INFO'                                 02420018
      When List = 'INFO' Then Nop                                       02430017
      When List = 'ERROR' Then Nop                                      02440017
      Otherwise                                                         02450017
      Call ModifyAbend JobName, 999,,                                   02460029
           'Invalid LIST value'                                         02470018
      Return                                                            02480017
      End                                                               02490017
                                                                        02500017
   Select                                                               02510018
      When Suppress = '' Then Suppress = 'Y'                            02520018
      When Suppress = 'Y' Then Nop                                      02530018
      When Suppress = 'N' Then Nop                                      02540018
      Otherwise                                                         02550018
      Call ModifyAbend JobName, 999,,                                   02560029
           'Invalid SUPPRESS value'                                     02570018
      Return                                                            02580018
      End                                                               02590018
                                                                        02600018
   If Command = '' Then Do                                              02610018
      Call ModifyAbend JobName, 999,,                                   02620029
           'Missing CMD'                                                02630018
      End                                                               02640018
                                                                        02650018
   If Timeout = '' Then Timeout = 60                                    02660018
   If verify(Timeout, Number) > 0 Then Do                               02670018
      Call ModifyAbend JobName, 999,,                                   02680029
           'Syntax Error, invalid TIMEOUT Value:' Timeout               02690018
      Return                                                            02700018
      End                                                               02710018
   If Timeout > 1800 Then Do                                            02720018
      Call ModifyAbend JobName, 999,,                                   02730029
           'Invalid TIMEOUT value: range exceeded'                      02740018
      Return                                                            02750018
      End                                                               02760018
                                                                        02770018
   If Seconds = '' Then Seconds = 0                                     02780018
   Else Do                                                              02790018
      If verify(Seconds, Number) > 0 Then Do                            02800018
         Call ModifyAbend JobName, 999,,                                02810029
              'Syntax Error, invalid PROMPT value:' Seconds             02820018
         Return                                                         02830018
         End                                                            02840018
      If Seconds < 5 ! ,                                                02850018
         Seconds > 3600 ,                                               02860018
      Then Do                                                           02870018
         Call ModifyAbend JobName, 999,,                                02880029
              'Invalid PROMPT value: range exceeded'                    02890018
         Return                                                         02900018
         End                                                            02910018
      End                                                               02920018
   If Default = '' Then Default = 'Y'                                   02930018
                                                                        02940018
   Return                                                               02950023
                                                                        02960023
                                                                        02970023
PerformRequest:                                                         02980024
                                                                        02990024
   Select                                                               03000023
      When Type = '' Then Do                                            03010019
         Call ModifyAbend JobName, 999,,                                03020029
              'Missing TYPE'                                            03030019
         Return                                                         03040019
         End                                                            03050019
                                                                        03060019
      When Type = 'RCFCMD' Then Do                                      03070019
         Call PerformRCFCMD Command,,                                   03080019
                            Environment,,                               03090025
                            Timeout,,                                   03100019
                            Seconds,,                                   03110029
                            Default                                     03120029
         End                                                            03130019
                                                                        03140019
      When Type = 'CEMT' Then Do                                        03150019
         If Environment = '' Then Do                                    03160019
            Call ModifyAbend JobName, 999,,                             03170029
                 'Missing ENVIRONMENT'                                  03180019
            Return                                                      03190019
            End                                                         03200019
         Call PerformCEMT Command,,                                     03210019
                          Environment,,                                 03220019
                          List,,                                        03230019
                          Timeout,,                                     03240019
                          Seconds                                       03250029
         End                                                            03260019
                                                                        03270019
      When Type = 'MVSCMD' Then Do                                      03280019
         Call PerformMVSCMD Command,,                                   03290019
                            Environment,,                               03291029
                            Timeout                                     03300019
         End                                                            03310019
                                                                        03320019
      Otherwise                                                         03330019
      Call ModifyAbend JobName, 999,,                                   03340029
           'Invalid TYPE '                                              03350019
      Return                                                            03360019
      End                                                               03370019
                                                                        03380019
   Return                                                               03390018
                                                                        03400018
                                                                        03410018
PerformMVSCMD:                                                          03420018
                                                                        03430018
   Signal off Error                                                     03431035
                                                                        03432035
   Parse Arg Command, Environment, Timeout                              03440029
                                                                        03450018
   Select                                                               03452029
      When Environment = '*' Then Environment = AOSYSID                 03453029
      When Environment = ''  Then Environment = AOSYSID                 03454029
      When Environment = AOSYSID Then Nop                               03455051
      Otherwise                                                         03459129
      RC = LNKCHECK(Environment)                                        03459235
      Select                                                            03459335
         When RC = 0 Then NOP                                           03459435
         When RC = 8 Then Do                                            03459935
            RCode = RC                                                  03460035
            RText = 'Link' Environment 'is not active'                  03460135
            If Seconds > 0,                                             03460235
               Then Call PromptOperator RCode, RText                    03460335
               Else Call ModifyStop JobName, RCode, RText               03460435
            Return                                                      03460550
            End                                                         03460635
         Otherwise                                                      03460735
         Call ModifyAbend JobName, 999,,                                03460835
              'Invalid Environment' Environment '; LNKCKECK rc'RC       03460935
         Return                                                         03461050
         End                                                            03461135
      End                                                               03461535
                                                                        03461635
   RC = REDIRECT("line.", "*")                                          03462018
   "OPER '"Command"' RESP TIMEOUT("Timeout") SYSID("Environment")"      03470029
   If RC = 0 Then Do                                                    03471035
      Call ModifyEcho JobName, copies('-',80)                           03490029
      Do i = 1 to line.0 by 1                                           03500019
         Call ModifyEcho JobName, line.i                                03510029
         End                                                            03520019
      Call ModifyEcho JobName, copies('-',80)                           03530029
      End                                                               03540019
   Else Do                                                              03541035
      Call ModifyAbend JobName, 999,,                                   03541135
           'OPER Command failed, rc'RC                                  03541235
      End                                                               03542035
   Call ModifyStop JobName, 0                                           03550029
                                                                        03560019
   Return                                                               03570019
                                                                        03580019
                                                                        03590019
PerformCEMT:                                                            03600019
                                                                        03610019
   Parse Arg Command, Environment, List, Timeout, Seconds               03620019
   Command = space(Command)                                             03630019
                                                                        03640019
                                                                        03650019
   RCode = 4                                                            03660019
   RText = ''                                                           03670019
   RCsel = POVISEL(Environment, Environment)                            03680019
   If RCsel = 4 Then Do                                                 03690019
      "WAIT SECONDS(2)"                                                 03691043
      Call POVIEND                                                      03710019
      RCsel = POVISEL(Environment, Environment)                         03720019
      End                                                               03730019
   If RCsel = 0 Then Do                                                 03740019
      Call POVIKEY 'CLEAR'                                              03750019
      Call POVITYPE 'HOME', Command                                     03760019
      Call POVIKEY 'ENTER'                                              03770019
                                                                        03780019
      Do until More = 'N'                                               03790019
         More = 'N'                                                     03800019
         Call 'GLBVGET' 'LINE#'                                         03810019
         Do i = 1 To line#                                              03820019
            Call 'GLBVGET' 'LINE'i, 'NOTRUNC'                           03830019
            line = value('LINE'i)                                       03840019
   /*       Queue left(line,132)*/                                      03850019
            If i >= 20 Then,                                            03860019
               If Substr(line,1,2) = ' +' Then Do                       03870019
               More = 'Y'                                               03880019
               MoreKey = 'PF11'                                         03890019
               End                                                      03900019
            If i >= 21 Then Do                                          03910019
               If Substr(line,1,5) = '   E ' Then Do                    03920019
                  Parse Var line ' E ' Resp                             03930019
                  RText = Resp                                          03940019
                  Rcode = 8                                             03950019
                  End                                                   03960019
               End                                                      03970019
            If i >= 21 Then Do                                          03980019
               If Substr(line,1,12) = '   MESSAGES:' Then Do            03990019
                  Parse Var line 'MESSAGES:' s 'SEVERE' e 'ERROR' .     04000019
                  Rcode = 8                                             04010019
                  More = 'Y'                                            04020019
                  MoreKey = 'PF9'                                       04030019
                  End                                                   04040019
               End                                                      04050019
            If i >= 23 Then Do                                          04060019
               If Substr(line,1,12) = '   RESPONSE:' Then Do            04070019
                  Parse Var line 'RESPONSE:' Resp 'TIME:' .             04080019
                  If Resp >< '' Then Do                                 04090019
                     RText = Resp                                       04100019
                     If Resp = 'NORMAL' Then Rcode = 0                  04110019
                                        Else Rcode = 8                  04120019
                     End                                                04130019
                  End                                                   04140019
               End                                                      04150019
            Queue line                                                  04160019
            End                                                         04170019
         If More = 'Y' Then Do                                          04180019
            Call POVIKEY MoreKey                                        04190019
            End                                                         04200019
         End                                                            04210019
                                                                        04220019
      Call POVIKEY 'PF3'                                                04230019
      Call POVIKEY 'CLEAR'                                              04240019
      Call POVITYPE 'HERE','CESF LOGO'                                  04250019
      Call POVIKEY 'ENTER'                                              04260019
      "WAIT SECONDS(2)"                                                 04261043
      Call POVIEND                                                      04280019
                                                                        04290019
      if List = 'INFO',                                                 04300019
      ! (List = 'ERROR' & Rcode > 0) Then Do                            04310019
         Call ModifyEcho JobName, copies('-',80)                        04320029
         Do queued()                                                    04330019
            Pull line                                                   04340019
            Call ModifyEcho JobName, line                               04350029
            End                                                         04360019
         Call ModifyEcho JobName, copies('-',80)                        04370029
         End                                                            04380019
      End                                                               04390019
   Else Do                                                              04400019
      RCode = RCsel                                                     04410019
      RText = 'Error in POVISEL, RC='RCsel                              04420052
      End                                                               04430019
                                                                        04440019
   If Rcode > 4 & Seconds > 0,                                          04450019
      Then Call PromptOperator RCode, RText                             04460019
      Else Call ModifyStop JobName, RCode, RText                        04470029
                                                                        04480019
   Return                                                               04490019
                                                                        04500019
                                                                        04510019
PerformRCFCMD:                                                          04520019
                                                                        04530019
   Parse Arg Command, Environment, Timeout, Seconds, Default            04540029
   Parse Upper Var Command . Activity Resource Qualifier .              04550019
                                                                        04560019
   Select                                                               04570025
      When Environment = '*' Then Environment = AOSYSID                 04580029
      When Environment = ''  Then Environment = AOSYSID                 04590029
      When Environment = 'SY1' Then Nop                                 04600025
      When Environment = 'SY2' Then Nop                                 04610025
      When Environment = 'SY3' Then Nop                                 04620025
      When Environment = 'SY4' Then Nop                                 04630025
      When Environment = 'SY5' Then Nop                                 04640025
      Otherwise                                                         04650025
      Call ModifyAbend JobName, 999,,                                   04660029
           'Invalid Environment' Environment                            04670025
      End                                                               04680025
                                                                        04690026
   If AOTTYPE >< 'COM' Then Do                                          04700029
      If Environment >< AOSID Then Do                                   04710029
         RemoteId = AOSID"."AOMATNUM                                    04720029
         VarPrefix = "RSV."Src.Exec"."RemoteId"."                       04730029
         CmdPrefix = "RO "Environment",AOM"                             04740029
         CmdBuffer = "EX "Src.Exec" 'EXEC RCFCMD",                      04750029
                     "/" !! JobName !! "/" !! ,                         04760029
                            JobId   !! "/" !! ,                         04770029
                            Command !! "/" !! ,                         04780029
                            Timeout !! "/" !! ,                         04790029
                            Seconds !! "/" !! ,                         04800029
                            Default !! "/'"                             04810029
         RC = LNKCHECK(Environment)                                     04820029
         If RC = 0 Then Do                                              04830029
            RC = COMSDRCV(Environment, CmdBuffer, 'EXEC', 256)          04840029
            If RC = 0 Then Do                                           04850029
               Parse Var COMDATA.1 COMReply COMData                     04860029
               Select                                                   04870029
                  When ComReply = 'PROMPT' Then Do                      04880029
                     Parse Var COMDATA RCode RText                      04890029
                     Call PromptOperator RCode, RText                   04900029
                     End                                                04910029
                  When ComReply = 'STOP' Then Do                        04911029
                     Parse Var COMDATA RCode RText                      04912029
                     Call ModifyStop JobName, RCode, RText              04913029
                     End                                                04914029
                  When ComReply = 'ABEND' Then Do                       04915029
                     Parse Var COMDATA ACode AText                      04916029
                     Call ModifyAbend JobName, ACode, AText             04917029
                     End                                                04918029
                  Otherwise                                             04920029
                  Call ModifyStop JobName, 0,,                          04930029
                       COMDATA.1                                        04940029
                  End                                                   04950029
               End                                                      04960029
            Else Do                                                     04970029
               Call ModifyStop JobName, 16,,                            04980029
                    "COMSDRCV Error, RC="RC                             04990029
               End                                                      05000029
            End                                                         05010029
         Else Do                                                        05020029
            Call ModifyStop JobName, 16,,                               05030029
                 "Link" Environment "not Ready !!"                      05040029
            End                                                         05050029
         Exit                                                           05060029
         End                                                            05070029
      End                                                               05080029
                                                                        05090029
/* TrapIdPrefix = Src.TrapId !! AOJTYPE !! AOJNAME !! AOJOBID           05100041
   "TRAP DEL("TrapIdPrefix"*)"                                          05110019
                                                                        05120019
   "TRAP ADD("TrapidPrefixJOBID"AOM000A)",                              05130019
    "WTO('!AOM000A *')",                                                05140019
    "ACTION('EX "Src.Exec"')",                                          05150019
    "LOG",                                                              05160019
    "ENABLE" */                                                         05170019
                                                                        05180019
   RC = SHARVGET("SYSTEM","AOM.WTO.")                                   05190019
                                                                        05200023
   Select                                                               05210019
      When Activity = 'START' Then Do                                   05220019
         Msg.Success = AOM.Wto.MsgPrefix'403I RCFEVENT' Resource        05230019
         Msg.Failure = AOM.Wto.MsgPrefix'403E RCFEVENT' Resource        05240019
         End                                                            05250019
      When Activity = 'STOP' Then Do                                    05260019
         Msg.Success = AOM.Wto.MsgPrefix'404I RCFEVENT' Resource        05270019
         Msg.Failure = AOM.Wto.MsgPrefix'404E RCFEVENT' Resource        05280019
         End                                                            05290019
      Otherwise Do                                                      05300019
         RC = REDIRECT("line.", "*")                                    05310019
         "OPER '"Command"' RESP "                                       05320023
         Do i = 1 to line.0                                             05330019
            Call ModifyEcho JobName, line.i                             05340029
            End                                                         05350019
         Call ModifyStop JobName, 0                                     05360029
         Return                                                         05370019
         End                                                            05380019
      End                                                               05390019
/* Msg.Error = 'KAO02017 Resource' Resource */                          05400019
/*                                                                      05410019
KAO02013 Request STOP ignored. Resource T4 is unrecoverable and must be 05411047
reset. (KAORRCFF)                                                       05412047
   KAO02013 Request EVENT ignored. Resource TEST is unrecoverable       05420019
   and must be reset. (KAORREVF)                                        05430019
   KAO09010 Requested resource TEST1 not found.                         05440019
   KAO02017 Resource LLA already in START state. Event cancelled.       05441037
     (KAORRRSF)                                                         05442037
*/                                                                      05450019
   Msg.2017  = AOM.Wto.MsgPrefix'2017 Resource' Resource                05460019
/* KAO02017  = 'KAO02017 Resource' Resource */                          05461033
   KAO02017  = 'KAO02017 *' Resource                                    05462033
   Msg.Error = AOM.Wto.MsgPrefix'000E'                                  05470019
/* KAO02013  = 'KAO02013 * Resource' Resource */                        05480033
   KAO02013  = 'KAO02013 *' Resource                                    05481033
/* KAO09010  = 'KAO09010 Requested resource' Resource */                05490033
   KAO09010  = 'KAO09010 *' Resource                                    05491033
                                                                        05500019
   Do Retry = 1 To 2                                                    05501047
      "WAIT WTO('"Msg.Success" *',",                                    05510047
               "'"Msg.Failure" *',",                                    05520047
               "'"KAO02017" *',",                                       05531047
               "'"Msg.Error" *',",                                      05540047
               "'"KAO02013" *',",                                       05550047
               "'"KAO09010" *')",                                       05560047
           "AFTER('OPER ''"Command"''')",                               05570047
           "SECONDS("Timeout")"                                         05580047
                                                                        05590047
      RC = GLBVGET('AOCASE')                                            05600047
                                                                        05610047
      Select                                                            05620047
         When AOCASE=1 Then Do                                          05630047
            Call ModifyStop JobName, 0,,                                05640047
                 'Request completed successfully'                       05650047
            End                                                         05660047
         When AOCASE=2 Then Do                                          05670047
            Text = 'RCF' Activity Resource 'failed.',                   05680047
                   'See AF/Operator log'                                05681047
            If Seconds > 0 Then Call PromptOperator 8, Text             05690047
            Else Call ModifyStop JobName, 8, Text                       05700047
            End                                                         05710047
         When AOCASE=3 Then Do                                          05720047
            Call ModifyStop JobName, 4,,                                05730047
                 'Resource already in' Activity 'state.',               05740047
                 'Command cancelled'                                    05741047
            End                                                         05750047
         When AOCASE=4 Then Do                                          05760047
            Call ModifyStop JobName, 20,,                               05770047
                 'Error in REXX Exec 'Src.Exec                          05780047
            End                                                         05790047
         When AOCASE = 5 Then Do                                        05800047
            Text = 'RCF' Activity Resource 'failed.',                   05810047
                   'Resource is unrecoverable'                          05820047
            If Retry = 1 Then Do                                        05821047
               RC=GLBVGET('AOWTTEXT')                                   05821147
               Parse Var AOWTTEXT . 'Resource' ResourceName .           05821247
               "WAIT WTO('KAO01104 *')",                                05821447
                    "AFTER('OPER ''RCF RESET "ResourceName" YES''')",   05822047
                    "SECONDS(30)"                                       05822147
               RC = GLBVGET('AOCASE')                                   05822247
               If AOCASE = 1 Then Iterate                               05822347
               End                                                      05822547
            If Seconds > 0 Then Call PromptOperator 8, Text             05830047
            Else Call ModifyStop JobName, 8, Text                       05840047
            End                                                         05851047
         When AOCASE=6 Then Do                                          05860047
            Text = 'RCF' Activity Resource 'failed.',                   05870047
                   'Resource not found'                                 05880047
            If Seconds > 0 Then Call PromptOperator 8, Text             05890047
            Else Call ModifyStop JobName, 8, Text                       05900047
            End                                                         05910047
         When AOCASE=11 Then Do   /* time out */                        05920047
            Text = 'RCF' Activity Resource 'has timed out'              05930047
            If Seconds > 0 Then Call PromptOperator 12, Text            05940047
            Else Call ModifyStop JobName, 12, Text                      05950047
            End                                                         05960047
         Otherwise                                                      05970047
         Call ModifyAbend JobName, 999,,                                05980047
              'AOCASE' AOCASE 'not supported in REXX Exec'Src.Exec      05990047
         End                                                            06000047
      Leave                                                             06000147
      End                                                               06001047
                                                                        06010019
   Return                                                               06020019
                                                                        06030019
                                                                        06040019
ModifyEcho:                                                             06050019
                                                                        06060019
   Parse Arg JobName, Text                                              06070029
                                                                        06080019
   if Text = '' & Suppress = 'Y' Then Return                            06090019
                                                                        06100019
/* Text = ZQUOTE("'"Text"'") */                                         06110019
   Text = ZQUOTE(Text)                                                  06120019
   ModifyCommand = strip(left("F "JobName",ECHO" Text,126))             06130025
   "OPER '"ModifyCommand"' "LinkId                                      06140029
   Return                                                               06150019
                                                                        06160019
                                                                        06170019
ModifyStop:                                                             06180019
                                                                        06190019
   Parse Arg JobName, ReturnCode, Text                                  06200029
                                                                        06210019
   If AOTTYPE = 'COM' Then Do                                           06211029
      COMReply = 'STOP' ReturnCode Text                                 06212029
      Return                                                            06213029
      End                                                               06214029
                                                                        06215029
   ModifyCommand = "F "JobName",STOP RC("ReturnCode")"                  06220025
   If Text >< '' Then Do                                                06230019
      Text = ZQUOTE(strip(left(Text,126-length(ModifyCommand)-9)))      06240025
      Text = "TEXT('"Text"')"                                           06250019
      Text = ZQUOTE(Text)                                               06260019
      ModifyCommand = ModifyCommand Text                                06270025
      End                                                               06280019
   "OPER '"ModifyCommand"' "LinkId                                      06290029
   Return                                                               06300019
                                                                        06310019
                                                                        06320019
ModifyAbend:                                                            06330019
                                                                        06340019
   Parse Arg JobName, AbendCode, Text                                   06350029
                                                                        06360019
   If AOTTYPE = 'COM' Then Do                                           06361029
      COMReply = 'ABEND' AbendCode Text                                 06362029
      Return                                                            06363029
      End                                                               06364029
                                                                        06365029
   ModifyCommand = "F "JobName",ABEND CODE("AbendCode")"                06370025
   If Text >< '' Then Do                                                06380019
      Text = "TEXT('"strip(left(Text,126-length(ModifyCommand)-9))"')"  06390025
      Text = ZQUOTE(Text)                                               06400019
      ModifyCommand = ModifyCommand Text                                06410025
      End                                                               06420019
   "OPER '"ModifyCommand"' "LinkId                                      06430029
   Return                                                               06440019
                                                                        06450019
                                                                        06460019
PromptOperator:                                                         06470019
                                                                        06480019
   Parse Arg ReturnCode, Text.2                                         06490019
                                                                        06500019
   If AOTTYPE = 'COM' Then Do                                           06510029
      COMReply = 'PROMPT' ReturnCode Text.2                             06520029
      Return                                                            06530029
      End                                                               06540029
                                                                        06541029
   Text.1 = "Automation failed for job" JobName JobId                   06550030
   Text.3 = "Should Job" JobName JobId "fail? "                         06560029
   Text.W = Text.3 "(Yes/No)"                                           06570019
   Text.3 = Text.3 "(Yes/No/Wait);   "Default" after "Seconds" secs"    06580019
                                                                        06590019
   Do i = 1 to 2                                                        06600019
      Text.i = ZQUOTE(Text.i)                                           06610019
      Call ModifyEcho JobName, Text.i                                   06620029
      "WTO '"ZQUOTE(Text.i)"'",                                         06630019
           "MSGID(!AOM001E)",                                           06640019
           "WTONO(WTONO)",                                              06650019
           "ROUT(1)",                                                   06660019
           "DESC(2)"                                                    06670019
      Call GLBVGET 'WTONO'                                              06680019
      WTONO.i = WTONO                                                   06690019
      End                                                               06700019
   Text.3 = ZQUOTE(Text.3)                                              06710019
   Call ModifyEcho JobName, Text.3                                      06720029
                                                                        06730019
   WTOR.status = '?'                                                    06740019
   Do Until WTOR.status = 'ok'                                          06750019
      "WTOR '"Text.3"'",                                                06760019
            "MSGID(!AOM001A)",                                          06770019
            "ROUT(1)",                                                  06780019
            "DESC(2)",                                                  06790019
            "REPLY(REPLY)",                                             06800019
            "TIMEOUT("Seconds",'"Default"')"                            06810019
                                                                        06820019
      Call GLBVGET 'REPLY'                                              06830019
      Upper REPLY                                                       06840019
                                                                        06850019
      REPLY = left(REPLY,1)                                             06860019
      If Default = REPLY Then TEXT.4 = 'Operator request or timeout'    06870019
                         Else TEXT.4 = 'Operator request'               06880019
      Select                                                            06890019
         When REPLY = 'Y' Then Do                                       06900019
            WTOR.status = 'ok'                                          06910019
            Call ModifyStop JobName, 8, TEXT.4                          06920029
            End                                                         06930019
         When REPLY = 'N' Then Do                                       06940019
            WTOR.status = 'ok'                                          06950019
            Call ModifyStop JobName, 4, Text.4                          06960029
            End                                                         06970019
         When REPLY = 'W' Then Do                                       06980019
            Call ModifyEcho JobName,,                                   06990029
                 'Wait request received from operator'                  07000019
            Text.W = ZQUOTE(Text.W)                                     07010019
            Call ModifyEcho JobName, Text.W                             07020029
            Do Until WTOR.status = 'ok'                                 07030019
               "WTOR '"Text.W"'",                                       07040019
                     "MSGID(!AOM001A)",                                 07050019
                     "ROUT(1)",                                         07060019
                     "DESC(2)",                                         07070019
                     "REPLY(REPLY)"                                     07080019
                                                                        07090019
               Call GLBVGET 'REPLY'                                     07100019
               Upper REPLY                                              07110019
                                                                        07120019
               REPLY = left(REPLY,1)                                    07130019
               Select                                                   07140019
                  When REPLY = 'Y' Then Do                              07150019
                     WTOR.status = 'ok'                                 07160019
                     Call ModifyStop JobName, 8, TEXT.4                 07170029
                     End                                                07180019
                  When REPLY = 'N' Then Do                              07190019
                     WTOR.status = 'ok'                                 07200019
                     Call ModifyStop JobName, 4, Text.4                 07210029
                     End                                                07220019
                  Otherwise                                             07230019
                  "WTO 'Invalid Reply'",                                07240019
                       "MSGID(!AOM000I)",                               07250019
                       "ROUT(1)"                                        07260019
                  End                                                   07270019
               End                                                      07280019
            End                                                         07290019
         Otherwise                                                      07300019
         "WTO 'Invalid Reply'",                                         07310019
              "MSGID(!AOM000I)",                                        07320019
              "ROUT(1)"                                                 07330019
         End                                                            07340019
      End                                                               07350019
   Do i = 1 to 2                                                        07360019
      "DOM" WTONO.i                                                     07370019
      End                                                               07380019
                                                                        07390019
   Return                                                               07400019
                                                                        07410019
/*%INCLUDE AO$ERROR */                                                  07420019
                                                                        07430002
