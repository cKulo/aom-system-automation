/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 2002.  Christian Kulovits  */                00020003
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00040000
   Uses TCP/IP REXX Socket API to send SNPP Messages.                   00050001
                                                                        00070000
   Arg1:   From                                                         00080000
   Arg2:   To                                                           00090000
   Arg3:   Subject                                                      00110001
   Arg4:   Data                                                         00120001
                                                                        00130000
   Usage:    Call aom$snpp 'B48835A@sysa.s390.vie.aua.com',,            00140008
                           'SMS(KUL)',,                                 00150007
                           'Any Subject information',,                  00170000
                           'Any Data of any length' / 'Queue'           00180008
                                                                        00190000
             RC = aom$snpp( ....)                                       00200008
                                                                        00210000
*/                                                                      00210100
/*%INCLUDE AO$EXC */                                                    00210200
/*%INCLUDE AO$TRACE */                                                  00210300
/*%INCLUDE AO$PARSE */                                                  00210400
                                                                        00210500
Parse Arg MailFrom, MailTo, MailSubject, MailData                       00210608
                                                                        00210900
Call SYSVGET 'AOSYSID', 'AOTASK'                                        00211408
AOM.SNPP.Socket.HostName = AOSYSID                                      00211501
AOM.SNPP.Socket.DomainName = 's390.vie.aua.com'                         00211601
RC = SHARVGET("SYSTEM","AOM.PhoneBook.PoolName")                        00211708
PoolName = AOM.PhoneBook.PoolName                                       00211806
RC = SHARVGET("SYSTEM","AOM.SNPP.")                                     00212008
RC = SHARVGET(PoolName,"AOM.Group.")                                    00212108
RC = SHARVGET(PoolName,"AOM.User.")                                     00212208
                                                                        00212300
If MailFrom = "" Then Do                                                00212408
   MailFrom = AOTASK"@" !! ,                                            00212500
              AOM.SNPP.Socket.HostName'.'AOM.SNPP.Socket.DomainName     00212601
   End                                                                  00212708
                                                                        00212800
DLM = 'FF'x                                                             00212900
                                                                        00213000
If MailData <> "Queue" Then Do                                          00213108
   Do i = 1 to queued()                                                 00213208
      Pull                                                              00213308
      End                                                               00213408
   Do Until MailData == ""                                              00213508
      Parse Var MailData Line (DLM) MailData                            00213608
      Queue Line                                                        00213708
      End                                                               00213808
   End                                                                  00213908
                                                                        00214000
MailTo = VerifyEmailDestination(MailTo)                                 00214500
                                                                        00219000
RC = StartConnection(AOM.SNPP.IPAddress, AOM.SNPP.Port)                 00221008
RC = RecvMessage("220")                                                 00224108
                                                                        00224205
RC = SendMessage("LOGIN "AOSYSID".VIE.AUA.COM")                         00225008
RC = RecvMessage("250 500")                                             00226008
RC = SendMessage("Call "MailFrom)                                       00227008
RC = RecvMessage("250 500")                                             00227108
                                                                        00227205
Do i = 1 to words(MailTo)                                               00227708
   RC = SendMessage("PAGE "word(MailTo,i))                              00227808
   RC = RecvMessage("250")                                              00227908
   End                                                                  00228108
RC = SendMessage("SUBJECT" MailSubject)                                 00228908
RC = RecvMessage("250 500")                                             00229008
RC = SendMessage("DATA")                                                00229108
RC = RecvMessage("354")                                                 00229208
                                                                        00229305
Do i = 1 to queued()                                                    00229408
   Parse Pull line.i                                                    00229508
   RC = SendMessage(line.i)                                             00229608
   End                                                                  00229708
                                                                        00229805
RC = SendMessage(x2c(0d25)".")                                          00229908
RC = RecvMessage("250")                                                 00230008
RC = SendMessage("SEND")                                                00230108
RC = RecvMessage("250")                                                 00230208
RC = SendMessage("QUIT")                                                00230308
RC = RecvMessage("221")                                                 00230408
RC = StopConnection()                                                   00230508
Return                                                                  00230608
                                                                        00230705
                                                                        00231000
StartConnection:                                                        00240000
                                                                        00250000
   Parse Arg ConnectHostName, ConnectPort                               00260008
                                                                        00270000
   Parse Value Socket('Version'),                                       00280008
          With API_RC,                                                  00290008
               AOM.SNPP.Socket.Version                                  00300008
                                                                        00310000
   Parse Value Socket('Initialize',,                                    00320008
                      'AOMSNPP'),                                       00330001
          With API_RC,                                                  00340008
               API_Data                                                 00350000
                                                                        00360000
   If API_RC = 0 Then Do                                                00370008
      Parse Value API_Data,                                             00380008
             With AOM.SNPP.Socket.SubTaskId,                            00390008
                  AOM.SNPP.Socket.MaxDesc,                              00400001
                  AOM.SNPP.Socket.Service                               00410001
      End                                                               00420008
   Else Do                                                              00430008
      Parse Value API_Data,                                             00440008
             With Error.Name,                                           00450008
                  Error.Socket,                                         00460008
                  Error.Description                                     00470008
      Say Src.Exec  ": Socket(Initialize) failed,"                      00480008
      Say Src.Exec  ":         Error Number" API_RC                     00490008
      Say Src.Exec  ":         Message Name" Error.Name                 00500008
      Say Src.Exec  ":         Socket Type " Error.Socket               00510008
      Say Src.Exec  ":         Description " Error.Description          00520008
      Exit API_RC                                                       00530008
      End                                                               00540008
                                                                        00550000
   Parse Value Socket('GetHostId'),                                     00560008
          With API_RC,                                                  00570008
               AOM.SNPP.Socket.Host                                     00580001
                                                                        00590000
   Parse Value Socket('GetHostName'),                                   00600008
          With API_RC,                                                  00610008
               AOM.SNPP.Socket.HostName                                 00620001
                                                                        00630000
   Parse Value Socket('GetDomainName'),                                 00640008
          With API_RC,                                                  00650008
               AOM.SNPP.Socket.DomainName                               00660001
                                                                        00670000
   Parse Value Socket('Socket',,                                        00680008
                      'AF_INET',,                                       00690000
                      'SOCK_STREAM'),                                   00700000
          With API_RC,                                                  00710008
               API_Data                                                 00720000
   If API_RC = 0 Then Do                                                00730008
      Parse Value API_Data,                                             00740008
             With AOM.SNPP.Socket.SocketId                              00750008
      End                                                               00760008
   Else Do                                                              00770008
      Parse Value API_Data,                                             00780008
             With Error.Name,                                           00790008
                  Error.Socket,                                         00800008
                  Error.Description                                     00810008
      Say Src.Exec  ": Socket(Socket) failed,"                          00820008
      Say Src.Exec  ":         Error Number" API_RC                     00830008
      Say Src.Exec  ":         Message Name" Error.Name                 00840008
      Say Src.Exec  ":         Socket Type " Error.Socket               00850008
      Say Src.Exec  ":         Description " Error.Description          00860008
      Exit API_RC                                                       00870008
      End                                                               00880008
                                                                        00890000
   Parse Value Socket('SetSockOpt',,                                    00900008
                       AOM.SNPP.Socket.SocketId,,                       00910001
                      'SOL_SOCKET',,                                    00920000
                      'SO_ASCII',,                                      00930000
                      'On'),                                            00940000
          With API_RC,                                                  00950008
               API_Data                                                 00960000
   If API_RC > 0 Then Do                                                00970008
      Parse Value API_Data,                                             00980008
             With Error.Name,                                           00990008
                  Error.Socket,                                         01000008
                  Error.Description                                     01010008
      Say Src.Exec  ": Socket(SetSockOpt) failed,"                      01020008
      Say Src.Exec  ":         Error Number" API_RC                     01030008
      Say Src.Exec  ":         Message Name" Error.Name                 01040008
      Say Src.Exec  ":         Socket Type " Error.Socket               01050008
      Say Src.Exec  ":         Description " Error.Description          01060008
      Exit API_RC                                                       01070008
      End                                                               01080008
                                                                        01090000
/* Parse Value Socket('SetSockOpt',,                                    01100008
                       AOM.SNPP.Socket.SocketId,,                       01110001
                      'SOL_SOCKET',,                                    01120000
                      'SO_DEBUG',,                                      01130000
                      'On'),                                            01140000
          With API_RC,                                                  01150008
               API_Data */                                              01160000
                                                                        01170000
   If verify(ConnectHostName, '0123456789.') > 0 Then Do                01170108
      Parse Value Socket('Resolve',,                                    01171008
                          ConnectHostName),                             01171102
             With API_RC,                                               01172008
                  API_Data                                              01173002
      If API_RC > 0 Then Do                                             01173108
         Parse Value API_Data,                                          01173208
                With Error.Name,                                        01173308
                     Error.Description                                  01173508
         Say Src.Exec  ": Socket(Resolve) failed,"                      01173608
         Say Src.Exec  ":         Error Number" API_RC                  01173708
         Say Src.Exec  ":         Message Name" Error.Name              01173808
         Say Src.Exec  ":         Description " Error.Description       01174008
         End                                                            01174608
      Else Parse Value API_Data,                                        01174708
                  With ResolvedIpAddress,                               01174808
                       ResolvedHostName                                 01174902
      End                                                               01175008
   Else ResolvedIpAddress = ConnectHostName                             01175108
                                                                        01176000
   Parse Value Socket('Connect',,                                       01180008
                       AOM.SNPP.Socket.SocketId,,                       01190001
                      'AF_INET',                                        01200000
                       ConnectPort,                                     01210000
                       ResolvedIpAddress),                              01220000
          With API_RC,                                                  01230008
               API_Data                                                 01240000
   If API_RC > 0 Then Do                                                01250008
      Parse Value API_Data,                                             01260008
             With Error.Name,                                           01270008
                  Error.Description                                     01290008
      Say Src.Exec  ": Socket(Connect) failed,"                         01300008
      Say Src.Exec  ":         Error Number" API_RC                     01310008
      Say Src.Exec  ":         Message Name" Error.Name                 01320008
      Say Src.Exec  ":         Description " Error.Description          01340008
      Exit API_RC                                                       01350008
      End                                                               01360008
                                                                        01370000
   RC = SHARVPUT("SYSTEM","AOM.SNPP.SOCKET.","CKPT")                    01380008
                                                                        01390000
   Return 0                                                             01400008
                                                                        01410000
                                                                        01420000
SendMessage:                                                            01430000
                                                                        01440000
   Parse Arg Message                                                    01450008
   Message = strip(Message,'T') !! x2c(0D25)                            01460008
                                                                        01470000
   Parse Value Socket('Send',,                                          01480008
                       AOM.SNPP.Socket.SocketId,,                       01490001
                       Message),                                        01500000
          With API_RC,                                                  01510008
               API_Data                                                 01520000
                                                                        01530000
   If AOM.SNPP.Trace = "Y" Then,                                        01531008
      Say Src.Exec left(API_RC,2)'>' Message                            01540008
                                                                        01550000
   If API_RC > 0 Then Do                                                01560008
      Parse Value API_Data,                                             01570008
             With Error.Name,                                           01580008
                  Error.Socket,                                         01590008
                  Error.Description                                     01600008
      Say Src.Exec  ": Socket(Send) failed,"                            01610008
      Say Src.Exec  ":         Error Number" API_RC                     01620008
      Say Src.Exec  ":         Message Name" Error.Name                 01630008
      Say Src.Exec  ":         Socket Type " Error.Socket               01640008
      Say Src.Exec  ":         Description " Error.Description          01650008
      Exit API_RC                                                       01660008
      End                                                               01670008
                                                                        01680000
   Return 0                                                             01690008
                                                                        01700000
                                                                        01710000
RecvMessage:                                                            01720000
                                                                        01730000
   Parse Arg ResponseCode                                               01740008
                                                                        01741000
   Parse Value Socket('Recv',,                                          01742008
                       AOM.SNPP.Socket.SocketId),                       01750001
          With API_RC,                                                  01760008
               API_Data                                                 01770000
                                                                        01780000
   If API_RC > 0 Then Do                                                01790008
      Parse Value API_Data,                                             01800008
             With Error.Name,                                           01810008
                  Error.Socket,                                         01820008
                  Error.Description                                     01830008
                                                                        01840000
      Say Src.Exec  ": Socket(Recv) failed,"                            01870008
      Say Src.Exec  ":         Error Number" API_RC                     01880008
      Say Src.Exec  ":         Message Name" Error.Name                 01890008
      Say Src.Exec  ":         Socket Type " Error.Socket               01900008
      Say Src.Exec  ":         Description " Error.Description          01910008
      Exit API_RC                                                       01920008
      End                                                               01930008
                                                                        01940000
   Parse Value API_Data,                                                01950008
          With Data.Length,                                             01960008
               Data.Code,                                               01970000
               Data.Text                                                01971000
                                                                        01971100
   If AOM.SNPP.Trace = "Y" Then,                                        01972008
      Say Src.Exec left(API_RC,2)'<' Data.Text                          01980008
                                                                        01990000
   If wordpos(Data.Code, ResponseCode) = 0 Then Do                      01990108
      Say Src.Exec  ": Unexpected Response Code " Data.Code             01990208
      Say Src.Exec  ":    >" Message                                    01990308
      Say Src.Exec  ":    <" Data.Text                                  01990408
      RC = StopConnection()                                             01990508
      Exit                                                              01990608
      End                                                               01990708
                                                                        01991000
   Return 0                                                             02000008
                                                                        02010000
                                                                        02020000
StopConnection:                                                         02030000
                                                                        02040000
   Parse Value Socket('Close',,                                         02050008
                       AOM.SNPP.Socket.SocketId),                       02060001
          With API_RC,                                                  02070008
               API_Data                                                 02080000
   If API_RC > 0 Then Do                                                02090008
      Parse Value API_Data,                                             02100008
             With Error.Name,                                           02110008
                  Error.Socket,                                         02120008
                  Error.Description                                     02130008
      Say Src.Exec  ": Socket(Close) failed,"                           02140008
      Say Src.Exec  ":         Error Number" API_RC                     02150008
      Say Src.Exec  ":         Message Name" Error.Name                 02160008
      Say Src.Exec  ":         Socket Type " Error.Socket               02170008
      Say Src.Exec  ":         Description " Error.Description          02180008
      End                                                               02190008
                                                                        02200000
   Parse Value Socket('Terminate',,                                     02210008
                       AOM.SNPP.Socket.SubTaskId),                      02220001
          With API_RC,                                                  02230008
               API_Data                                                 02240000
   If API_RC > 0 Then Do                                                02250008
      Parse Value API_Data,                                             02260008
             With Error.Name,                                           02270008
                  Error.Socket,                                         02280008
                  Error.Description                                     02290008
      Say Src.Exec  ": Socket(Terminate) failed,"                       02300008
      Say Src.Exec  ":         Error Number" API_RC                     02310008
      Say Src.Exec  ":         Message Name" Error.Name                 02320008
      Say Src.Exec  ":         Socket Type " Error.Socket               02330008
      Say Src.Exec  ":         Description " Error.Description          02340008
      Exit API_RC                                                       02341008
      End                                                               02350008
                                                                        02360000
   Return 0                                                             02370008
                                                                        02380000
                                                                        02380100
VerifyEmailDestination: Procedure Expose AOM.                           02381008
                                                                        02382000
   Parse Arg NameList                                                   02383008
                                                                        02383100
   w = words(NameList)                                                  02383208
   If w = 0 Then Return ''                                              02383308
/* If w > 1 Then */Do                                                   02383408
      NameList = space(NameList,,',')                                   02384008
      NameList = ChangeAll(NameList, ',(', '(')                         02385000
      NameList = ChangeAll(NameList, '),', ') ')                        02386000
      NameList = ChangeAll(NameList, ',,', ',')                         02387100
                                                                        02387200
      cp = 1                                                            02387300
      Do forever                                                        02387408
         bb = pos('(', substr(NameList,cp))                             02387508
         If bb = 0 Then Do                                              02387608
            Namelist = substr(Namelist,1,cp-1) !! ,                     02387708
                       translate(substr(NameList,cp),' ',',')           02387808
            Leave                                                       02387908
            End                                                         02388008
         eb = pos(')', substr(NameList,bb))                             02388108
         sc = pos(',', substr(NameList,cp))                             02388208
         Select                                                         02388308
            When sc = 0 Then Leave                                      02388408
            When sc < bb Then Do                                        02388608
               Namelist = overlay(' ', Namelist, cp+sc-1)               02388708
               End                                                      02388808
            When sc+cp-1 > bb+eb Then Do                                02388908
               Namelist = overlay(' ', Namelist, cp+sc-1)               02389008
               cp = cp+sc                                               02389100
               End                                                      02389208
            Otherwise                                                   02389308
            cp = bb+eb                                                  02389400
            End                                                         02389508
         If cp >= length(Namelist) Then Leave                           02389608
         End                                                            02389708
      End                                                               02389808
                                                                        02389900
   namel = ''                                                           02390000
   Do Until length(NameList) = 0                                        02390108
      Parse Var NameList p1 NameList                                    02390208
      If pos('@', p1) > 0 Then Do                                       02390308
         namel = namel p1                                               02390400
         End                                                            02390508
      Else Do                                                           02390608
         Parse Var p1 p1o '(' p1p ')' .                                 02390708
         If p1o = '' Then p1o = 'eMail'                                 02390808
         If p1p = '' Then Do                                            02390908
            p1p = p1o                                                   02391000
            p1o = 'eMail'                                               02391100
            End                                                         02391208
                                                                        02391308
         p1o = translate(p1o)                                           02391408
         If p1o = 'EMAIL' Then p1o = 'eMailAddr'                        02391508
                                                                        02391608
         p1p = translate(p1p, ' ', ',')                                 02391708
         Do i = 1 to words(p1p)                                         02391808
            iGrp = Searchlist("AOM.Group.", "Name", word(p1p,i))        02391908
            If iGrp > 0 Then Do                                         02392008
               UserList = ExpandGroup(iGrp, '')                         02392108
               Do i = 1 to words(UserList)                              02392208
                  iUsr = word(Userlist,i)                               02392308
                  If symbol("AOM.User."iUsr"."p1o) = "Var" Then Do      02392608
                     n = value("AOM.User."iUsr"."p1o)                   02392708
                     namel = namel n                                    02392800
                     End                                                02392908
                  Else Do                                               02393008
                     Say "++" Src.Exec ":",                             02393108
                         "Requested Service" p1o,                       02393208
                         "is not available for User" AOM.User.iUsr.Name 02393300
                     End                                                02393408
                  End                                                   02393508
               End                                                      02393608
            Else Do                                                     02393708
               iUsr = SearchList("AOM.User.", "NickName", word(p1p,i))  02393808
               If iUsr > 0 Then Do                                      02393908
                  If symbol("AOM.User."iUsr"."p1o) = "Var" Then Do      02394008
                     n = value("AOM.User."iUsr"."p1o)                   02394108
                     namel = namel n                                    02394200
                     End                                                02394308
                  Else Do                                               02394408
                     Say "++" Src.Exec ":",                             02394508
                         "Requested Service" p1o,                       02394608
                         "is not available for User" AOM.User.iUsr.Name 02394700
                     End                                                02394808
                  End                                                   02394908
               End                                                      02395008
            End                                                         02395108
         End                                                            02395208
      End                                                               02395308
                                                                        02395400
/* Now delete all duplicates from the list */                           02395500
                                                                        02395600
   Do i = 1 by 1                                                        02395708
      w = word(namel,i)                                                 02395808
      Do forever                                                        02395908
         j = wordpos(w, subword(namel,i+1))                             02396008
         If j = 0 Then Leave                                            02396108
                  Else namel = delword(namel,i+j,1)                     02396208
         End                                                            02396308
      If i = words(namel) Then Leave                                    02396408
      End                                                               02396508
                                                                        02396600
   Namelist = space(namel)                                              02396708
   Return NameList                                                      02396808
                                                                        02396900
                                                                        02397000
ChangeAll: Procedure                                                    02397108
                                                                        02397200
   Parse Arg String, From, To                                           02397308
   Do forever                                                           02397408
      i = pos(From,String)                                              02397508
      If i = 0 Then Leave                                               02397608
      String = substr(String,1,i-1) !! ,                                02397708
               To !! substr(String,i+length(From))                      02397808
      End                                                               02397908
   Return String                                                        02398008
                                                                        02398100
                                                                        02398200
SearchList: Procedure Expose AOM.                                       02398308
                                                                        02398400
   Parse Arg List, Key, String                                          02398508
   Do i = 1 to value(List"0")                                           02398608
      If translate(value(List""i"."Key)) = translate(String) Then Do    02398708
         Return i                                                       02398808
         End                                                            02398908
      End                                                               02399008
   Return 0                                                             02399108
                                                                        02399200
                                                                        02399300
ExpandGroup: Procedure Expose AOM.                                      02399408
                                                                        02399508
   Parse Arg g UserList                                                 02399608
                                                                        02399708
   Do m = 1 To AOM.Group.g.Member.0                                     02399808
      mToken = AOM.Group.g.Member.m.Token                               02399908
      Type = left(mToken,1)                                             02400008
      Select                                                            02400108
         When Type = 'U' Then Do                                        02400208
            If AOM.Group.g.CheckOnDuty = '1' Then Do                    02400308
               If AOM.Group.g.Member.m.Status = 'OnDuty' Then           02400408
               UserList = space(Userlist AOM.User.mToken)               02400508
               End                                                      02400608
            Else UserList = space(Userlist AOM.User.mToken)             02400708
            End                                                         02400808
         When Type = 'G' Then Do                                        02400908
            UserList = space(Userlist ExpandGroup(AOM.Group.mToken,,    02401008
                                                  Userlist))            02401108
            End                                                         02401208
         Otherwise                                                      02401308
         End                                                            02401408
      End                                                               02401508
                                                                        02401608
   Return UserList                                                      02401708
                                                                        02401808
                                                                        02401908
GmTime: Procedure                                                       02402008
                                                                        02402100
   DD = mvsvar('SYMDEF','DAY')                                          02402208
   MM = mvsvar('SYMDEF','MON')                                          02402308
   YYYY = mvsvar('SYMDEF','YR4')                                        02402408
   T = mvsvar('SYMDEF','HHMMSS')                                        02402508
                                                                        02402600
   MON = word('Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec', MM)    02402708
   HHMMSS = substr(t,1,2)':'substr(t,3,2)':'substr(t,5,2)               02402808
   GMT = DD MON YYYY'  'HHMMSS 'GMT'                                    02402900
   Return GMT                                                           02403008
                                                                        02403100
                                                                        02403200
/*%INCLUDE AO$ERROR */                                                  02404000
                                                                        02410000
