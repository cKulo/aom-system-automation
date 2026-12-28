/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.33  2004.08.23   08:55:15.256737 */             00031033
/*                                                                      00040000
<help>                                                                  00041025
                                                                        00050000
   Provides an Operator interface to message                            00060000
   groups controled by MCF.                                             00070000
                                                                        00080000
   Activities:    START                                                 00090015
                  STOP                                                  00100015
                  MCF ...                                               00110007
                      REFRESH      group                                00111031
                      ADD          member!group                         00112033
                      DELETE       group                                00113031
                      DISABLE      group                                00114031
                      ENABLE       group                                00115031
                      INITIALIZE                                        00116007
                      REINITIALIZE                                      00116131
                      TERMINATE                                         00117007
                      SHOW         pattern                              00118031
                      STATUS       pattern                              00119031
                                                                        00119107
   To add a single new MCF$... member, enter AOM EX MCF$... to define   00119226
   all traps defined in the group, and then enter MCF ADD MCF$... to    00119326
   add and enable the traps                                             00119426
                                                                        00119526
</help>                                                                 00119625
*/                                                                      00120000
                                                                        00130000
/*%INCLUDE AO$EXC */                                                    00140000
/*%INCLUDE AO$TRACE */                                                  00150000
/*%INCLUDE AO$ARG */                                                    00160000
                                                                        00170000
Parse Upper Var Arg arg1 .                                              00180025
activity = arg1                                                         00190000
                                                                        00200000
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00210025
Call SYSVGET 'AOSYSID'                                                  00211025
                                                                        00220000
Select                                                                  00230025
/*%INCLUDE AO$HELP */                                                   00230125
   When abbrev('START',activity) Then Do                                00231025
      Call MCFInitialize                                                00250025
      End                                                               00260025
                                                                        00270000
   When abbrev('STOP',activity) Then Do                                 00271025
      Call MCFTerminate                                                 00290025
      End                                                               00300025
                                                                        00310000
   When activity = 'MCF' Then Do                                        00320025
      Call MCFCommandProcessor                                          00330025
      End                                                               00340025
                                                                        00350000
   Otherwise                                                            00360025
   If Src.Mode = "SUBROUTINE" Then Do                                   00370025
      aotext = "MCF "Arg                                                00380025
      Call MCFCommandProcessor                                          00390025
      End                                                               00400025
   Else Do                                                              00410025
      Queue "Exec" Src.Exec "does not support activity" activity        00420025
      End                                                               00430025
   End                                                                  00440025
                                                                        00450000
/*%INCLUDE AO$INFO */                                                   00451025
Return                                                                  00460025
                                                                        00470000
                                                                        00480000
MCFInitialize:                                                          00490000
                                                                        00500000
   "TRAP DEL("Src.TrapId"*)"                                            00530024
   "TRAP DEL(MCF$*)"                                                    00540000
   "TRAP ADD("Src.TrapId"COMMANDINTERFACE)",                            00550024
    "CMD('MCF *CMD')",                                                  00560000
    "ACTION('EX "Src.Exec" ''MCF''')",                                  00570024
    "SUPPRESS AOTRAP LOG",                                              00580029
    "ENABLE"                                                            00590000
   RC = SHARVDEL("SYSTEM","MCF.")                                       00600025
                                                                        00610000
   MCF.Groups = ''                                                      00620000
   RC = SHARVPUT("SYSTEM","MCF.Groups")                                 00621025
                                                                        00630000
   Call RXDIR 'AOM.LIB.EXEC' 'MCF$*'                                    00630125
   Do i = 1 to queued()                                                 00630225
      Parse Pull member .                                               00630325
      If substr(member,1,4) = 'MCF$' Then Do                            00630425
         If strip(substr(member,5)) >< '' Then Do                       00630525
            Signal off Error                                            00630725
            "EX "member                                                 00630819
/*%INCLUDE AO$EXCE */                                                   00630918
            End                                                         00631025
         End                                                            00631125
      End                                                               00631225
                                                                        01139100
   RC = SHARVGET("SYSTEM","MCF.")                                       01139225
                                                                        01139310
   Do i = 1 to words(MCF.Groups)                                        01280025
      Group = word(MCF.Groups,i)                                        01290025
      Call AddGroup(Group)                                              01300025
      End                                                               01310025
                                                                        01320000
   Return                                                               01330025
                                                                        01340000
                                                                        01350000
AddGroup: Procedure Expose MCF. Src.                                    01360025
                                                                        01370000
   Parse Upper Arg name StartOptions                                    01380025
                                                                        01390000
   Call GLBVGET 'AOTIME'                                                01391025
   Call SYSVGET 'AOSYSID'                                               01391125
                                                                        01392000
   MbrName = MCF.Group.name.Member                                      01393027
   StartTime = seconds(MCF.Group.name.Start)                            01400000
   EndTime = seconds(MCF.Group.name.Stop)                               01410000
   CurrentTime = seconds(AOTIME)                                        01420000
   If StartOptions = 'NOW' Then StartGrp = 'Y'                          01421025
                           Else StartGrp = 'N'                          01430025
                                                                        01440000
   If match(AOSYSID, MCF.Group.name.System) Then Do                     01441025
                                                                        01442000
      If zbetween(CurrentTime,,                                         01443031
                  StartTime,,                                           01444031
                  EndTime) > 0,                                         01445031
      Then StartGrp = 'Y'                                               01446031
                                                                        01447031
      If StartGrp = 'Y' Then Do                                         01630025
         "TRAP ADD("Src.TrapId"ADDGROUP"MCF.Group.name.Member")",       01640024
           "TOD(*)",                                                    01650000
           "ENABLE CATCHUP(1)",                                         01660000
           "ACTION('EX "MCF.Group.name.Member"')"                       01670000
         Queue left(MCF.Group.name.Member,8),                           01671027
               "Group("MCF.Member.MbrName.Group") added, enabled"       01671127
         End                                                            01680025
                                                                        01690000
      If StartTime = seconds('00:00:00') &,                             01700025
         EndTime = seconds('24:00:00') Then AlwaysActive = 'Y'          01710025
                                      Else AlwaysActive = 'N'           01710125
      If AlwaysActive = 'N' Then Do                                     01711025
         If StartTime ^= EndTime Then Do                                01712025
            If StartGrp = 'Y' Then options = "ENABLE"                   01720025
                              Else options = "ENABLE CATCHUP(1)"        01760025
            If StartTime = 0 Then StartTime = 1                         01770025
            If EndTime = 0 Then EndTime = 1                             01771025
            "TRAP ADD("Src.TrapId"START"MCF.Group.name.Member")",       01780024
              "TOD("StartTime")",                                       01790014
              options,                                                  01800014
              "INTERVAL(24:00:00)",                                     01810014
              "ACTION('OPER ''MCF ADD "name"''')"                       01820014
            "TRAP ADD("Src.TrapId"STOP"MCF.Group.name.Member")",        01830024
              "TOD("EndTime")",                                         01840014
              options,                                                  01850014
              "INTERVAL(24:00:00)",                                     01860014
              "ACTION('OPER ''MCF DEL "name"''')"                       01870014
            Queue left(MCF.Group.name.Member,8),                        01871027
                  "Group("MCF.Member.MbrName.Group") scheduled"         01872027
            End                                                         01880025
         End                                                            01880125
      End                                                               01881025
   Else Do                                                              01882025
      Queue left(MCF.Group.name.Member,8),                              01883027
            "Group("name") is not available on System" AOSYSID          01883127
      End                                                               01884025
                                                                        01890000
   Return                                                               01900025
                                                                        01910000
                                                                        01920000
MCFTerminate:                                                           01930000
                                                                        01940000
   "TRAP DEL("Src.TrapId"*)"                                            01950024
   "TRAP DEL(MCF$*)"                                                    01960000
   Return                                                               01970025
                                                                        01980000
                                                                        01990000
MCFCommandProcessor: Procedure Expose AOTEXT AOSYSID Src.               02000025
                                                                        02010000
   Parse Upper Var aotext . activity name .                             02020030
                                                                        02030000
   RC = SHARVGET("SYSTEM","MCF.")                                       02031025
                                                                        02032000
   Select                                                               02140025
/*%INCLUDE AO$HELP */                                                   02141030
      When abbrev('REFRESH',activity,3) Then Do                         02150031
         grps = 0                                                       02150131
         Do i = 1 to words(MCF.Groups)                                  02150231
            grp = word(MCF.Groups,i)                                    02150331
            If match(grp,name) Then Do                                  02150431
               mbr = MCF.Group.grp.Member                               02150631
               MCF.Group.grp.Status = 2                                 02150731
               RC = SHARVPUT("SYSTEM", "MCF.Group."grp".Status")        02150831
               Signal off Error                                         02150931
               "EXECDROP" mbr                                           02151031
             /*%INCLUDE AO$EXCE */                                      02151231
               Call AddGroup(grp)                                       02151331
               grps = grps + 1                                          02151531
               End                                                      02151831
            End                                                         02151931
         Queue grps "Group(s) refreshed"                                02152031
         End                                                            02160025
                                                                        02161000
      When abbrev('ADD',activity,1) Then Do                             02170030
         If left(name,4) = 'MCF$' Then Do                               02170132
            Call RXDIR 'AOM.LIB.EXEC' name                              02170232
            m = 0                                                       02170333
            Do queued()                                                 02170432
               Parse Pull mbr .                                         02170633
               If strip(substr(mbr,5)) >< '' Then Do                    02170733
                  m = m + 1                                             02170833
                  mbr.m = mbr                                           02170933
                  Signal off Error                                      02171032
                  "EXECDROP" mbr.m                                      02171132
                  "EX "mbr.m                                            02171232
                  /*%INCLUDE AO$EXCE */                                 02171332
                  End                                                   02171432
               End                                                      02171532
            mbr.0 = m                                                   02171632
                                                                        02171733
            RC = SHARVGET("SYSTEM","MCF.")                              02171933
            grps = 0                                                    02172033
            Do m = 1 to mbr.0                                           02172133
               mbr = mbr.m                                              02172233
               grp = MCF.Member.mbr.Group                               02172333
               Call AddGroup(grp)                                       02172433
               grps = grps + 1                                          02172533
               Queue "Group" grp "added"                                02172633
               End                                                      02172733
            Queue grps "Group(s) added"                                 02172833
            End                                                         02172933
                                                                        02173033
         Else Do                                                        02173133
            RC = SHARVGET("SYSTEM","MCF.")                              02173233
            grps = 0                                                    02173433
            Do i = 1 to words(MCF.Groups)                               02173533
               grp = word(MCF.Groups,i)                                 02173633
               If match(grp,name) Then Do                               02173733
                  If MCF.Group.grp.Status = 0 Then Do                   02174033
                     Call AddGroup(grp 'NOW')                           02180033
                     grps = grps + 1                                    02190033
                     Queue "Group" grp "added"                          02190133
                     End                                                02191033
                  Else Queue "Group" grp "is already added"             02200033
                  End                                                   02201033
               End                                                      02202033
            Queue grps "Group(s) added"                                 02203033
            End                                                         02210033
         End                                                            02210133
                                                                        02211000
      When abbrev('DELETE',activity,2) Then Do                          02220030
         grps = 0                                                       02220125
         Do i = 1 to words(MCF.Groups)                                  02221025
            grp = word(MCF.Groups,i)                                    02222025
            If match(grp,name) Then Do                                  02223025
               If MCF.Group.grp.Status > 0 Then Do                      02224025
                  "TRAP DELETE("MCF.Group.grp.Member"*)"                02225009
                  MCF.Group.grp.Status = 0                              02225309
                  RC = SHARVPUT("SYSTEM", "MCF.Group."grp".Status")     02225525
                  Queue "Group" grp "deleted"                           02225627
                  grps = grps + 1                                       02225725
                  End                                                   02225825
               Else Queue "Group" grp "is already deleted"              02225925
               End                                                      02226225
            End                                                         02227025
         Queue grps "Group(s) deleted"                                  02228025
         End                                                            02240025
                                                                        02241000
      When abbrev('DISABLE',activity,2) Then Do                         02250030
         grps = 0                                                       02250125
         Do i = 1 to words(MCF.Groups)                                  02251025
            grp = word(MCF.Groups,i)                                    02252025
            If match(grp,name) Then Do                                  02253025
               If MCF.Group.grp.Status = 4 Then Do                      02255125
                  "TRAP DISABLE("MCF.Group.grp.Member"*)"               02255209
                  MCF.Group.grp.Status = 3                              02255309
                  RC = SHARVPUT("SYSTEM", "MCF.Group."grp".Status")     02255425
                  Queue "Group" grp "disabled"                          02255527
                  grps = grps + 1                                       02255625
                  End                                                   02255725
               Else Queue "Group" grp "is not enabled"                  02255825
               End                                                      02256025
            End                                                         02257025
         Queue grps "Group(s) disabled"                                 02258025
         End                                                            02270025
                                                                        02271000
      When abbrev('ENABLE',activity,1) Then Do                          02280030
         grps = 0                                                       02280125
         Do i = 1 to words(MCF.Groups)                                  02281025
            grp = word(MCF.Groups,i)                                    02282025
            If match(grp,name) Then Do                                  02282125
               If MCF.Group.grp.Status = 3 Then Do                      02282225
                  "TRAP ENABLE("MCF.Group.grp.Member"*)"                02282309
                  MCF.Group.grp.Status = 4                              02282409
                  RC = SHARVPUT("SYSTEM", "MCF.Group."grp".Status")     02282525
                  Queue "Group" grp "enabled"                           02282627
                  grps = grps + 1                                       02282725
                  End                                                   02284025
               Else Queue "Group" grp "is not disabled"                 02284125
               End                                                      02284225
            End                                                         02284325
         Queue grps "Group(s) enabled"                                  02284425
         End                                                            02300025
                                                                        02301000
      When abbrev('INITIALIZE',activity,1) Then Do                      02310030
         Call MCFInitialize                                             02320025
         End                                                            02330025
                                                                        02331000
      When abbrev('REINITIALIZE',activity,3) Then Do                    02332031
         Signal off Error                                               02333031
         "EXECDROP MCF$*"                                               02334031
/*%INCLUDE AO$EXCE */                                                   02335031
         Call MCFInitialize                                             02336031
         End                                                            02337031
                                                                        02338031
      When abbrev('TERMINATE',activity,4) Then Do                       02340030
         Call MCFTerminate                                              02350025
         End                                                            02360025
                                                                        02360108
      When abbrev('SHOW',activity,2) Then Do                            02360230
         Do i = 1 to words(MCF.Groups)                                  02360325
            grp = word(MCF.Groups,i)                                    02360425
            If match(grp,name) Then Do                                  02360525
               If MCF.Group.grp.Status > 0 Then ,                       02360625
               "SHOW TRAP("MCF.Group.grp.Member"*)"                     02360708
      /*       "SHOW TRAP(MCF$"name"*)",                                02360808
                 "TITLE('------ List of TRAPS for group=&&FOUND.')",    02360908
                 "format('&&NAME &&STATUS   WTO(''&&TEXT'')')"*/        02361025
               End                                                      02361125
            End                                                         02361225
         End                                                            02361325
                                                                        02362000
      When abbrev('STATUS',activity,2) Then Do                          02370030
         GrpStatus.0 = ' Del'                                           02371222
         GrpStatus.1 = 'n/a'                                            02371308
         GrpStatus.2 = 'n/a'                                            02371408
         GrpStatus.3 = ' Dis'                                           02371522
         GrpStatus.4 = 'Ena'                                            02371622
         H = ''                                                         02371722
         H = overlay('Group',H,1)                                       02371825
         H = overlay('State',H,10)                                      02371925
         H = overlay('System',H,16)                                     02372025
         H = overlay('Start',H,30)                                      02372125
         H = overlay('Stop',H,36)                                       02372225
         H = overlay('Member',H,42)                                     02372325
         Queue H                                                        02372425
         Do i = 1 to words(MCF.Groups)                                  02372925
            grp = word(MCF.Groups,i)                                    02373025
            If match(grp,name) Then Do                                  02373125
               L = ''                                                   02373231
               L = overlay(grp,L,1)                                     02373331
               L = overlay(value("GrpStatus."MCF.Group.grp.Status),L,10)02373425
               L = overlay(MCF.Group.grp.System,L,16)                   02373531
               L = overlay(left(MCF.Group.grp.Start,5),L,30)            02373631
               L = overlay(left(MCF.Group.grp.Stop,5),L,36)             02373731
               L = overlay(MCF.Group.grp.Member,L,42)                   02373831
               Queue L                                                  02374225
               Call GLBVPUT 'LINE'i                                     02374925
               End                                                      02375025
            End                                                         02376025
         End                                                            02410025
      Otherwise Do                                                      02440025
         Queue "Invalid MCF function:" activity                         02441030
         End                                                            02442025
      End                                                               02450025
                                                                        02460000
   Return                                                               02470025
                                                                        02480000
/*%INCLUDE AO$ERROR */                                                  02490000
                                                                        02500000
