/* Rexx */                                                              00010001
                                                                        00013101
      AOM.Group.0 = 2                                                   00013200
      AOM.Group.1.Name                 = "ZDDC"                         00013300
      AOM.Group.1.Description          = "System Engineering Central",  00013400
                                         "Systems"                      00013500
      AOM.Group.1.User.0               = 4                              00013600
      AOM.Group.1.User.1               = 1                              00013700
      AOM.Group.1.User.2               = 2                              00013800
      AOM.Group.1.User.3               = 3                              00013900
      AOM.Group.1.User.4               = 4                              00014000
                                                                        00014100
      AOM.Group.2.Name                 = "ZDDCSD"                       00014200
      AOM.Group.2.Description          = "ZDDC Standby Duty"            00014300
      AOM.Group.2.User.0               = 1                              00014400
      AOM.Group.2.User.1               = 1                              00014500
                                                                        00014600
      AOM.User.0 = 4                                                    00014700
      AOM.User.1.Name                  = "Kulovits"                     00014800
      AOM.User.1.Description           = "Christian Kulovits / ZDDC"    00014900
      AOM.User.1.NickName              = "KUL"                          00015000
      AOM.User.1.Office                = "1766 1557"                    00015100
/*    AOM.User.1.Home                  = ""                             00015200
      AOM.User.1.OfficeFax             = "1766 51557"                   00015300
      AOM.User.1.MobileVoice           = "0664 1443682"                 00015400
      AOM.User.1.MobileVoiceBox        = "0664 77 1443682"              00015500
      AOM.User.1.MobileData            = "0664 1478934"                 00015600
      AOM.User.1.MobileFax             = "0664 1478933" */              00015700
      AOM.User.1.Email                 = "Christian.Kulovits@aua.com"   00015801
      AOM.User.1.NetOffice             = "+436641443682@netoffice.at"   00015900
      AOM.User.1.Service.0             = 2                              00016000
      AOM.User.1.Service.1.Name        = "A1-SMS"                       00016100
      AOM.User.1.Service.1.Number      = "1443682"                      00016200
      AOM.User.1.Service.2.Name        = "CallMe"                       00016300
      AOM.User.1.Service.2.Number      = "9106340"                      00016400
                                                                        00016500
      AOM.User.2.Name                  = 
      AOM.User.2.Description           = 
      AOM.User.2.NickName              = 
      AOM.User.2.Email                 = 
      AOM.User.2.Service.0             = 
      AOM.User.2.Service.1.Name        = 
      AOM.User.2.Service.1.Number      = 
      AOM.User.2.Service.2.Name        = 
      AOM.User.2.Service.2.Number      = 
                                         
      AOM.User.3.Name                  = 
      AOM.User.3.Description           = 
      AOM.User.3.NickName              = 
      AOM.User.3.Email                 = 
      AOM.User.3.Service.0             = 
      AOM.User.3.Service.1.Name        = 
      AOM.User.3.Service.1.Number      = 
      AOM.User.3.Service.2.Name        = 
      AOM.User.3.Service.2.Number      = 
                                         
      AOM.User.4.Name                  = 
      AOM.User.4.Description           = 
      AOM.User.4.NickName              = 
      AOM.User.4.Service.0             = 
      AOM.User.4.Service.1.Name        = 
      AOM.User.4.Service.1.Number      = 
                                                                        00019200

exit                                                                    00019703
                                                                        00019803
                                                                        00019903
VerifyEmailDestination: procedure expose AOM.                           00020003
   parse arg NameList                                                   00020203
   NameList = space(NameList,,',')                                      00020303
   NameList = ChangeAll(NameList, ',(', '(')                            00020403
   NameList = ChangeAll(NameList, '),', ') ')                           00020503
   NameList = ChangeAll(NameList, ',,', ',')                            00020604
                                                                        00020704
   cp = 1                                                               00020804
   do forever                                                           00020904
      bb = pos('(', substr(NameList,cp))                                00021004
      if bb = 0 then do                                                 00021104
         Namelist = substr(Namelist,1,cp-1) !! ,                        00021204
                    translate(substr(NameList,cp),' ',',')              00021304
         leave                                                          00021404
         end                                                            00021504
      eb = pos(')', substr(NameList,bb))                                00021604
      sc = pos(',', substr(NameList,cp))                                00021704
      select                                                            00021804
         when sc < bb then do                                           00021904
            Namelist = overlay(' ', Namelist, cp+sc-1)                  00022004
            end                                                         00022104
         when sc+cp-1 > bb+eb then do                                   00022204
            Namelist = overlay(' ', Namelist, cp+sc-1)                  00022304
            cp = cp+sc                                                  00022404
            end                                                         00022504
         otherwise                                                      00022604
         cp = bb+eb                                                     00022704
         end                                                            00022804
      if cp >= length(Namelist) then leave                              00022904
      end                                                               00023004
                                                                        00023104
   namel = ''                                                           00023203
   do until length(NameList) = 0                                        00023303
      parse var NameList p1 NameList                                    00023403
      if pos('@', p1) > 0 then do                                       00023503
         namel = namel p1                                               00023603
         end                                                            00023703
      else do                                                           00023803
         parse var p1 p1o '(' p1p ')' .                                 00024003
         if p1o = '' then p1o = 'eMAil'                                 00024104
         if p1p = '' then do                                            00024204
            p1p = p1o                                                   00024304
            p1o = 'eMail'                                               00024404
            end                                                         00024504
         p1p = translate(p1p, ' ', ',')                                 00024603
         do i = 1 to words(p1p)                                         00024703
            iGrp = Searchlist("AOM.Group.", "Name", word(p1p,i))        00024803
            if iGrp > 0 then do                                         00024903
               do iGrpUsr = 1 to AOM.Group.iGrp.User.0                  00025003
                  iUsr = AOM.Group.iGrp.User.iGrpUsr                    00025103
                  if symbol("AOM.User."iUsr.p1o) = "VAR" then do        00025203
                     n = value("AOM.User."iUsr.p1o)                     00025303
                     namel = namel n                                    00025403
                     end                                                00025503
                  else do                                               00025603
                     say "Requested Service" p1o,                       00025703
                         "is not available for User" AOM.User.iUsr.Name 00025803
                     end                                                00025903
                  end                                                   00026003
               end                                                      00026103
            else do                                                     00026203
               iUsr = SearchList("AOM.User.", "NickName", word(p1p,i))  00026303
               if iUsr > 0 then do                                      00026403
                  if symbol("AOM.User."iUsr.p1o) = "VAR" then do        00026503
                     n = value("AOM.User."iUsr.p1o)                     00026603
                     namel = namel n                                    00026703
                     end                                                00026803
                  else do                                               00026903
                     say "Requested Service" p1o,                       00027003
                         "is not available for User" AOM.User.iUsr.Name 00027103
                     end                                                00027203
                  end                                                   00027303
               end                                                      00027403
            end                                                         00027503
         end                                                            00027603
      end                                                               00027703
                                                                        00027803
/* Now delete all duplicates from the list */                           00027903
                                                                        00028003
   do i = 1 by 1                                                        00028103
      w = word(namel,i)                                                 00028203
      do forever                                                        00028303
         j = wordpos(w, subword(namel,i+1))                             00028403
         if j = 0 then leave                                            00028503
                  else namel = delword(namel,i+j,1)                     00028603
         end                                                            00028703
      if i >= words(namel) then leave                                   00028804
      end                                                               00028903
                                                                        00029003
   Namelist = space(namel)                                              00029103
   return NameList                                                      00029203
                                                                        00029303
                                                                        00029403
ChangeAll: Procedure                                                    00029503
                                                                        00029603
   parse arg String, From, To                                           00029703
   do forever                                                           00029803
      i = pos(From,String)                                              00029903
      if i = 0 then leave                                               00030003
      String = substr(String,1,i-1) !! ,                                00030103
               To !! substr(String,i+length(From))                      00030203
      end                                                               00030303
   return String                                                        00030403
                                                                        00030501
                                                                        00030601
SearchList: procedure expose AOM.                                       00030701
                                                                        00030802
   parse arg List, Key, String                                          00030901
/* rc = SHARVGET("SYSTEM",translate(List))*/                            00031001
   do i = 1 to value(List"0")                                           00031101
      if translate(value(List""i"."Key)) = translate(String) then do    00031201
         return i                                                       00031301
         end                                                            00031401
      end                                                               00031501
   return 0                                                             00032001
                                                                        00040001
