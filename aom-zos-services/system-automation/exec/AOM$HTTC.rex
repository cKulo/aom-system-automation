/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
/*%Copyright Version 01.06  2005.03.17   17:12:51.422483 */             00040006
/*                                                                      00050001
<help>                                                                  00060001
                                                                        00070001
    Automated Operation Methods, HTTP Server                            00080001
                                                                        00090001
    Available activities                                                00100001
       START                                                            00110001
       ENABLE                                                           00120001
       DISABLE                                                          00130001
       MANAGE CONNECTION                                                00140001
       STOP                                                             00150001
                                                                        00160001
</help>                                                                 00170001
*/                                                                      00180001
                                                                        00190001
/*%INCLUDE AO$EXC */                                                    00200001
/*%INCLUDE AO$TRACE */                                                  00210001
/*%INCLUDE AO$ARG */                                                    00220001
                                                                        00230001
Call SYSVGET 'AOSYSID', 'AOTASK', 'AOSUBSYS'                            00240001
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOCONNM'                             00250001
                                                                        00260001
If AOTTYPE = 'WTO' Then Do                                              00270001
   Return                                                               00280001
   End                                                                  00290001
                                                                        00300001
If AOTTYPE = 'CMD' ! AOTTYPE = 'TOD' Then Do                            00310001
   Parse Upper Var Arg arg1 arg2 arg3 .                                 00320001
                                                                        00330001
   If arg2 = '.' Then arg2 = ''                                         00340001
   activity = space(arg1 arg2)                                          00350001
                                                                        00360001
   Select                                                               00370001
      /*%INCLUDE AO$HELP */                                             00380001
                                                                        00390001
      When activity = 'START' Then Do                                   00400001
         "TRAP DEL("Src.TrapId"*)"                                      00410001
         "COMM START TYPE(TCPIP)",                                      00420001
                    "PORTNUMBER(2090)",                                 00430001
                    "AFPACKET(OFF)",                                    00440001
                    "CONNECT_EXEC("Src.Exec")"                          00450001
         End                                                            00460001
                                                                        00470001
      When activity = 'ENABLE' Then Do                                  00480001
         "TRAP CHANGE("Src.TrapId"*) ENABLE"                            00490001
         End                                                            00500001
                                                                        00510001
      When activity = 'DISABLE' Then Do                                 00520001
         "TRAP CHANGE("Src.TrapId"*) DISABLE"                           00530001
         End                                                            00540001
                                                                        00550001
      When activity = 'MANAGE CONNECTION' Then Do                       00560001
         rc = COMADMIN('TAKE', arg3)                                    00570001
         say "COMADMIN TAKE RC =" RC                                    00580001
                                                                        00590001
         If RC = 0 Then Do                                              00600001
            Call ConnectionManager arg3                                 00610001
            If RESULT > 0 Then Do                                       00620001
/*             Data = 'Disconnected ...'                                00630005
               Out.LinkId = ""                                          00640001
               Out.dType = "DATARERR"                                   00650001
               Out.lReply = 0                                           00660001
               Out.lData = length(Data)                                 00670001
               Buffer = BuildBuffer(Data)                               00680001
                                                                        00690001
               RC = COMSDRCV(arg3, Buffer, 'SEND')*/                    00700005
               End                                                      00710001
            End                                                         00720001
         End                                                            00730001
                                                                        00740001
      When activity = 'STOP' Then Do                                    00750001
         "TRAP DEL("Src.TrapId"*)"                                      00760001
         Signal Off Error                                               00760103
         "COMM STOP TYPE(TCPIP)",                                       00761003
                    "PORTNUMBER(2090)"                                  00762003
/*%INCLUDE AO$EXCE */                                                   00763003
         End                                                            00770001
                                                                        00780001
      Otherwise                                                         00790001
      Queue "Exec" Src.Exec "does not support activity" activity        00800001
      End                                                               00810001
   End                                                                  00820001
                                                                        00830001
If AOTTYPE = 'COM' Then Do                                              00831005
                                                                        00832005
   Call GLBVGET 'AOMATNUM'                                              00833005
                                                                        00834005
   Do 10                                                                00842105
      RC = COMADMIN('ASSIGN', AOMATNUM)                                 00842205
      Say "++ COMADMIN ASSIGN, ConnId ="AOMATNUM", RC="RC               00842305
      If RC = 0 Then Leave                                              00842505
      "WAIT SECONDS(1)"                                                 00842605
      End                                                               00842705
                                                                        00842805
  "TRAP ADD("Src.TrapId"CONN"AOMATNUM")",                               00842905
       "TOD(*)",                                                        00843005
       "ENABLE LOG",                                                    00843105
       "ACTION('EX "Src.Exec" ''MANAGE CONNECTION ",                    00843205
                                AOMATNUM"''')"                          00843305
                                                                        00843405
   RC = COMADMIN('GIVE', AOMATNUM, 30)                                  00843505
   Say "++ COMADMIN GIVE, ConnId ="AOMATNUM", RC="RC                    00843605
                                                                        00843805
   End                                                                  00843905
                                                                        00844005
/*%INCLUDE AO$INFO */                                                   00844105
Return                                                                  00844205
                                                                        00844305
                                                                        00844405
ConnectionManager:                                                      00845005
                                                                        00850001
   Parse Arg ConnId                                                     00850105
                                                                        00850205
   CRLF = '0D25'x                                                       00853001
   CRLFCRLF = CRLF !! CRLF                                              00854001
   SP = ' '                                                             00856001
   HT = '09'x                                                           00857001
   CC = 'CRLF CRLFCRLF SP HT'                                           00858001
                                                                        00859001
   GLB._Header = 'Automated Operation Methods for AF/Operator'          00859103
   GLB._Realm = 'AOM$HTTP@sy3.s390.vie.aua.com'                         00859203
                                                                        00859303
   Do Forever                                                           00859405
      RC = COMSDRCV(Connid,, 'RECEIVE', 32767)                          00860005
      If RC = 0 Then Do                                                 00870005
         Data = a2e(COMDATA.1)                                          00890005
         End                                                            00900005
      Else Do                                                           00910005
         Say "++ COMSDRCV RECEIVE failed, ConnId ="Connid", RC="RC      00920005
         Return 16                                                      00930005
         End                                                            00940005
                                                                        00950005
      Msg = ProcessHTTP(Data)                                           00971005
                                                                        01383005
      RC = COMSDRCV(Connid, Msg, 'SEND')                                01390005
      If RC = 0 Then Do                                                 01390105
         End                                                            01390205
      Else Do                                                           01390305
         Say "++ COMSDRCV Send failed, ConnId ="Connid", RC="RC         01391005
         End                                                            01392005
/*    If request = close Then Leave */                                  01400005
                                                                        01401005
      End                                                               01410005
   Return                                                               01440005
                                                                        01440105
                                                                        01440205
ProcessHTTP: Procedure Expose HTTP. GLB. (CC) Src.                      01440305
                                                                        01440405
   HTTP._Root = "/u/AOM/HTTP"                                           01440605
   HTTP._Status = 0                                                     01440705
   HTTP._ContentLength = 0                                              01440805
   HTTP._ResponseHeader = 'Server:' Src.Exec'/1.1'CRLF !! ,             01440905
                          'Connection: Keep-Alive'CRLF                  01441406
/*                        'Content-type: text/html'CRLF*/               01441506
   HTTP._MsgBody = ''                                                   01441605
                                                                        01441705
   Call ParseHTTP arg(1)                                                01441805
                                                                        01441905
   Say 'HTTP  Request:' HTTP._Request                                   01442005
 /*                                                                     01442105
   Say '       Header:' HTTP._RequestHeader                             01442205
   Say '         Body:' HTTP._Body                                      01442305
 */                                                                     01442405
                                                                        01442505
   If HTTP._Status = 0 Then Do                                          01442605
      Select                                                            01442705
         When HTTP._Method = 'OPTIONS' Then Do                          01442805
            HTTP._Status = 501                                          01442905
            HTTP._MsgBody = ''                                          01443005
            End                                                         01443105
                                                                        01443205
         When HTTP._Method = 'GET' Then Do                              01443305
            Call ParseGet                                               01443405
            End                                                         01443505
                                                                        01443605
         When HTTP._Method = 'HEAD' Then Do                             01443705
            HTTP._Status = 501                                          01443805
            HTTP._MsgBody = ''                                          01443905
            End                                                         01444005
                                                                        01444105
         When HTTP._Method = 'POST' Then Do                             01444205
            Call ParsePost                                              01444305
   /*       HTTP._Status = 501                                          01444405
            HTTP._MsgBody = '' */                                       01444505
            End                                                         01444605
                                                                        01444705
         When HTTP._Method = 'PUT' Then Do                              01444805
            HTTP._Status = 501                                          01444905
            HTTP._MsgBody = ''                                          01445005
            End                                                         01445105
                                                                        01445205
         When HTTP._Method = 'DELETE' Then Do                           01445305
            HTTP._Status = 501                                          01445405
            HTTP._MsgBody = ''                                          01445505
            End                                                         01445605
                                                                        01445705
         When HTTP._Method = 'TRACE' Then Do                            01445805
            HTTP._Status = 501                                          01445905
            HTTP._MsgBody = ''                                          01446005
            End                                                         01446105
                                                                        01446205
         When HTTP._Method = 'CONNECT' Then Do                          01446305
            HTTP._Status = 501                                          01446405
            HTTP._MsgBody = ''                                          01446505
            End                                                         01446605
                                                                        01446705
         Otherwise                                                      01446805
         HTTP._Status = 501                                             01446905
         HTTP._MsgBody = ''                                             01447005
         End                                                            01447105
      End                                                               01447205
                                                                        01447305
   HTTP._Response = "HTTP/1.0",                                         01447405
                     right(HTTP._Status,3,'0'),                         01447505
                     SetReason(HTTP._Status) !! CRLF                    01447605
                                                                        01447705
   Msg = e2a(HTTP._Response !! HTTP._ResponseHeader !! CRLF) !!,        01447805
             HTTP._MsgBody                                              01447905
                                                                        01448005
   Say 'HTTP Response:' HTTP._Response                                  01448105
   Say '       Header:' HTTP._ResponseHeader                            01448205
   Say '       Length:' length(Msg)                                     01448305
                                                                        01448405
   Return Msg                                                           01448505
                                                                        01448602
                                                                        01449002
ParseHTTP: Procedure Expose HTTP. GLB. (CC)                             01470003
                                                                        01480001
   Parse arg Message                                                    01490001
                                                                        01500001
   Do While (left(Message,2) = CRLF)   /* remove leading CRLFs */       01500201
      Message = strip(substr(Message,3), 'B')                           01501001
      End                                                               01502001
                                                                        01503001
   Parse Var Message HTTP._Request (CRLF) Message                       01504001
   Parse Var Message HTTP._RequestHeader (CRLFCRLF) HTTP._Body          01505001
                                                                        01506001
   Parse Var HTTP._Request HTTP._Method HTTP._RequestURI HTTP._Version .01507001
   HTTP._RequestURI = xx2c(HTTP._RequestURI)                            01508002
                                                                        01509001
   Call ParseHeader HTTP._RequestHeader                                 01509101
                                                                        01509202
   If right(HTTP._Body, 2) = CRLF Then                                  01509703
      HTTP._Body = left(HTTP._Body, length(HTTP._Body) - 2)             01509803
                                                                        01509903
   If symbol('HTTP._Authorization') = 'VAR' Then                        01510006
        Call VerifyAuthentication HTTP._Authorization                   01510304
   Else Call RequestAuthentication                                      01510506
                                                                        01510604
   HTTP._Body = translate(HTTP._Body, ' ', '&')                         01510703
                                                                        01510803
   Return                                                               01511001
                                                                        01520001
                                                                        01530001
ParseHeader: Procedure Expose HTTP. GLB. (CC)                           01540003
                                                                        01550001
   Parse Arg Header                                                     01550101
                                                                        01550201
   Do Until length(Header) = 0                                          01550701
      Parse Var Header FieldName ':' FieldValue (CRLF) Header           01550801
      Do While (length(Header) > 0)                                     01550901
         v = verify(Header, SP !! HT, 'Nomatch')                        01551201
         If v = 1 Then Leave                                            01551301
         Header = substr(Header, v)                                     01551401
         Parse Var Header Extended (CRLF) Header                        01552001
         FieldValue = FieldValue !! Extended                            01552101
         End                                                            01552401
                                                                        01552501
      FieldName = space(translate(FieldName, ' ', '-'),0)               01552702
      void = value('HTTP._'FieldName, FieldValue)                       01552802
      End                                                               01553001
   Return                                                               01553101
                                                                        01553201
                                                                        01553301
ParseGet: Procedure Expose HTTP. GLB. (CC)                              01573003
                                                                        01574002
   Select                                                               01574202
      When left(HTTP._RequestURI, 1) = "/" Then Do                      01574302
         If HTTP._RequestURI == '/' Then                                01574404
            HTTP._RequestURI = '/AOMmain.html'                          01574504
         File = ReadFile(HTTP._RequestURI)                              01574604
         If length(File) = 0 Then Do                                    01574704
            HTTP._Status = 404                                          01574804
            HTTP._MsgBody = ''                                          01574904
            End                                                         01575004
         Else Do                                                        01575104
            HTTP._Status = 200                                          01575204
            HTTP._MsgBody = File                                        01575303
            End                                                         01576303
         End                                                            01576403
                                                                        01576503
      Otherwise                                                         01576602
      HTTP._Status = 400                                                01576702
      HTTP._MsgBody = ''                                                01576802
      End                                                               01576902
                                                                        01577002
   Return                                                               01577202
                                                                        01577302
                                                                        01577402
ParsePost: Procedure Expose HTTP. GLB. (CC)                             01577503
                                                                        01577602
   Select                                                               01577702
      When HTTP._RequestURI = "/SignOnPost" Then Do                     01577802
/* MODE=LOGIN USER=userid PASSWORD=password                           */01577902
         Parse var HTTP._Body . 'USER=' uid .                           01578002
         Parse var HTTP._Body . 'PASSWORD=' pwd .                       01578102
         uid = xx2c(uid)                                                01578202
         pwd = xx2c(pwd)                                                01578302
         /* verify user/password */                                     01578402
         HTTP._MsgBody = ReadFile('main.html')                          01578502
         End                                                            01578602
                                                                        01578702
      When HTTP._RequestURI = "/Execute" Then Do                        01578802
/* MODE=AOM Command=show+rsvs%28aom.env.*%29+pattern+pool%28system%29 */01578902
         Parse Var HTTP._Body . 'Command=' cmd                          01579002
         cmd = xx2c(translate(cmd, ' ', '+'))                           01579102
         Parse Upper Var cmd aomcmd .                                   01579202
         Select                                                         01579302
            When aomcmd = 'SHOW' Then Do                                01579402
               Call AOMShow translate(cmd)                              01579502
               End                                                      01579602
            Otherwise                                                   01579702
            End                                                         01579802
         End                                                            01579902
                                                                        01580002
      Otherwise                                                         01580102
      HTTP._Status = 501                                                01580202
      HTTP._MsgBody = ''                                                01580302
      End                                                               01580402
                                                                        01580502
   Return                                                               01580602
                                                                        01580703
                                                                        01580803
RequestAuthentication: Procedure Expose HTTP. GLB. (CC)                 01580903
                                                                        01581003
                                                                        01581203
   TimeStamp = date('S')'/'time('L')                                    01581403
   ETag = 'xy'                                                          01581503
   PrivateKey = 'MyPrivateKeyforHTTPRequests'                           01581603
   qop="auth"                                                           01581703
   nonce = md5(TimeStamp':'ETag':'PrivateKey)                           01581803
   opaque = md5(GLB._Header)                                            01581903
                                                                        01582003
   HTTP._Status = 401                                                   01582803
   HTTP._ResponseHeader = HTTP._ResponseHeader !! ,                     01582903
                          'WWW-Authenticate: Digest',                   01583103
                          'realm="'GLB._Realm'",',                      01583203
                          'qop="'qop'",',                               01583303
                          'nonce="'nonce'",',                           01583403
                          'opaque="'opaque'"' !! CRLF                   01583503
                                                                        01583603
/* HTTP._ResponseHeader = HTTP._ResponseHeader !! ,                     01583703
                          'ETag: 'ETag !! CRLF*/                        01583803
   Return                                                               01583903
                                                                        01584001
                                                                        01590001
VerifyAuthentication: Procedure Expose HTTP. GLB. (CC)                  01590103
                                                                        01590203
   Parse Arg HeaderField                                                01590303
                                                                        01591403
   Parse Var HeaderField .  'username="' uid '"' .                      01591603
   Parse Var HeaderField .     'realm="' realm '"' .                    01591703
   Parse Var HeaderField .       'qop="' qop '"' .                      01591803
   Parse Var HeaderField . 'algorithm="' alg '"' .                      01591903
   Parse Var HeaderField .       'uri="' uri '"' .                      01592003
   Parse Var HeaderField .     'nonce="' nonce '"' .                    01592103
   Parse Var HeaderField .        'nc='  nc ',' .                       01592203
   Parse Var HeaderField .    'cnonce="' cnonce '"' .                   01592303
   Parse Var HeaderField .    'opaque="' opaque '"' .                   01592403
   Parse Var HeaderField .  'response="' response '"' .                 01592503
                                                                        01592603
   user = translate(uid)                                                01592703
                                                                        01592803
   Select                                                               01592903
      When user = 'B48835A' Then pwd = 'muftie'                         01593003
      Otherwise                                                         01593203
      HTTP._Status = 403                                                01593303
      Return                                                            01593403
      End                                                               01593503
                                                                        01593603
   A1 = ''                                                              01593703
   If wordpos('MD5', translate(alg)) > 0,                               01593803
    ! length(alg) = 0 Then Do                                           01593903
      A1 = uid":"realm":"pwd                                            01594003
      End                                                               01594103
                                                                        01594203
   A2 = HTTP._Method':'uri                                              01594803
   If wordpos("AUTH-INT", translate(qop)) > 0 Then Do                   01594903
      A2 = A2':'H(HTTP._Body)                                           01595003
      End                                                               01595103
                                                                        01595203
   If length(qop) > 0 Then Do                                           01595303
      RequestDigest = KD(H(A1), nonce":"nc":"cnonce":"qop":"H(A2))      01595403
      End                                                               01595503
   Else Do                                                              01595603
      RequestDigest = KD(H(A1), nonce":"H(A2))                          01595703
      End                                                               01595803
                                                                        01596503
   If RequestDigest == response Then Do                                 01596603
    /*HTTP._ResponseHeader = HTTP._ResponseHeader !! ,                  01596706
                             'Authentication-Info:',                    01596803
                             'nc="'right(d2x(x2d(nc)+1),8,'0')'"'*/     01596906
      End                                                               01597003
   Else Call RequestAuthentication                                      01597103
                                                                        01597203
   Return                                                               01597303
                                                                        01597403
                                                                        01597503
H: Return md5(arg(1))                                                   01597603
KD: Return H(arg(1)':'arg(2))                                           01597703
                                                                        01597803
                                                                        01597903
                                                                        01598003
AOMShow: Procedure Expose HTTP. GLB. (CC)                               01598103
                                                                        01598203
   Parse Arg showcmd                                                    01598303
                                                                        01598403
   HTTP._MsgBody = '<html><head></head><body><p><pre>'                  01598503
                                                                        01598603
   RC = afshow(showcmd)                                                 01598703
                                                                        01598803
   msg = 'Command ended with RC='RC !! CRLF                             01598903
   HTTP._MsgBody = HTTP._MsgBody !! msg                                 01599003
                                                                        01599103
   Do a = 1 To AFSHOW.0                                                 01599203
      HTTP._MsgBody = HTTP._MsgBody !! AFSHOW.a !! CRLF                 01599303
      End                                                               01599403
                                                                        01599503
   HTTP._MsgBody = HTTP._MsgBody !! '</HTML>' !!,                       01599603
   '</pre><hr noshade color=#CCCCCC>' !!,                               01599703
   '<center><P></body>'                                                 01599803
                                                                        01599903
   HTTP._MsgBody = e2a(HTTP._MsgBody)                                   01600003
   HTTP._Status = 200                                                   01600103
   Return                                                               01600203
                                                                        01600303
                                                                        01600403
ShowRSVS: Procedure Expose HTTP. GLB. (CC)                              01600503
                                                                        01600603
   Data = "RSVS (AOM.ENV.) POOL(SYSTEM)"                                01600707
                                                                        01600803
   l = 0                                                                01600903
   Parse Var Data "RSVS" "("Mask")" Data                                01601003
   Parse Var Data d1 "POOL" "("Pool")" d2                               01601103
   Data = d1 !! d2                                                      01601203
   Parse Var Data d1 "NODATA" d2                                        01601303
   Data = d1 !! d2                                                      01601403
                                                                        01601503
   showcmd = "SHOW RSVS("Mask")",                                       01601603
             "POOL("Pool") "Data" NODATA"                               01601703
   Say "AFSHOW("showcmd")"                                              01601803
   RC = afshow(showcmd)                                                 01601903
   Say "AFSHOW.0="afshow.0                                              01602003
   If RC = 0 Then Do                                                    01602103
      VarName = ''                                                      01602203
      Do i = 1 To AFSHOW.0                                              01602303
         Parse Var AFSHOW.i msgid msg                                   01602403
         If msgid = 'šAOP0767' Then Do                                  01602503
            If substr(msg,1,6) = 'NAME =' Then Do                       01602603
               If VarName >< '' Then Do                                 01602703
                  l = l + 1                                             01602803
                  Line.l = VarName GetVarValue(Pool, VarName)           01602903
                  End                                                   01603003
               Varname = strip(substr(msg,7))                           01603103
               End                                                      01603203
            Else Do                                                     01603303
               VarName = VarName !! strip(msg)                          01603403
               End                                                      01603503
            End                                                         01603603
         End                                                            01603703
      If VarName >< '' Then Do                                          01603803
         l = l + 1                                                      01603903
         Line.l = VarName GetVarValue(Pool, VarName)                    01604003
         End                                                            01604103
      End                                                               01604203
   Line.0 = l                                                           01604303
                                                                        01604403
   HTTP._MsgBody = '<HTML><HEAD><TITLE>DISKSPACE</TITLE><HEAD>'!!,      01604503
  '<BODY BGCOLOR="#00ffff" LINK="#0000ff" VLINK="#800080">'!!,          01604603
  '<FONT COLOR="#008000">'!!,                                           01604703
  '<H1 ALIGN="LEFT">Result of SHOW Command</H1>'                        01604803
                                                                        01604903
   Do l = 1 To Line.0                                                   01605003
      HTTP._MsgBody = HTTP._MsgBody !! Line.l !! "<BR>"                 01605103
      End                                                               01605203
                                                                        01605303
   HTTP._MsgBody = HTTP._MsgBody !! '</HTML>'                           01605403
   HTTP._MsgBody = e2a(HTTP._MsgBody)                                   01605503
   HTTP._Status = 200                                                   01605603
   Return                                                               01605703
                                                                        01605803
                                                                        01605903
ReadFile: Procedure Expose HTTP. GLB. (CC)                              01606003
                                                                        01606103
   Parse Arg FileName                                                   01606203
                                                                        01606303
   p = lastpos('/', FileName)                                           01606403
   If p > 0 Then Do                                                     01606503
      PathName = left(FileName,p)                                       01606603
      FileName = substr(FileName, p+1)                                  01606703
      End                                                               01606803
   Else PathName = ''                                                   01606903
                                                                        01607003
   If FileName = "" Then FileName = "index.html"                        01607103
                                                                        01607203
   p = lastpos('.', FileName)                                           01607303
   If p > 0 Then Do                                                     01607403
      Name = left(FileName,p-1)                                         01607503
      Ext = translate(substr(FileName, p+1))                            01607603
      End                                                               01607703
   Else Do                                                              01607803
      FileName = FileName'.html'                                        01607903
      Ext = 'HTML'                                                      01608003
      End                                                               01608103
                                                                        01608203
   Select                                                               01608303
      When Ext = 'GIF'  Then Type = 'ASCII'                             01608403
      When Ext = 'JAR'  Then Type = 'ASCII'                             01608503
      When Ext = 'JPEG' Then Type = 'ASCII'                             01608603
      Otherwise                                                         01608703
      Type = 'EBCDID'                                                   01608803
      End                                                               01608903
                                                                        01609003
   If syscalls('ON') > 3 Then Do                                        01609103
      Say 'Unable to establish the SYSCALL environment'                 01609203
      HTTP._Status = 500                                                01609303
      Return ''                                                         01609403
      End                                                               01609503
   Address SYSCALL                                                      01609603
                                                                        01609703
   PathName = HTTP._Root !! PathName !! FileName                        01609803
   Signal Off Error                                                     01609903
                                                                        01610003
   "readfile (PathName) line."                                          01610103
                                                                        01610203
/*%INCLUDE AO$EXCE */                                                   01610303
   Data = ''                                                            01610403
   Do l = 1 To line.0                                                   01610503
      Data = Data !! line.l                                             01610603
      If left(Type, 1) = 'E' Then                                       01610703
         If l < line.0 Then Data = Data !! '25'x                        01610803
      End                                                               01610903
                                                                        01611003
   RC = syscalls('OFF')                                                 01611103
                                                                        01611203
   HTTP._Status = 200                                                   01611303
   If left(Type, 1) = 'E' Then Data = e2a(Data)                         01611403
   Return Data                                                          01611503
                                                                        01611603
                                                                        01611703
SetReason: Procedure                                                    01611803
                                                                        01611903
   Parse Arg Status                                                     01612003
                                                                        01612103
        If Status = 100 Then R = "Continue"                             01612203
   Else If Status = 101 Then R = "Switching Protocols"                  01612303
   Else If Status = 200 Then R = "OK"                                   01612403
   Else If Status = 201 Then R = "Created"                              01612503
   Else If Status = 202 Then R = "Accepted"                             01612603
   Else If Status = 203 Then R = "Non-Authoritative Information"        01612703
   Else If Status = 204 Then R = "No Content"                           01612803
   Else If Status = 205 Then R = "Reset Content"                        01612903
   Else If Status = 206 Then R = "Partial Content"                      01613003
   Else If Status = 300 Then R = "Multiple Choices"                     01613103
   Else If Status = 301 Then R = "Moved Permanently"                    01613203
   Else If Status = 302 Then R = "Found"                                01613303
   Else If Status = 303 Then R = "See Other"                            01613403
   Else If Status = 304 Then R = "Not Modified"                         01613503
   Else If Status = 305 Then R = "Use Proxy"                            01613603
   Else If Status = 307 Then R = "Temporary Redirect"                   01613703
   Else If Status = 400 Then R = "Bad Request"                          01613803
   Else If Status = 401 Then R = "Unauthorized"                         01613903
   Else If Status = 402 Then R = "Payment Required"                     01614003
   Else If Status = 403 Then R = "Forbidden"                            01614103
   Else If Status = 404 Then R = "Not Found"                            01614203
   Else If Status = 405 Then R = "Method Not Allowed"                   01614303
   Else If Status = 406 Then R = "Not Acceptable"                       01614403
   Else If Status = 407 Then R = "Proxy Authentication Required"        01614503
   Else If Status = 408 Then R = "Request Time-out"                     01614603
   Else If Status = 409 Then R = "Conflict"                             01614703
   Else If Status = 410 Then R = "Gone"                                 01614803
   Else If Status = 411 Then R = "Length Required"                      01614903
   Else If Status = 412 Then R = "Precondition Failed"                  01615003
   Else If Status = 413 Then R = "Request Entity Too Large"             01615103
   Else If Status = 414 Then R = "Request-URI Too Large"                01615203
   Else If Status = 415 Then R = "Unsupported Media Type"               01615303
   Else If Status = 416 Then R = "Requested range not satisfiable"      01615403
   Else If Status = 417 Then R = "Expectation Failed"                   01615503
   Else If Status = 500 Then R = "Internal Server Error"                01615603
   Else If Status = 501 Then R = "Not Implemented"                      01615703
   Else If Status = 502 Then R = "Bad Gateway"                          01615803
   Else If Status = 503 Then R = "Service Unavailable"                  01615903
   Else If Status = 504 Then R = "Gateway Time-out"                     01616003
   Else If Status = 505 Then R = "HTTP Version not supported"           01616103
   Else R = "Unknown Extension Code"                                    01616203
                                                                        01616303
   Return R                                                             01616403
                                                                        01616503
/*                                                                      01616603
a2e: Procedure                                                          01616703
                                                                        01616803
   Call SYSVGET 'AOASCII', 'AOEBCDIC'                                   01616903
   Return translate(arg(1), AOEBCDIC, AOASCII)                          01617003
                                                                        01617103
                                                                        01617203
e2a: Procedure                                                          01617303
                                                                        01618003
   Call SYSVGET 'AOASCII', 'AOEBCDIC'                                   01620001
   Return translate(arg(1), AOASCII, AOEBCDIC)                          01630001
                                                                        01640001
                                                                        01650001
xx2c: Procedure                                                         01650102
                                                                        01650202
   Parse Arg String                                                     01650302
                                                                        01650402
   Do Forever                                                           01650502
      p = pos('%', String)                                              01650602
      If p = 0 Then Leave                                               01650702
      XX = substr(String, p+1, 2)                                       01650802
      C = a2e(x2c(XX))                                                  01650902
      String = left(String, p-1) !! C !! substr(String, p+3)            01651002
      End                                                               01651102
                                                                        01651202
   Return String                                                        01651302
*/                                                                      01651402
                                                                        01651502
GetVarValue: Procedure                                                  01651601
                                                                        01652001
   Parse Arg Pool, VarName                                              01653001
                                                                        01654001
   RC = SHARVGET(Pool, VarName)                                         01655001
   If RC = 0 Then VarValue = value(VarName)                             01656001
             Else VarValue = '++ SHARVGET RC='RC                        01657001
                                                                        01658001
   Return VarValue                                                      01659001
                                                                        01659101
                                                                        01659201
/*%INCLUDE AO$ERROR */                                                  01660001
                                                                        01670001
