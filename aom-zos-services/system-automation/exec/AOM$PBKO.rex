/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.11  2005.08.01   14:12:43.812935 */             00031011
/*                                                                      00040000
<help>                                                                  00042005
                                                                        00043005
   Use this REXX EXEC to define the Automations Phone Book in the       00050000
   SYSPLEX or SYSTEM Variable Pool.                                     00060002
                                                                        00090000
   Activities:    START   [ GLOBAL | LOCAL ]                            00100002
                  SET     [ GLOBAL | LOCAL ]                            00110002
                  SHOW    [ GLOBAL | LOCAL ]                            00130005
                  DELETE  [ GLOBAL | LOCAL ]                            00140002
</help>                                                                 00152005
*/                                                                      00160000
                                                                        00170000
/*%INCLUDE AO$EXC */                                                    00180000
/*%INCLUDE AO$TRACE */                                                  00190000
/*%INCLUDE AO$ARG */                                                    00200000
                                                                        00210000
Parse Upper Var Arg arg1 arg2 .                                         00220001
                                                                        00230000
If arg2 = '.' Then arg2 = ''                                            00240001
activity = space(arg1 arg2)                                             00250001
                                                                        00260000
Call SYSVGET 'AOSYSID', 'AOSUBSYS'                                      00270001
Call SYSVGET 'AOVSN', 'AORLS'                                           00271001
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00272001
                                                                        00273000
Select                                                                  00291301
/*%INCLUDE AO$HELP */                                                   00291401
   When activity = 'START GLOBAL',                                      00291502
      ! activity = 'START' Then Do                                      00291602
      RC = SHARVGET("SYSPLEX","AOM.User.0")                             00291801
      If RC = 8 Then Do                                                 00291901
         Call InitPhoneBook                                             00292001
         RC = ENQUEUE('AFOPER', Src.Exec, 'SYSTEMS', 'EXCL', 'WAIT')    00292103
         RC = SHARVPUT("SYSPLEX","AOM.SMS.","CKPT")                     02220506
         RC = SHARVPUT("SYSPLEX","AOM.User.","CKPT")                    02220601
         RC = SHARVPUT("SYSPLEX","AOM.Group.","CKPT")                   02220701
         End                                                            02220801
      AOM.PhoneBook.PoolName = 'SYSPLEX'                                02221000
      RC = SHARVPUT("SYSTEM","AOM.PhoneBook.PoolName","CKPT")           02222001
      End                                                               02500001
                                                                        02501000
   When activity = 'START LOCAL' Then Do                                02502001
      RC = SHARVGET("SYSTEM","AOM.User.0")                              02505001
      If RC = 8 Then Do                                                 02506001
         Call InitPhoneBook                                             02507001
         RC = ENQUEUE('AFOPER', Src.Exec, 'SYSTEMS', 'EXCL', 'WAIT')    02507103
         RC = SHARVPUT("SYSTEM","AOM.SMS.","CKPT")                      02508006
         RC = SHARVPUT("SYSTEM","AOM.User.","CKPT")                     02509001
         RC = SHARVPUT("SYSTEM","AOM.Group.","CKPT")                    02509101
         End                                                            02509201
      AOM.PhoneBook.PoolName = 'SYSTEM'                                 02509401
      RC = SHARVPUT("SYSTEM","AOM.PhoneBook.PoolName","CKPT")           02509501
      End                                                               02509601
                                                                        02509701
   When activity = 'SET GLOBAL' Then Do                                 02510502
      AOM.PhoneBook.PoolName = 'SYSPLEX'                                02510600
      RC = SHARVPUT("SYSTEM","AOM.PhoneBook.PoolName","CKPT")           02510701
      End                                                               02512001
                                                                        02877000
   When activity = 'SET LOCAL' Then Do                                  02877102
      AOM.PhoneBook.PoolName = 'SYSTEM'                                 02877202
      RC = SHARVPUT("SYSTEM","AOM.PhoneBook.PoolName","CKPT")           02877302
      End                                                               02877402
                                                                        02877502
   When activity = 'DELETE GLOBAL' Then Do                              02877602
      RC = ENQUEUE('AFOPER', Src.Exec, 'SYSTEMS', 'EXCL', 'WAIT')       02877703
      RC = SHARVDEL("SYSPLEX","AOM.SMS.")                               02877806
      RC = SHARVDEL("SYSPLEX","AOM.User.")                              02877901
      RC = SHARVDEL("SYSPLEX","AOM.Group.")                             02878001
      End                                                               02878101
                                                                        02878200
   When activity = 'DELETE LOCAL' Then Do                               02878302
      RC = ENQUEUE('AFOPER', Src.Exec, 'SYSTEMS', 'EXCL', 'WAIT')       02878403
      RC = SHARVDEL("SYSTEM","AOM.SMS.")                                02878506
      RC = SHARVDEL("SYSTEM","AOM.User.")                               02878602
      RC = SHARVDEL("SYSTEM","AOM.Group.")                              02878702
      End                                                               02878802
                                                                        02878902
   When activity = 'SHOW GLOBAL' Then Do                                02879003
      call ListPhoneBook 'SYSPLEX'                                      02879103
      End                                                               02879203
                                                                        02879303
   When activity = 'SHOW LOCAL' Then Do                                 02879403
      call ListPhoneBook 'SYSTEM'                                       02879503
      End                                                               02879803
                                                                        02879903
   Otherwise                                                            02880003
      Call INFO "Exec" Src.Exec "does not support activity" activity    02880103
   End                                                                  02881003
                                                                        02890000
/*%INCLUDE AO$INFO */                                                   02890108
Return                                                                  02900001
                                                                        02910000
                                                                        02910102
ListPhoneBook: Procedure expose Src.                                    02910203
                                                                        02910302
   parse upper arg PoolName                                             02910403
                                                                        02910702
   RC = ENQUEUE('AFOPER', Src.Exec, 'SYSTEMS', 'SHR', 'WAIT')           02910803
   RC = SHARVGET(PoolName,"AOM.SMS.")                                   02910906
   RC = SHARVGET(PoolName,"AOM.User.")                                  02911002
   RC = SHARVGET(PoolName,"AOM.Group.")                                 02911102
                                                                        02911202
   Queue ' ' AOM.SMS.Service.0 'Service(s) available for Notification'  02911306
   Do b = 1 To AOM.SMS.Service.0                                        02911406
      Queue ''                                                          02911503
      Queue '   Name:    ' AOM.SMS.Service.b.Name                       02911606
      Queue '   Number:  ' AOM.SMS.Service.b.ServiceNumber              02911706
      Do a = 1 To AOM.SMS.Service.b.AreaCode.0                          02911806
         Queue '   AreaCode:' AOM.SMS.Service.b.AreaCode.a              02911906
         End                                                            02912006
      End                                                               02912106
                                                                        02912206
   Do g = 1 To AOM.Group.0                                              02912306
      Queue ''                                                          02912406
      Queue ' Group ----------- ('g')'                                  02912506
      Queue '   Name:        ' AOM.Group.g.Name                         02912606
      Queue '   Description: ' AOM.Group.g.Description                  02912706
      Do u = 1 To AOM.Group.g.User.0                                    02913003
         Queue ''                                                       02913103
         Queue '   User (' u ')'                                        02913203
         Queue '     Name:        ' AOM.User.u.Name                     02913303
         Queue '     Description: ' AOM.User.u.Description              02913403
         Queue '     Nick Name:   ' AOM.User.u.NickName                 02913503
         Queue '     Tel (Office):' AOM.User.u.Office.Voice             02913606
         Queue '     eMail:       ' AOM.User.u.Office.eMail             02913806
         Do m = 1 To AOM.User.u.Mobile.0                                02914006
            Queue '     Mobile ('m'):' AOM.User.u.Mobile.m.Voice1       02914306
            End                                                         02914803
         End                                                            02914902
      End                                                               02915002
                                                                        02915102
   Return                                                               02915902
                                                                        02916002
InitPhoneBook:                                                          02916102
                                                                        02916202
   AOM.SMS.Service.0 = 1                                                02916306
   AOM.SMS.Service.1.Name           = "A1SMS"                           02916406
   AOM.SMS.Service.1.Description    = "A1 SMS Service Center"           02916506
   AOM.SMS.Service.1.ServiceNumber = "0900664914"                       02916606
   AOM.SMS.Service.1.AreaCode.0     = "4"                               02916706
   AOM.SMS.Service.1.AreaCode.1     = "+43 664"  /*  A1         */      02916810
   AOM.SMS.Service.1.AreaCode.2     = "+43 676"  /*  t-mobile   */      02916910
   AOM.SMS.Service.1.AreaCode.3     = "+43 699"  /*  one        */      02917010
   AOM.SMS.Service.1.AreaCode.4     = "+43 650"  /*  telering   */      02917110
                                                                        02918006
                                                                        02919501
   AOM.Group.0 = 4                                                      02919601
   g = 1                                                                02919703
   AOM.Group.g.Name        = "ITSOC"                                    02919811
   AOM.Group.g.Description = "System Engineering and Production"        02919912
   AOM.Group.g.User.0      = 8                                          02920013
   AOM.Group.g.User.1      = 1                                          02920103
   AOM.Group.g.User.2      = 2                                          02920203
   AOM.Group.g.User.3      = 3                                          02920303
   AOM.Group.g.User.4      = 4                                          02920403
   AOM.Group.g.User.5      = 5                                          02920503
   AOM.Group.g.User.6      = 6                                          02920603
   AOM.Group.g.User.7      = 7                                          02920703
   AOM.Group.g.User.7      = 8                                          02920813
                                                                        02921013
   g = 2                                                                02921113
   AOM.Group.g.Name        = "ITSOCSD"                                  02921213
   AOM.Group.g.Description = "ITSOC Standby Duty"                       02921313
   AOM.Group.g.User.0      = 2                                          02921407
   AOM.Group.g.User.1      = 1                                          02921507
   AOM.Group.g.User.2      = 2                                          02921610
                                                                        02921701
   g = 3                                                                02921803
   AOM.Group.g.Name        = "ONCALL-MVS"                               02921903
   AOM.Group.g.Description = "MVS Oncall Standby Duty"                  02922003
   AOM.Group.g.User.0      = 1                                          02922103
   AOM.Group.g.User.1      = 1                                          02922203
   AOM.Group.g.ValidUser   = '1 2'                                      02922310
                                                                        02922401
   g = 4                                                                02922503
   AOM.Group.g.Name        = "ONCALL-UNIX"                              02922603
   AOM.Group.g.Description = "UNIX Oncall Standby Duty"                 02922703
   AOM.Group.g.User.0      = 1                                          02922803
   AOM.Group.g.User.1      = 6                                          02922903
   AOM.Group.g.ValidUser   = '6 7'                                      02923003
                                                                        02923101
   AOM.User.0 = 8                                                       02924513
                                                                        02924607
   u = 1                                                                02924707
   AOM.User.u.Name                  = "Kulovits"                        02924807
   AOM.User.u.Description           = "Christian Kulovits / ITSOC"      02924911
   AOM.User.u.NickName              = "KUL"                             02925007
   AOM.User.u.Office.eMail          = "Christian.Kulovits@aua.com"      02925107
   AOM.User.u.Office.Voice          = "05 1766 1557"                    02925207
   AOM.User.u.Office.Fax            = "05 1766 51557"                   02925306
   AOM.User.u.Mobile.0              = 1                                 02925410
   AOM.User.u.Mobile.1.Provider     = "ONE"                             02925506
   AOM.User.u.Mobile.1.Voice1       = "+43 699 17662816"                02925610
   AOM.User.u.Mobile.1.Voice2       = "+43 699 27662816"                02925710
   AOM.User.u.Mobile.1.VoiceBox     = "+43 699 37662816"                02925810
   AOM.User.u.Mobile.1.Fax          = "+43 699 47662816"                02925910
   AOM.User.u.Mobile.1.Data         = "+43 699 57662816"                02926010
   AOM.User.u.Mobile.1.eMail        = "4369917662816@i-one.at"          02926107
                                                                        02926907
   u = 2                                                                02929307
   AOM.User.u.Name                  = 
   AOM.User.u.Description           = 
   AOM.User.u.NickName              = 
   AOM.User.u.Office.eMail          = 
   AOM.User.u.Office.Voice          = 
   AOM.User.u.Mobile.0              = 
   AOM.User.u.Mobile.1.Provider     = 
   AOM.User.u.Mobile.1.Voice1       = 
   AOM.User.u.Mobile.1.Voice2       = 
   AOM.User.u.Mobile.1.VoiceBox     = 
   AOM.User.u.Mobile.1.Fax          = 
   AOM.User.u.Mobile.1.Data         = 
   AOM.User.u.Mobile.1.eMail        = 
                                      
   u = 3                              
   AOM.User.u.Name                  = 
   AOM.User.u.Description           = 
   AOM.User.u.NickName              = 
   AOM.User.u.Office.eMail          = 
   AOM.User.u.Office.Voice          = 
   AOM.User.u.Mobile.0              = 
   AOM.User.u.Mobile.1.Provider     = 
   AOM.User.u.Mobile.1.Voice1       = 
   AOM.User.u.Mobile.1.Voice2       = 
   AOM.User.u.Mobile.1.VoiceBox     = 
   AOM.User.u.Mobile.1.Fax          = 
   AOM.User.u.Mobile.1.Data         = 
   AOM.User.u.Mobile.1.eMail        = 
                                      
   u = 4                              
   AOM.User.u.Name                  = 
   AOM.User.u.Description           = 
   AOM.User.u.NickName              = 
   AOM.User.u.Office.eMail          = 
   AOM.User.u.Office.Voice          = 
   AOM.User.u.Mobile.0              = 
   AOM.User.u.Mobile.1.Provider     = 
   AOM.User.u.Mobile.1.Voice1       = 
   AOM.User.u.Mobile.1.Voice2       = 
   AOM.User.u.Mobile.1.VoiceBox     = 
   AOM.User.u.Mobile.1.Fax          = 
   AOM.User.u.Mobile.1.Data         = 
   AOM.User.u.Mobile.1.eMail        = 
                                      
   u = 5                              
   AOM.User.u.Name                  = 
   AOM.User.u.Description           = 
   AOM.User.u.NickName              = 
   AOM.User.u.Office.eMail          = 
   AOM.User.u.Office.Voice          = 
   AOM.User.u.Mobile.0              = 
   AOM.User.u.Service.0             = 
                                      
   u = 6                              
   AOM.User.u.Name                  = 
   AOM.User.u.Description           = 
   AOM.User.u.NickName              = 
   AOM.User.u.Office.eMail          = 
   AOM.User.u.Office.Voice          = 
   AOM.User.u.Mobile.0              = 
   AOM.User.u.Mobile.1.Provider     = 
   AOM.User.u.Mobile.1.Voice1       = 
   AOM.User.u.Mobile.1.Voice2       = 
   AOM.User.u.Mobile.1.VoiceBox     = 
   AOM.User.u.Mobile.1.Fax          = 
   AOM.User.u.Mobile.1.Data         = 
   AOM.User.u.Mobile.1.eMail        = 
                                      
   u = 7                              
   AOM.User.u.Name                  = 
   AOM.User.u.Description           = 
   AOM.User.u.NickName              = 
   AOM.User.u.Office.eMail          = 
   AOM.User.u.Office.Voice          = 
   AOM.User.u.Mobile.0              = 
   AOM.User.u.Mobile.1.Provider     = 
   AOM.User.u.Mobile.1.Voice1       = 
   AOM.User.u.Mobile.1.Voice2       = 
   AOM.User.u.Mobile.1.VoiceBox     = 
   AOM.User.u.Mobile.1.Fax          = 
   AOM.User.u.Mobile.1.Data         = 
   AOM.User.u.Mobile.1.eMail        = 
                                      
   u = 8                              
   AOM.User.u.Name                  = 
   AOM.User.u.Description           = 
   AOM.User.u.NickName              = 
   AOM.User.u.Office.eMail          = 
   AOM.User.u.Office.Voice          = 
   AOM.User.u.Mobile.0              = 0                                 02938307
                                                                        02938407
   Return                                                               02938507
                                                                        02938607
                                                                        02938707
/*%INCLUDE AO$ERROR */                                                  02939007
                                                                        02940000
