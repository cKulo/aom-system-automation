/* Rexx */                                                              00010041
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020041
/*%Copyright All Rights Reserved.  */                                   00030041
/*%Copyright Version 01.60  2009.01.08   14:00:10.142512 */             00031059
/*                                                                      00040041
   Uses TCP/IP REXX Socket API to send SMTP Messages to the             00050041
   Connection Server.                                                   00060041
                                                                        00070041
   Arg1:   From                                                         00080041
   Arg2:   To                                                           00090041
   Arg3:   Cc                                                           00100041
   Arg4:   BCc                                                          00101058
   Arg5:   Subject                                                      00110058
   Arg6:   Data                                                         00120058
                                                                        00130041
   Usage:    Call aom$smtp 'B48835A@sysa.s390.vie.aua.com',,            00140041
                           'First@aua.com Second@aua.com',,             00150041
                           'eMail(ITSOC) SMS(KUL)',,                    00160053
                           ,,                                           00161058
                           'Any Subject information',,                  00170041
                           'Any Data of any length' / 'Queue'           00180041
                                                                        00190041
             RC = aom$smtp( ....)                                       00200041
                                                                        00210041
*/                                                                      00220041
/*%INCLUDE AO$EXC */                                                    00230041
/*%INCLUDE AO$TRACE */                                                  00240041
/*%INCLUDE AO$PARSE */                                                  00250041
                                                                        00260051
Parse Arg MailFrom, MailTo, MailCc, MailBCc, MailSubject, MailData      00270058
                                                                        00280041
RC = enqueue('AFOPER', Src.Exec, 'STEP', 'EXCL', 'WAIT')                00280152
                                                                        00280252
Socket. = ''                                                            00281041
Call SYSVGET 'AOSYSID', 'AOTASK'                                        00290041
AOM.SMTP.Socket.HostName = AOSYSID                                      00300041
AOM.SMTP.Socket.DomainName = 's390.vie.aua.com'                         00310041
                                                                        00320041
RC = SHARVGET("SYSTEM","AOM.PhoneBook.PoolName")                        00330041
PoolName = AOM.PhoneBook.PoolName                                       00340041
RC = SHARVGET("SYSTEM","AOM.SMTP.")                                     00350041
RC = SHARVGET(PoolName,"AOM.Group.")                                    00360041
RC = SHARVGET(PoolName,"AOM.User.")                                     00370041
                                                                        00380041
If MailFrom = "" Then Do                                                00390041
/* MailFrom = AOSYSID'%'AOTASK'@AUA.COM' */                             00420257
   MailFrom = AOTASK'@AUA.COM'                                          00420357
   End                                                                  00430041
                                                                        00440041
MailBCc = VerifyEmailDestination(MailBCc)                               00450058
MailCc = VerifyEmailDestination(MailCc)                                 00451058
MailTo = VerifyEmailDestination(MailTo)                                 00460041
                                                                        00470041
DLM = 'FF'x                                                             00480041
                                                                        00490041
If words(MailTo) > 0 Then Do                                            00500041
   If translate(MailData) <> translate("Queue") Then Do                 00510041
      Address MVS "NEWSTACK"                                            00520041
   /* Do i = 1 to queued()                                              00530041
         Pull                                                           00540041
         End */                                                         00550041
      Do Until MailData == ""                                           00560041
         Parse Var MailData Line (DLM) MailData                         00570041
         Queue Line                                                     00580041
         End                                                            00590041
      End                                                               00600041
                                                                        00610041
   Push ""                                                              00620041
   Push "Subject:" MailSubject                                          00630041
   Do i = 1 to words(MailBCc)                                           00640058
      Push "BCc:   <"word(MailBCc,i)">"                                 00650058
      End                                                               00660041
   Do i = 1 to words(MailCc)                                            00661058
      Push "Cc:   <"word(MailCc,i)">"                                   00662058
      End                                                               00663058
   Do i = 1 to words(MailTo)                                            00670041
      Push "To:   <"word(MailTo,i)">"                                   00680041
      End                                                               00690041
   Push "From:     "MailFrom                                            00700041
   /*Push "Date:     "date() time() 'MEZ'*/                             00710041
   Push "Date:     "gmtime()                                            00720041
                                                                        00730041
   RC = StartConnection(AOM.SMTP.IPAddress, AOM.SMTP.Port)              00740041
   RC = RecvMessage("220")                                              00750041
   RC = SendMessage("HELO "AOSYSID".S390.VIE.AUA.COM")                  00760045
   RC = RecvMessage("250")                                              00770041
   RC = SendMessage("MAIL FROM:<"MailFrom">")                           00780041
   RC = RecvMessage("250")                                              00790041
   Do i = 1 to words(MailTo)                                            00800041
      RC = SendMessage("RCPT TO:<"word(MailTo,i)">")                    00810041
      RC = RecvMessage("250")                                           00820041
      End                                                               00830041
   Do i = 1 to words(MailCc)                                            00840041
      RC = SendMessage("RCPT TO:<"word(MailCc,i)">")                    00850041
      RC = RecvMessage("250")                                           00860041
      End                                                               00870041
   Do i = 1 to words(MailBcc)                                           00871059
      RC = SendMessage("RCPT TO:<"word(MailBcc,i)">")                   00872059
      RC = RecvMessage("250")                                           00873059
      End                                                               00874059
                                                                        00880041
   RC = SendMessage("DATA")                                             00890041
   RC = RecvMessage("354")                                              00900041
                                                                        00910041
   Do i = 1 to queued()                                                 00920041
      Parse Pull smtp.i                                                 00930041
      RC = SendMessage(smtp.i)                                          00940041
      End                                                               00950041
   If translate(MailData) <> translate("Queue") Then Do                 00960041
      Address MVS "DELSTACK"                                            00970041
      End                                                               00980041
                                                                        00990041
   RC = SendMessage(x2c(0d25)".")                                       01000041
   RC = RecvMessage("250")                                              01010041
   RC = SendMessage("QUIT")                                             01020041
   RC = RecvMessage("221")                                              01030041
   RC = StopConnection()                                                01040041
   End                                                                  01050041
Else Do                                                                 01060041
   Say "++" Src.Exec ":",                                               01070041
       "No recipients available for SMTP request, request canceled"     01080041
   End                                                                  01090041
                                                                        01100041
Return 0                                                                01110041
                                                                        01120041
                                                                        01130041
StartConnection:                                                        01140041
                                                                        01150041
   Parse Arg ConnectHostName, ConnectPort                               01160041
                                                                        01170041
   API_RC = SockInit()                                                  01180041
   If API_RC = 0 Then Do                                                01200041
/*    API_RC = SockConnect(ConnectHostName, ConnectPort,, 'SO_ASCII')*/ 01401047
      API_RC = SockConnect(ConnectHostName,,                            01402047
                           ConnectPort,,                                01403047
                           ,,                                           01404047
                           'SO_ASCII(OFF)')                             01405048
      RC = SHARVPUT("SYSTEM","AOM.SMTP.SOCKET.","CKPT")                 01810041
      End                                                               01820041
   If API_RC > 0 Then Exit API_RC                                       01821041
   Return 0                                                             01830041
                                                                        01840041
                                                                        01850041
SendMessage:                                                            01860041
                                                                        01870041
   Parse Arg Message                                                    01880041
                                                                        01890041
   Message = strip(Message,'T') !! x2c(0D25)                            01900041
   API_RC = SockSendData(e2a(Message))                                  01910048
                                                                        01920041
   If AOM.SMTP.Trace = "Y" Then,                                        01930041
      Say Src.Exec left(API_RC,2)'>' Message                            01940041
   If API_RC > 0 Then Exit API_RC                                       01941041
                                                                        01950041
   Return 0                                                             01960041
                                                                        01970041
                                                                        01980041
RecvMessage:                                                            01990041
                                                                        02000041
   Parse Arg ResponseCode                                               02010041
                                                                        02020041
   Parse Value SockReceive(),                                           02030041
          With API_RC,                                                  02040041
               API_Data                                                 02050041
                                                                        02060041
   If API_RC = 0 Then Do                                                02070041
      Parse Value API_Data,                                             02080047
             With Data.Length,                                          02090041
                  Data.ASCII                                            02100047
                                                                        02110047
      Parse Value a2e(Data.ASCII),                                      02111048
             With Data.Code,                                            02112047
                  Data.Text                                             02114048
                                                                        02120041
      If AOM.SMTP.Trace = "Y" Then,                                     02130041
         Say Src.Exec left(API_RC,2)'<' Data.Text                       02140041
                                                                        02150041
      If wordpos(Data.Code, ResponseCode) = 0 Then Do                   02160041
         Say "++" Src.Exec ": Unexpected Response Code " Data.Code      02170041
         Say "++" Src.Exec  ":    <" Data.Text                          02190041
         RC = StopConnection()                                          02200041
         Exit Data.Code                                                 02210041
         End                                                            02220041
      End                                                               02220141
   If API_RC > 0 Then Exit API_RC                                       02221041
                                                                        02230041
   Return 0                                                             02240041
                                                                        02250041
                                                                        02260041
StopConnection:                                                         02270041
                                                                        02280041
   RC = SockDisconnect()                                                02290041
   If RC = 0 Then RC = SockTerminate()                                  02300041
   Return RC                                                            02310041
                                                                        02320041
                                                                        02330041
VerifyEmailDestination: Procedure Expose AOM. Src.                      02340041
                                                                        02350041
   Parse Arg NameList                                                   02360041
                                                                        02370041
   w = words(NameList)                                                  02380041
   If w = 0 Then Return ''                                              02390041
/* If w > 1 Then */Do                                                   02400041
      NameList = space(NameList,,',')                                   02410041
      NameList = ChangeAll(NameList, ',(', '(')                         02420041
      NameList = ChangeAll(NameList, '),', ') ')                        02430041
      NameList = ChangeAll(NameList, ',,', ',')                         02440041
                                                                        02450041
      cp = 1                                                            02460041
      Do forever                                                        02470041
         bb = pos('(', substr(NameList,cp))                             02480041
         If bb = 0 Then Do                                              02490041
            Namelist = substr(Namelist,1,cp-1) !! ,                     02500041
                       translate(substr(NameList,cp),' ',',')           02510041
            Leave                                                       02520041
            End                                                         02530041
         eb = pos(')', substr(NameList,bb))                             02540041
         sc = pos(',', substr(NameList,cp))                             02550041
         Select                                                         02560041
            When sc = 0 Then Leave                                      02570041
            When sc < bb Then Do                                        02580041
               Namelist = overlay(' ', Namelist, cp+sc-1)               02590041
               End                                                      02600041
            When sc+cp-1 > bb+eb Then Do                                02610041
               Namelist = overlay(' ', Namelist, cp+sc-1)               02620041
               cp = cp+sc                                               02630041
               End                                                      02640041
            Otherwise                                                   02650041
            cp = bb+eb                                                  02660041
            End                                                         02670041
         If cp >= length(Namelist) Then Leave                           02680041
         End                                                            02690041
      End                                                               02700041
                                                                        02710041
   namel = ''                                                           02720041
   Do Until length(NameList) = 0                                        02730041
      Parse Var NameList p1 NameList                                    02740041
      If pos('@', p1) > 0 Then Do                                       02750046
         namel = namel p1                                               02760041
         End                                                            02770041
      Else Do                                                           02780041
         Parse Var p1 p1o '(' p1p ')' .                                 02790041
         If p1o = '' Then p1o = 'eMail'                                 02800056
         If p1p = '' Then Do                                            02810041
            p1p = p1o                                                   02820041
            p1o = 'eMail'                                               02830041
            End                                                         02840041
                                                                        02850041
         p1o = translate(p1o)                                           02860041
         If p1o = 'EMAIL' Then p1o = 'eMailAddr'                        02870056
/*       If p1o = 'SMS' Then p1o = 'Office.1.eMail'*/                   02880054
                                                                        02890041
         p1p = translate(p1p, ' ', ',')                                 02900041
         Do i = 1 to words(p1p)                                         02910041
            iGrp = Searchlist("AOM.Group.", "Name", word(p1p,i))        02920055
            If iGrp > 0 Then Do                                         02930041
               UserList = ExpandGroup(iGrp, '')                         02931056
               Do i = 1 to words(UserList)                              02932056
                  iUsr = word(Userlist,i)                               02933056
                  If symbol("AOM.User."iUsr"."p1o) = "VAR" Then Do      02960041
                     n = value("AOM.User."iUsr"."p1o)                   02970041
                     namel = namel n                                    02980041
                     End                                                02990041
                  Else Do                                               03000041
                     Say "++" Src.Exec ":",                             03010041
                         "Requested Service" p1o,                       03020041
                         "is not available for User",                   03030054
                          AOM.User.iUsr.LastName                        03031054
                     End                                                03040041
                  End                                                   03050041
               End                                                      03060041
            Else Do                                                     03070041
               iUsr = SearchList("AOM.User.", "NickName", word(p1p,i))  03080041
               If iUsr > 0 Then Do                                      03090041
                  If symbol("AOM.User."iUsr"."p1o) = "VAR" Then Do      03100041
                     n = value("AOM.User."iUsr"."p1o)                   03110041
                     namel = namel n                                    03120041
                     End                                                03130041
                  Else Do                                               03140041
                     Say "++" Src.Exec ":",                             03150041
                         "Requested Service" p1o,                       03160041
                         "is not available for User",                   03170054
                          AOM.User.iUsr.LastName                        03171054
                     End                                                03180041
                  End                                                   03190041
               End                                                      03200041
            End                                                         03210041
         End                                                            03220041
      End                                                               03230041
                                                                        03240041
/* Now delete all duplicates from the list */                           03250041
                                                                        03260041
   Do i = 1 to words(namel)                                             03270041
      w = word(namel,i)                                                 03280041
      Do forever                                                        03290041
         j = wordpos(w, subword(namel,i+1))                             03300041
         If j = 0 Then Leave                                            03310041
                  Else namel = delword(namel,i+j,1)                     03320041
         End                                                            03330041
      End                                                               03340041
                                                                        03350041
   Namelist = space(namel)                                              03360041
   Return NameList                                                      03370041
                                                                        03380041
                                                                        03390041
ChangeAll: Procedure                                                    03400041
                                                                        03410041
   Parse Arg String, From, To                                           03420041
   Do forever                                                           03430041
      i = pos(From,String)                                              03440041
      If i = 0 Then Leave                                               03450041
      String = substr(String,1,i-1) !! ,                                03460041
               To !! substr(String,i+length(From))                      03470041
      End                                                               03480041
   Return String                                                        03490041
                                                                        03500041
                                                                        03510041
SearchList: Procedure Expose AOM.                                       03520041
                                                                        03530041
   Parse Arg List, Key, String                                          03540041
   Do i = 1 to value(List"0")                                           03550041
      If translate(value(List""i"."Key)) = translate(String) Then Do    03560041
         Return i                                                       03570041
         End                                                            03580041
      End                                                               03590041
   Return 0                                                             03600041
                                                                        03610041
                                                                        03620041
ExpandGroup: Procedure Expose AOM.                                      03621056
                                                                        03622056
   Parse Arg g UserList                                                 03623056
                                                                        03624056
   Do m = 1 To AOM.Group.g.Member.0                                     03625056
      mToken = AOM.Group.g.Member.m.Token                               03626056
      Type = left(mToken,1)                                             03627056
      Select                                                            03628056
         When Type = 'U' Then Do                                        03629056
            If AOM.Group.g.CheckOnDuty = '1' Then Do                    03629156
               If AOM.Group.g.Member.m.Status = 'OnDuty' Then           03629256
               UserList = space(Userlist AOM.User.mToken)               03629356
               End                                                      03629456
            Else UserList = space(Userlist AOM.User.mToken)             03629556
            End                                                         03629656
         When Type = 'G' Then Do                                        03629756
            UserList = space(Userlist ExpandGroup(AOM.Group.mToken,,    03629856
                                                  Userlist))            03629956
            End                                                         03630056
         Otherwise                                                      03630156
         End                                                            03630256
      End                                                               03630356
                                                                        03630456
   Return UserList                                                      03630556
                                                                        03630656
                                                                        03630756
GmTime: Procedure                                                       03631041
                                                                        03640041
   DD = mvsvar('SYMDEF','DAY')                                          03650041
   MM = mvsvar('SYMDEF','MON')                                          03660041
   YYYY = mvsvar('SYMDEF','YR4')                                        03670041
   T = mvsvar('SYMDEF','HHMMSS')                                        03680041
                                                                        03690041
   MON = word('Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec', MM)    03700041
   HHMMSS = substr(t,1,2)':'substr(t,3,2)':'substr(t,5,2)               03710041
   GMT = DD MON YYYY'  'HHMMSS 'GMT'                                    03720041
   Return GMT                                                           03730041
                                                                        03740041
                                                                        03750041
/*%INCLUDE AO$SOCK  */                                                  03763048
/*%INCLUDE AO$ERROR */                                                  03770041
                                                                        03780041
