/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.11  2009.04.14   09:50:59.332832 */             00031010
/*                                                                      00040000
<help>                                                                  00042000
                                                                        00043000
   Use this REXX EXEC to define the Automations Phone Book in the       00050000
   SYSPLEX or SYSTEM Variable Pool.                                     00060000
                                                                        00090000
   Activities:    START   [ GLOBAL | LOCAL ]                            00100000
                  SET     [ GLOBAL | LOCAL ]                            00110000
                  SHOW    [ GLOBAL | LOCAL ]                            00130000
                  REFRESH                                               00131001
                  DELETE  [ GLOBAL | LOCAL ]                            00140000
</help>                                                                 00152000
*/                                                                      00160000
                                                                        00170000
/*%INCLUDE AO$EXC */                                                    00180000
/*%INCLUDE AO$TRACE */                                                  00190000
/*%INCLUDE AO$ARG */                                                    00200000
                                                                        00210000
Parse Upper Var Arg arg1 arg2 .                                         00220000
                                                                        00230000
If arg2 = '.' Then arg2 = ''                                            00240000
activity = space(arg1 arg2)                                             00250000
                                                                        00260000
Call SYSVGET 'AOSYSID', 'AOSUBSYS'                                      00270000
Call SYSVGET 'AOVSN', 'AORLS'                                           00271000
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00272000
                                                                        00273000
Select                                                                  00291300
/*%INCLUDE AO$HELP */                                                   00291400
   When activity = 'START GLOBAL',                                      00291500
      ! activity = 'START' Then Do                                      00291600
      RC = SHARVGET("SYSPLEX","AOM.User.0")                             00291800
      If RC = 8 Then Do                                                 00291900
         Call InitPhoneBook                                             00292000
         RC = ENQUEUE('AFOPER', Src.Exec, 'SYSTEMS', 'EXCL', 'WAIT')    00292100
         RC = SHARVPUT("SYSPLEX","AOM.SMS.","CKPT")                     02220500
         RC = SHARVPUT("SYSPLEX","AOM.User.","CKPT")                    02220600
         RC = SHARVPUT("SYSPLEX","AOM.Group.","CKPT")                   02220700
         End                                                            02220800
      AOM.PhoneBook.PoolName = 'SYSPLEX'                                02221000
      RC = SHARVPUT("SYSTEM","AOM.PhoneBook.PoolName","CKPT")           02222000
      End                                                               02500000
                                                                        02501000
   When activity = 'START LOCAL' Then Do                                02502000
      RC = SHARVGET("SYSTEM","AOM.User.0")                              02505000
      If RC = 8 Then Do                                                 02506000
         Call InitPhoneBook                                             02507000
         RC = ENQUEUE('AFOPER', Src.Exec, 'SYSTEMS', 'EXCL', 'WAIT')    02507100
         RC = SHARVPUT("SYSTEM","AOM.SMS.","CKPT")                      02508000
         RC = SHARVPUT("SYSTEM","AOM.User.","CKPT")                     02509000
         RC = SHARVPUT("SYSTEM","AOM.Group.","CKPT")                    02509100
         End                                                            02509200
      AOM.PhoneBook.PoolName = 'SYSTEM'                                 02509400
      RC = SHARVPUT("SYSTEM","AOM.PhoneBook.PoolName","CKPT")           02509500
      End                                                               02509600
                                                                        02509700
   When activity = 'SET GLOBAL' Then Do                                 02510500
      AOM.PhoneBook.PoolName = 'SYSPLEX'                                02510600
      RC = SHARVPUT("SYSTEM","AOM.PhoneBook.PoolName","CKPT")           02510700
      End                                                               02512000
                                                                        02877000
   When activity = 'SET LOCAL' Then Do                                  02877100
      AOM.PhoneBook.PoolName = 'SYSTEM'                                 02877200
      RC = SHARVPUT("SYSTEM","AOM.PhoneBook.PoolName","CKPT")           02877300
      End                                                               02877400
                                                                        02877500
   When activity = 'REFRESH' Then Do                                    02877601
      RC = ENQUEUE('AFOPER', Src.Exec, 'SYSTEMS', 'EXCL', 'WAIT')       02877701
      RC = SHARVGET("SYSTEM","AOM.PhoneBook.PoolName")                  02877801
/*    RC = SHARVDEL(AOM.PhoneBook.PoolName,"AOM.User.")                 02877909
      RC = SHARVDEL(AOM.PhoneBook.PoolName,"AOM.Group.")*/              02878009
      Call InitPhoneBook                                                02878101
      RC = SHARVPUT(AOM.PhoneBook.PoolName,"AOM.User.","CKPT")          02878208
      RC = SHARVPUT(AOM.PhoneBook.PoolName,"AOM.Group.","CKPT")         02878308
      Queue 'Refresh completed,' AOM.User.0 'User(s) and',              02878404
                                 AOM.Group.0 'Group(s) loaded'          02878504
      End                                                               02878604
                                                                        02878704
   When activity = 'DELETE GLOBAL' Then Do                              02878804
      RC = ENQUEUE('AFOPER', Src.Exec, 'SYSTEMS', 'EXCL', 'WAIT')       02878904
      RC = SHARVDEL("SYSPLEX","AOM.SMS.")                               02879004
      RC = SHARVDEL("SYSPLEX","AOM.User.")                              02879104
      RC = SHARVDEL("SYSPLEX","AOM.Group.")                             02879204
      End                                                               02879304
                                                                        02879404
   When activity = 'DELETE LOCAL' Then Do                               02879504
      RC = ENQUEUE('AFOPER', Src.Exec, 'SYSTEMS', 'EXCL', 'WAIT')       02879604
      RC = SHARVDEL("SYSTEM","AOM.SMS.")                                02879704
      RC = SHARVDEL("SYSTEM","AOM.User.")                               02879804
      RC = SHARVDEL("SYSTEM","AOM.Group.")                              02879904
      End                                                               02880004
                                                                        02880104
   When activity = 'SHOW GLOBAL' Then Do                                02880204
      call ListPhoneBook 'SYSPLEX'                                      02880304
      End                                                               02880404
                                                                        02880504
   When activity = 'SHOW LOCAL' Then Do                                 02880604
      call ListPhoneBook 'SYSTEM'                                       02880704
      End                                                               02880804
                                                                        02880904
   Otherwise                                                            02881004
      Call INFO "Exec" Src.Exec "does not support activity" activity    02881104
   End                                                                  02882000
                                                                        02890000
/*%INCLUDE AO$INFO */                                                   02890100
Return                                                                  02900000
                                                                        02910000
                                                                        02910100
ListPhoneBook: Procedure expose Src.                                    02910200
                                                                        02910300
   parse upper arg PoolName                                             02910400
                                                                        02910700
   RC = ENQUEUE('AFOPER', Src.Exec, 'SYSTEMS', 'SHR', 'WAIT')           02910800
/* RC = SHARVGET(PoolName,"AOM.SMS.")*/                                 02910901
   RC = SHARVGET(PoolName,"AOM.User.")                                  02911000
   RC = SHARVGET(PoolName,"AOM.Group.")                                 02911100
                                                                        02911200
/* Queue ' ' AOM.SMS.Service.0 'Service(s) available for Notification'  02911301
   Do b = 1 To AOM.SMS.Service.0                                        02911400
      Queue ''                                                          02911500
      Queue '   Name:    ' AOM.SMS.Service.b.Name                       02911600
      Queue '   Number:  ' AOM.SMS.Service.b.ServiceNumber              02911700
      Do a = 1 To AOM.SMS.Service.b.AreaCode.0                          02911800
         Queue '   AreaCode:' AOM.SMS.Service.b.AreaCode.a              02911900
         End                                                            02912000
      End                                                               02912100
*/                                                                      02912201
   Do g = 1 To AOM.Group.0                                              02912300
      Queue ''                                                          02912400
      Queue ' Group ----------- ('g')'                                  02912500
      Queue '   Name:        ' AOM.Group.g.Name                         02912600
      Queue '   Description: ' AOM.Group.g.Description                  02912700
      Do i = 1 To AOM.Group.g.Member.0                                  02913003
         Type = left(AOM.Group.g.Member.i.Token,1)                      02913103
         Select                                                         02913201
            When Type = 'U' Then Do                                     02913301
               u = value("AOM.User."AOM.Group.g.Member.i.Token)         02913803
               Queue ''                                                 02913901
               Queue '   User (' u ')   ' AOM.Group.g.Member.i.Status   02914001
               Queue '     Name:        ' AOM.User.i.DisplayAs          02914210
               Queue '     Job Title:   ' AOM.User.i.Office.JobTitle    02914310
               Queue '     Nick Name:   ' AOM.User.i.NickName           02914410
               Queue '     Tel (Office):' AOM.User.i.Office.Phone       02914510
               Queue '     eMail:       ' AOM.User.i.eMailAddr          02914610
               Queue '     Mobile:      ' AOM.User.i.Office.Mobile      02914710
               End                                                      02914801
            When Type = 'G' Then Do                                     02914901
               m = value("AOM.Group."AOM.Group.g.Member.i.Token)        02915003
               Queue '   Group (' m ')  '                               02915101
               Queue '     Name:        ' AOM.Group.m.Name              02915201
               Queue '     Description: ' AOM.Group.m.Description       02915301
               End                                                      02915401
            Otherwise                                                   02915501
            End                                                         02915601
         End                                                            02915701
      End                                                               02915801
                                                                        02915901
   Return                                                               02916000
                                                                        02916100
InitPhoneBook:                                                          02916200
                                                                        02916400
   HT = '05'x                                                           02916507
                                                                        02916600
   RemoteExec = 'CCqPUT CONTACTS'      /* used with ControlCenter */    02916700
   ReqTimeOut = 60                                                      02916800
                                                                        02918000
   Data = "REXX "RemoteExec ReqTimeOut                                  02919000
   RC = LNKCHECK('COM1')                                                02920000
   IF RC = -4 Then Do                                                   02930000
      "LINK START LINKID('COM1')"                                       02931000
      RC = LNKCHECK('COM1')                                             02932000
      End                                                               02933000
   If RC = 0 Then Do                                                    02934000
      RC = COMSDRCV('COM1', Data, 'EXEC',32760)                         02935000
      If RC = 0 ! RC = 4 Then Do                                        02936000
         Parse Var COMDATA.1 RC Contacts Data                           02937000
         Parse Var Data RS 2 Data                                       02938000
         u = 0                                                          02938100
         g = 0                                                          02938200
         Do Contacts                                                    02938300
            Parse Var Data Line (RS) Data                               02938400
            Parse Var Line GS 2 Type (GS),                              02938500
                                TypToken (GS) Line                      02938603
            Select                                                      02938700
               When Type = 'User' Then Do                               02938800
                  u = u + 1                                             02938900
                  AOM.User.TypToken = u                                 02939003
                  Parse Var Line AOM.User.u.FirstName         (GS),     02939100
                                 AOM.User.u.LastName          (GS),     02939200
                                 AOM.User.u.NickName          (GS),     02939300
                                 AOM.User.u.DisplayAs         (GS),     02939400
                                 AOM.User.u.eMailAddr         (GS),     02939500
                                 AOM.User.u.Home.Address      (GS),     02939600
                                 AOM.User.u.Home.City         (GS),     02939700
                                 AOM.User.u.Home.State        (GS),     02939800
                                 AOM.User.u.Home.Zip          (GS),     02939900
                                 AOM.User.u.Home.Country      (GS),     02940000
                                 AOM.User.u.Home.Phone        (GS),     02940100
                                 AOM.User.u.Home.Fax          (GS),     02940200
                                 AOM.User.u.Home.Mobile       (GS),     02940300
                                 AOM.User.u.Office.Company    (GS),     02940400
                                 AOM.User.u.Office.Address    (GS),     02940500
                                 AOM.User.u.Office.City       (GS),     02940600
                                 AOM.User.u.Office.State      (GS),     02940700
                                 AOM.User.u.Office.Zip        (GS),     02940800
                                 AOM.User.u.Office.Country    (GS),     02940900
                                 AOM.User.u.Office.JobTitle   (GS),     02941000
                                 AOM.User.u.Office.Department (GS),     02941100
                                 AOM.User.u.Office.Office     (GS),     02941200
                                 AOM.User.u.Office.Phone      (GS),     02941300
                                 AOM.User.u.Office.Fax        (GS),     02941400
                                 AOM.User.u.Office.Mobile     (GS),     02941500
                                 AOM.User.u.Office.Notes      (GS),     02941600
                                 AOM.User.u.Office.MemberOf   (GS),     02941700
                                       .                                02941800
                  End                                                   02942100
               When Type = 'Group' Then Do                              02942200
                  g = g + 1                                             02942300
                  AOM.Group.TypToken = g                                02942403
                  Parse Var Line AOM.Group.g.Name             (GS),     02942500
                                 AOM.Group.g.Description      (GS),     02942600
                                             Members          (GS),     02942700
                                 AOM.Group.g.Address          (GS),     02942800
                                 AOM.Group.g.City             (GS),     02942900
                                 AOM.Group.g.State            (GS),     02943000
                                 AOM.Group.g.Zip              (GS),     02943100
                                 AOM.Group.g.Country          (GS),     02943200
                                 AOM.Group.g.Phone            (GS),     02943300
                                 AOM.Group.g.Fax              (GS),     02943400
                                 AOM.Group.g.CheckOnDuty      (GS),     02943500
                                 AOM.Group.g.CheckAssign      (GS),     02943600
                                 AOM.Group.g.Notes            (GS),     02943700
                                       .                                02943800
                  m = 0                                                 02943900
                  IF AOM.Group.g.CheckOnDuty = 1 Then Do                02944002
                     AOM.Group.g.OnDuty = ''                            02944102
                     OD = 'Y'                                           02944202
                     End                                                02944302
                  Do while length(Members) > 0                          02944400
                     m = m + 1                                          02944500
                     Parse Var Members Mbr (HT) Members                 02944601
                     Parse Var Mbr AOM.Group.g.Member.m.Token,          02944703
                                   AOM.Group.g.Member.m.Status          02944801
                     IF AOM.Group.g.CheckOnDuty = 1 Then                02944902
                     If AOM.Group.g.Member.m.Status = 'OnDuty' Then Do  02945002
                        AOM.Group.g.OnDuty = space(AOM.Group.g.OnDuty,  02945103
                        value('AOM.User.'AOM.Group.g.Member.m.Token))   02945203
                        End                                             02945302
                     End                                                02945402
                  AOM.Group.g.Member.0 = m                              02945502
                  End                                                   02945602
               Otherwise                                                02945702
               End                                                      02945802
            End                                                         02945902
         AOM.User.0 = u                                                 02946002
         AOM.Group.0 = g                                                02946102
         End                                                            02946202
      End                                                               02946302
   Else Queue "Link COM1 is not active !"                               02946402
   Return                                                               02946502
                                                                        02946602
                                                                        02946702
/*%INCLUDE AO$ERROR */                                                  02947000
                                                                        02950000
