/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.04  2005.03.22   15:43:03.778044 */             00040005
/*                                                                      00050000
<help>                                                                  00060000
                                                                        00070000
    Automated Operation Methods, HTTP Server                            00080000
                                                                        00090000
    Available activities                                                00100000
       START                                                            00110000
       ENABLE                                                           00120000
       DISABLE                                                          00130000
       MANAGE CONNECTION                                                00140000
       STOP                                                             00150000
                                                                        00160000
</help>                                                                 00170000
*/                                                                      00180000
                                                                        00190000
/*%INCLUDE AO$EXC */                                                    00200000
/*%INCLUDE AO$TRACE */                                                  00210000
/*%INCLUDE AO$ARG */                                                    00220000
                                                                        00230000
Call SYSVGET 'AOSYSID', 'AOTASK', 'AOSUBSYS'                            00240000
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOCONNM'                             00250000
                                                                        00260000
If AOTTYPE = 'WTO' Then Do                                              00270000
   Return                                                               00280000
   End                                                                  00290000
                                                                        00300000
If AOTTYPE = 'CMD' ! AOTTYPE = 'TOD' Then Do                            00310000
   Parse Upper Var Arg arg1 arg2 arg3 .                                 00320000
                                                                        00330000
   If arg2 = '.' Then arg2 = ''                                         00340000
   activity = space(arg1 arg2)                                          00350000
                                                                        00360000
   Select                                                               00370000
      /*%INCLUDE AO$HELP */                                             00380000
                                                                        00390000
      When activity = 'START' Then Do                                   00400000
         "TRAP DEL("Src.TrapId"*)"                                      00410000
         "COMM START TYPE(TCPIP)",                                      00420000
                    "PORTNUMBER(2090)",                                 00430000
                    "AFPACKET(OFF)",                                    00440000
                    "CONNECT_EXEC("Src.Exec")"                          00450000
         End                                                            00460000
                                                                        00470000
      When activity = 'ENABLE' Then Do                                  00480000
         "TRAP CHANGE("Src.TrapId"*) ENABLE"                            00490000
         End                                                            00500000
                                                                        00510000
      When activity = 'DISABLE' Then Do                                 00520000
         "TRAP CHANGE("Src.TrapId"*) DISABLE"                           00530000
         End                                                            00540000
                                                                        00550000
      When activity = 'STOP' Then Do                                    00560000
         "TRAP DEL("Src.TrapId"*)"                                      00570000
         Signal Off Error                                               00580000
         "COMM STOP TYPE(TCPIP)",                                       00590000
                    "PORTNUMBER(2090)"                                  00600000
/*%INCLUDE AO$EXCE */                                                   00610000
         End                                                            00620000
                                                                        00630000
      Otherwise                                                         00640000
      Queue "Exec" Src.Exec "does not support activity" activity        00650000
      End                                                               00660000
   End                                                                  00670000
                                                                        00680000
If AOTTYPE = 'COM' Then Do                                              00690000
                                                                        00700000
   /* Wait max 30 seconds for exclusive REXX Exec enqueue */            00710000
/* enqrc = enqueue('AFOPER', Src.Exec, 'STEP', 'EXCL', 'WAIT', 30)*/    00720002
                                                                        00730000
   CRLF = '0D25'x                                                       00740000
   CRLFCRLF = CRLF !! CRLF                                              00750000
   SP = ' '                                                             00760000
   HT = '09'x                                                           00770000
   CC = 'CRLF CRLFCRLF SP HT'                                           00780000
                                                                        00790000
   GLB._Header = 'Automated Operation Methods for AF/Operator'          00800000
   GLB._Realm = 'AOM$HTTP@sy3.s390.vie.aua.com'                         00810000
                                                                        00820000
   RC = COMSDRCV(,, 'RECEIVE', 4096)                                    00830000
   If RC = 0 Then Do                                                    00840000
      Data = a2e(COMDATA.1)                                             00850000
      End                                                               00860000
   Else Do                                                              00870000
      Say "++ COMSDRCV RECEIVE failed, RC="RC                           00880000
      Return 16                                                         00890000
      End                                                               00900000
                                                                        00910000
   Call ProcessHTTP                                                     00920001
                                                                        00930001
   maxMsg = 32767                                                       00940002
/* m = 1*/                                                              00950002
   Do While length(Msg) > maxMsg                                        00960002
      RC = COMSDRCV(, left(Msg, maxMsg), 'SEND')                        00970002
      Msg = substr(Msg, maxMsg+1)                                       00980002
/*    Say "COMSDRCV SEND ("m"), RC =" RC*/                              00990002
      If RC > 0 Then Return 16                                          01000002
/*    m = m + 1*/                                                       01010002
      End                                                               01020002
   RC = COMSDRCV(, Msg, 'SEND')                                         01030002
/* Say "COMSDRCV SEND ("m"), RC =" RC*/                                 01040002
   End                                                                  01050000
                                                                        01060000
/*%INCLUDE AO$INFO */                                                   01070000
Return                                                                  01080000
                                                                        01090000
                                                                        01100000
ProcessHTTP:                                                            01110001
                                                                        01120001
   HTTP._Root = "/u/AOM/HTTP"                                           01130001
   HTTP._Status = 0                                                     01140001
   HTTP._ContentLength = 0                                              01150001
   HTTP._ResponseHeader = 'Server:' Src.Exec'/1.0'CRLF                  01160001
/*                        'Connection: close'CRLF !!,                   01170001
                          'Content-type: text/html'CRLF*/               01180001
   HTTP._MsgBody = ''                                                   01190001
                                                                        01200001
   Call ParseHTTP Data                                                  01210001
                                                                        01220001
   Say 'HTTP  Request:' HTTP._Request                                   01230001
   /*                                                                   01231002
   Say '              ' c2x(HTTP._Request)                              01240002
   Say '       Header:' HTTP._RequestHeader                             01260002
   Say '         Body:' HTTP._Body                                      01270002
   */                                                                   01280002
                                                                        01290002
   If HTTP._Status = 0 Then Do                                          01300002
      Select                                                            01310002
         When HTTP._Method = 'OPTIONS' Then Do                          01320002
            HTTP._Status = 501                                          01330002
            HTTP._MsgBody = ''                                          01340002
            End                                                         01350002
                                                                        01360002
         When HTTP._Method = 'GET' Then Do                              01370002
            Call ParseGet                                               01380002
            End                                                         01390002
                                                                        01400002
         When HTTP._Method = 'HEAD' Then Do                             01410002
            HTTP._Status = 501                                          01420002
            HTTP._MsgBody = ''                                          01430002
            End                                                         01440002
                                                                        01450002
         When HTTP._Method = 'POST' Then Do                             01460002
            Call ParsePost                                              01470002
   /*       HTTP._Status = 501                                          01480002
            HTTP._MsgBody = '' */                                       01490002
            End                                                         01500002
                                                                        01510002
         When HTTP._Method = 'PUT' Then Do                              01520002
            HTTP._Status = 501                                          01530002
            HTTP._MsgBody = ''                                          01540002
            End                                                         01550002
                                                                        01560002
         When HTTP._Method = 'DELETE' Then Do                           01570002
            HTTP._Status = 501                                          01580002
            HTTP._MsgBody = ''                                          01590002
            End                                                         01600002
                                                                        01610002
         When HTTP._Method = 'TRACE' Then Do                            01620002
            HTTP._Status = 501                                          01630002
            HTTP._MsgBody = ''                                          01640002
            End                                                         01650002
                                                                        01660002
         When HTTP._Method = 'CONNECT' Then Do                          01670002
            HTTP._Status = 501                                          01680002
            HTTP._MsgBody = ''                                          01690002
            End                                                         01700002
                                                                        01710002
         Otherwise                                                      01720002
         HTTP._Status = 501                                             01730002
         HTTP._MsgBody = ''                                             01740002
         End                                                            01750002
      End                                                               01760002
                                                                        01770002
   HTTP._Response = "HTTP/1.0",                                         01780002
                    right(HTTP._Status,3,'0'),                          01790002
                    SetReason(HTTP._Status) !! CRLF                     01800002
                                                                        01810002
   Msg = e2a(HTTP._Response !! HTTP._ResponseHeader !! CRLF) !!,        01820002
             HTTP._MsgBody                                              01830002
                                                                        01840002
   Say 'HTTP Response:' HTTP._Response                                  01850002
   Say '       Header:' HTTP._ResponseHeader                            01860002
   Say '       Length:' length(Msg)                                     01870002
                                                                        01880002
   Return                                                               01890002
                                                                        01900002
                                                                        01910002
ParseHTTP: Procedure Expose HTTP. GLB. (CC)                             01920002
                                                                        01930000
   Parse arg Message                                                    01940000
                                                                        01950000
   Do While (left(Message,2) = CRLF)   /* remove leading CRLFs */       01960000
      Message = strip(substr(Message,3), 'B')                           01970000
      End                                                               01980000
                                                                        01990000
   Parse Var Message HTTP._Request (CRLF) Message                       02000000
   Parse Var Message HTTP._RequestHeader (CRLFCRLF) HTTP._Body          02010000
                                                                        02020000
   Parse Var HTTP._Request HTTP._Method HTTP._RequestURI HTTP._Version .02030000
   HTTP._RequestURI = xx2c(HTTP._RequestURI)                            02040000
                                                                        02050000
   Call ParseHeader HTTP._RequestHeader                                 02060000
                                                                        02070000
   If right(HTTP._Body, 2) = CRLF Then                                  02080000
      HTTP._Body = left(HTTP._Body, length(HTTP._Body) - 2)             02090000
                                                                        02100000
   If symbol('HTTP._Authorization') = 'VAR' Then                        02110000
        Call VerifyAuthentication HTTP._Authorization                   02120000
   Else Call RequestAuthentication                                      02130000
                                                                        02140000
   HTTP._Body = translate(HTTP._Body, ' ', '&')                         02150000
                                                                        02160000
   Return                                                               02170000
                                                                        02180000
                                                                        02190000
ParseHeader: Procedure Expose HTTP. GLB. (CC)                           02200000
                                                                        02210000
   Parse Arg Header                                                     02220000
                                                                        02230000
   Do Until length(Header) = 0                                          02240000
      Parse Var Header FieldName ':' FieldValue (CRLF) Header           02250000
      Do While (length(Header) > 0)                                     02260000
         v = verify(Header, SP !! HT, 'Nomatch')                        02270000
         If v = 1 Then Leave                                            02280000
         Header = substr(Header, v)                                     02290000
         Parse Var Header Extended (CRLF) Header                        02300000
         FieldValue = FieldValue !! Extended                            02310000
         End                                                            02320000
                                                                        02330000
      FieldName = space(translate(FieldName, ' ', '-'),0)               02340000
      void = value('HTTP._'FieldName, FieldValue)                       02350000
      End                                                               02360000
   Return                                                               02370000
                                                                        02380000
                                                                        02390000
ParseGet: Procedure Expose HTTP. GLB. (CC)                              02400000
                                                                        02410000
   Parse Var HTTP._RequestURI RequestURI '?' RequestParms               02420002
                                                                        02430002
   Select                                                               02440000
      When RequestURI = "/AOM" Then  Call ManageAOM RequestParms        02450005
      When RequestURI = "/POVI" Then Call ManagePOVI RequestParms       02451005
      When RequestURI = "/RSVS" Then Call ManageRSVS RequestParms       02452005
                                                                        02460002
      When left(RequestURI, 1) = "/" Then Do                            02470002
         If RequestURI == '/' Then                                      02480002
            RequestURI = '/AOMmain.html'                                02490002
         File = ReadFile(RequestURI)                                    02500002
         If length(File) = 0 Then Do                                    02510000
            HTTP._Status = 404                                          02520000
            HTTP._MsgBody = ''                                          02530000
            End                                                         02540000
         Else Do                                                        02550000
            HTTP._Status = 200                                          02560000
            HTTP._MsgBody = File                                        02570000
            End                                                         02580000
         End                                                            02590000
                                                                        02600000
      Otherwise                                                         02610000
      HTTP._Status = 400                                                02620000
      HTTP._MsgBody = ''                                                02630000
      End                                                               02640000
                                                                        02650000
   Return                                                               02660000
                                                                        02670000
                                                                        02680000
ParsePost: Procedure Expose HTTP. GLB. (CC)                             02690000
                                                                        02700000
   Select                                                               02710000
      When HTTP._RequestURI = "/SignOnPost" Then Do                     02720000
        /* MODE=LOGIN USER=userid PASSWORD=password */                  02730002
         Parse var HTTP._Body . 'USER=' uid .                           02740000
         Parse var HTTP._Body . 'PASSWORD=' pwd .                       02750000
         uid = xx2c(uid)                                                02760000
         pwd = xx2c(pwd)                                                02770000
         /* verify user/password */                                     02780000
         HTTP._MsgBody = ReadFile('main.html')                          02790000
         End                                                            02800000
                                                                        02810000
      When HTTP._RequestURI = "/Execute" Then Do                        02820000
         /* MODE=AOM                                                    02830002
            Command=show+rsvs%28aom.env.*%29+pattern+pool%28system%29 */02840002
         Parse Var HTTP._Body . 'Command=' cmd                          02850000
         cmd = xx2c(translate(cmd, ' ', '+'))                           02860000
         Parse Upper Var cmd aomcmd .                                   02870000
         Select                                                         02880000
            When aomcmd = 'SHOW' Then Do                                02890000
               Call AOMShow translate(cmd)                              02900000
               End                                                      02910000
            Otherwise                                                   02920000
            HTTP._Status = 501                                          02930002
            HTTP._MsgBody = ''                                          02940002
            End                                                         02950000
         End                                                            02960000
                                                                        02970000
      When HTTP._RequestURI = "/RSVS" Then Do                           02980002
         /* Mode=Display                                                02990002
                 Update                                                 03000002
                 Delete                                                 03010002
                 Define                                                 03020002
            Name=AOM.ENV.* */                                           03030002
         Parse Var HTTP._Body . 'Mode=' Mode .                          03040002
         Parse Var HTTP._Body . 'Name=' Mask                            03050002
         Mask = xx2c(translate(Mask, ' ', '+'))                         03060002
                                                                        03070002
         Select                                                         03080002
            When Mode = 'Define' Then Do                                03090002
               End                                                      03100002
            When Mode = 'Delete' Then Do                                03110002
               End                                                      03120002
            When Mode = 'Display' Then Do                               03130002
               Call DisplayRSVS Mask                                    03140002
               End                                                      03150002
            When Mode = 'Update' Then Do                                03160002
               End                                                      03170002
            Otherwise                                                   03180002
            HTTP._Status = 501                                          03190002
            HTTP._MsgBody = ''                                          03200002
            End                                                         03210002
         End                                                            03220002
                                                                        03230002
      Otherwise                                                         03240002
      HTTP._Status = 501                                                03250002
      HTTP._MsgBody = ''                                                03260002
      End                                                               03270002
                                                                        03280002
   Return                                                               03290002
                                                                        03300002
                                                                        03310002
RequestAuthentication: Procedure Expose HTTP. GLB. (CC)                 03320002
                                                                        03330002
                                                                        03340002
   TimeStamp = date('S')'/'time('L')                                    03350002
   ETag = 'xy'                                                          03360002
   PrivateKey = 'MyPrivateKeyforHTTPRequests'                           03370002
   qop="auth"                                                           03380002
   nonce = md5(TimeStamp':'ETag':'PrivateKey)                           03390002
   opaque = md5(GLB._Header)                                            03400002
                                                                        03410002
   HTTP._Status = 401                                                   03420002
   HTTP._ResponseHeader = HTTP._ResponseHeader !! ,                     03430002
                          'WWW-Authenticate: Digest',                   03440002
                          'realm="'GLB._Realm'",',                      03450002
                          'qop="'qop'",',                               03460002
                          'nonce="'nonce'",',                           03470002
                          'opaque="'opaque'"' !! CRLF                   03480002
                                                                        03490002
/* HTTP._ResponseHeader = HTTP._ResponseHeader !! ,                     03500002
                          'ETag: 'ETag !! CRLF*/                        03510002
   Return                                                               03520002
                                                                        03530002
                                                                        03540000
VerifyAuthentication: Procedure Expose HTTP. GLB. (CC)                  03550000
                                                                        03560000
   Parse Arg HeaderField                                                03570000
                                                                        03580000
   Parse Var HeaderField .  'username="' uid '"' .                      03590000
   Parse Var HeaderField .     'realm="' realm '"' .                    03600000
   Parse Var HeaderField .       'qop="' qop '"' .                      03610000
   Parse Var HeaderField . 'algorithm="' alg '"' .                      03620000
   Parse Var HeaderField .       'uri="' uri '"' .                      03630000
   Parse Var HeaderField .     'nonce="' nonce '"' .                    03640000
   Parse Var HeaderField .        'nc='  nc ',' .                       03650000
   Parse Var HeaderField .    'cnonce="' cnonce '"' .                   03660000
   Parse Var HeaderField .    'opaque="' opaque '"' .                   03670000
   Parse Var HeaderField .  'response="' response '"' .                 03680000
                                                                        03690000
   user = translate(uid)                                                03700000
                                                                        03710000
   Select                                                               03720000
      When user = 'B48835A' Then pwd = 'muftie'                         03730000
      Otherwise                                                         03740000
      HTTP._Status = 403                                                03750000
      Return                                                            03760000
      End                                                               03770000
                                                                        03780000
   A1 = ''                                                              03790000
   If wordpos('MD5', translate(alg)) > 0,                               03800000
    ! length(alg) = 0 Then Do                                           03810000
      A1 = uid":"realm":"pwd                                            03820000
      End                                                               03830000
                                                                        03840000
   A2 = HTTP._Method':'uri                                              03850000
   If wordpos("AUTH-INT", translate(qop)) > 0 Then Do                   03860000
      A2 = A2':'H(HTTP._Body)                                           03870000
      End                                                               03880000
                                                                        03890000
   If length(qop) > 0 Then Do                                           03900000
      RequestDigest = KD(H(A1), nonce":"nc":"cnonce":"qop":"H(A2))      03910000
      End                                                               03920000
   Else Do                                                              03930000
      RequestDigest = KD(H(A1), nonce":"H(A2))                          03940000
      End                                                               03950000
                                                                        03960000
   If RequestDigest == response Then Do                                 03970000
/*    HTTP._ResponseHeader = HTTP._ResponseHeader !! ,                  03980001
                             'Authentication-Info:',                    03990000
                             'nc="'nc'"'*/                              04000001
                          /* 'nc="'right(d2x(x2d(nc)+1),8,'0')'"'*/     04010001
      End                                                               04020001
   Else Call RequestAuthentication                                      04030001
                                                                        04040001
   Return                                                               04050001
                                                                        04060001
                                                                        04070001
H: Return md5(arg(1))                                                   04080001
KD: Return H(arg(1)':'arg(2))                                           04090001
                                                                        04100001
                                                                        04110001
                                                                        04120001
AOMShow: Procedure Expose HTTP. GLB. (CC)                               04130001
                                                                        04140001
   Parse Arg showcmd                                                    04150001
                                                                        04160001
   HTML = '<html><head></head><body><p><pre>'                           04170002
                                                                        04180001
   RC = afshow(showcmd)                                                 04190001
                                                                        04200001
   HTML = HTML !! 'Command ended with RC='RC !! CRLF                    04220002
                                                                        04230001
   Do a = 1 To AFSHOW.0                                                 04240001
      HTML = HTML !! AFSHOW.a !! CRLF                                   04250002
      End                                                               04260001
                                                                        04270001
   HTML = HTML !! '</pre><hr noshade color=#CCCCCC>' !!,                04280002
                  '<center><P></body></html>'                           04300002
                                                                        04310001
   HTTP._MsgBody = e2a(HTML)                                            04320002
   HTTP._Status = 200                                                   04330001
   Return                                                               04340001
                                                                        04350002
                                                                        04360002
ManagePOVI: Procedure Expose HTTP. GLB. (CC)                            04370003
                                                                        04380002
   Parse Arg RequestParms                                               04390002
                                                                        04400002
   RequestParms = RequestParms !! '&'                                   04490002
                                                                        04500002
   Parse Var RequestParms . 'Mode=' Mode '&'                            04510002
                                                                        04530002
   Select                                                               04560002
      When Mode = 'Define'  Then Call DefinePOVI RequestParms           04570003
      When Mode = 'Delete'  Then Call DeletePOVI RequestParms           04590003
      When Mode = 'Display' Then Call DisplayPOVI RequestParms          04610003
      When Mode = 'Select'  Then Call SelectPOVI RequestParms           04640003
      When Mode = 'Update'  Then Call UpdatePOVI RequestParms           04670003
      When Mode = 'Cancel'  Then Call CancelPOVI RequestParms           04680003
      Otherwise                                                         04690002
      HTTP._Status = 501                                                04700002
      HTTP._MsgBody = ''                                                04710002
      End                                                               04720002
                                                                        04730002
   Return                                                               04740002
                                                                        04740105
                                                                        04740205
DefinePOVI: Procedure Expose HTTP. GLB. (CC)                            04740305
                                                                        04740405
   Parse Arg RequestParms                                               04740505
                                                                        04740605
   Parse Var RequestParms . 'Name='     PoviName '&' .                  04740705
   Parse Var RequestParms . 'Appl='     PoviAppl '&' .                  04740805
   Parse Var RequestParms . 'Type='     PoviType '&' .                  04740905
   Parse Var RequestParms . 'Userid='   PoviUser '&' .                  04741005
   Parse Var RequestParms . 'Password=' PoviPass '&' .                  04741105
   Parse Var RequestParms . 'Trace='    PoviTrace '&' .                 04741205
   Parse Var RequestParms . 'Logon='    PoviLogon '&' .                 04741305
   Parse Var RequestParms . 'Level='    PoviLevel '&' .                 04741405
                                                                        04741605
   Pool = "SYSTEM"                                                      04741705
                                                                        04741805
   PoviName  = translate(PoviName)                                      04741905
   PoviAppl  = translate(PoviAppl)                                      04742005
   PoviType  = translate(PoviType)                                      04742105
   PoviUser  = translate(PoviUser)                                      04742205
   PoviPass  = translate(PoviPass)                                      04742305
   PoviTrace = translate(PoviTrace)                                     04742405
   PoviLogon = translate(PoviLogon)                                     04742505
   PoviLevel = translate(PoviLevel)                                     04742605
                                                                        04742705
   If Pool >< 'SYSTEM' Then                                             04742805
   If Pool >< 'SYSPLEX' Then Pool = 'SYSTEM'                            04742905
                                                                        04743005
   RC = SHARVGET(Pool, 'AOM.ENV.'PoviName'.TYPE')                       04744005
   If RC = 8 Then Do                                                    04745005
      void = value('AOM.ENV.'PoviName'.APPLID', PoviAppl)               04746105
      void = value('AOM.ENV.'PoviName'.TYPE', PoviType)                 04746505
      If PoviUser >< '' Then                                            04746705
      void = value('AOM.ENV.'PoviName'.USERID', PoviUser)               04747105
      If PoviPass >< '' Then                                            04747505
      void = value('AOM.ENV.'PoviName'.PASSWORD', PoviPass)             04747905
      If PoviTrace >< '' Then                                           04748305
      void = value('AOM.ENV.'PoviName'.TRACE', PoviTrace)               04748705
      If PoviLogon >< '' Then                                           04749105
      void = value('AOM.ENV.'PoviName'.LOGONSCRIPT', PoviLogon)         04749505
      If PoviLevel >< '' Then                                           04749905
      void = value('AOM.ENV.'PoviName'.DIAGNOSTICLEVEL', PoviLevel)     04750305
                                                                        04750605
      RC = SHARVPUT(Pool, 'AOM.ENV.'PoviName'.')                        04750705
                                                                        04750805
      HTML = '<html><head><title>Show POVI Appl</title></head>'!!,      04750905
             '<body>'!!,                                                04751005
             '<h3 align="LEFT">POVI Environment 'PoviName'</h3>'!!,     04751105
             '<table border=0 cellpadding=3 cellspacing=0>'!!,          04751205
             '<form method="get" action="/POVI">'!!,                    04751305
             '<tr><td>Environment Name</td><td>'!!,                     04751405
              '<input type="hidden" name="Name" value="'!!,             04751505
              PoviName'">'PoviName !!,                                  04751605
              '</td></tr>'!!,                                           04751705
              '<tr><td>Application Id</td><td>'!!,                      04751805
              '<input name="Appl" size=8 value="'PoviAppl'">'!!,        04751905
              '</tr></td>'!!,                                           04752005
              '<tr><td>Type</td><td>'!!,                                04752105
              '<input name="Type" size=8 value="'PoviType'">'!!,        04752205
              '</tr></td>'!!,                                           04752305
              '<tr><td>User</td><td>'!!,                                04752405
              '<input name="Userid" size=8 value="'PoviUser'">'!!,      04752505
              '</tr></td>'!!,                                           04752605
              '<tr><td>Password</td><td>'!!,                            04752705
              '<input name="Password" size=8 value="'PoviPass'">'!!,    04752805
              '</tr></td>'!!,                                           04752905
              '<tr><td>Trace</td><td>'!!,                               04753005
              '<input name="Trace" size=8 value="'PoviTrace'">'!!,      04753105
              '</tr></td>'!!,                                           04753205
              '<tr><td>Logon Script</td><td>'!!,                        04753305
              '<input name="Logon" size=8 value="'PoviLogon'">'!!,      04753405
              '</tr></td>'!!,                                           04753505
              '<tr><td>Trace Level</td><td>'!!,                         04753605
              '<input name="Level" size=8 value="'PoviLevel'">'!!,      04753705
              '</tr></td>'!!,                                           04753805
              '<tr><td>'!!,                                             04753905
              '<input type="hidden" name="Pool" value="'Pool'">'!!,     04754005
              '</td></tr>'!!,                                           04754105
             '</table>'!!,                                              04754205
             '<table border=0 cellpadding=0 cellspacing=12>'!!,         04754305
             '<tr><td>'!!,                                              04754405
             '<input type="submit" name="Mode" value="Update">'!!,      04754505
             '</td><td>'!!,                                             04754605
             '<input type="submit" name="Mode" value="Delete">'!!,      04754705
             '</td><td>'!!,                                             04754805
             '<input type="submit" name="Mode" value="Cancel">'!!,      04754905
             '</td></tr></table></form>'!!,                             04755005
             MsgId(,'Environment defined')!!,                           04755105
             '</body></html>'                                           04755205
                                                                        04755305
      End                                                               04755705
                                                                        04755805
   Else Do                                                              04755905
      If RC = 0 Then Do                                                 04756005
         HTML = '<html><head><title>Define POVI</title></head>'!!,      04756105
                '<body>'!!,                                             04756205
                MsgId(,'Environment' PoviName 'already defined')!!,     04756305
                '</body></html>'                                        04756905
         End                                                            04757005
      Else Do                                                           04757105
         HTML = '<html><head><title>Define POVI</title></head>'!!,      04757205
                '<body>'!!,                                             04757305
                MsgId(,'SHARVGET failed, RC='RC)!!,                     04757405
                '</body></html>'                                        04757505
         End                                                            04757605
      End                                                               04757705
                                                                        04757805
   HTTP._MsgBody = HTML                                                 04757905
   HTTP._MsgBody = e2a(HTTP._MsgBody)                                   04758005
   HTTP._Status = 200                                                   04758105
   Return                                                               04758205
                                                                        04758305
                                                                        04758404
DisplayPOVI: Procedure Expose HTTP. GLB. (CC)                           04758504
                                                                        04758604
   Pool = "SYSTEM"                                                      04758704
   showcmd = "SHOW RSVS(AOM.ENV.*.TYPE) PATTERN",                       04758803
                  "POOL("Pool") LIMIT(0) NODATA"                        04758903
                                                                        04759003
   RC = afshow(showcmd)                                                 04759103
   If RC = 0 Then Do                                                    04759203
      HTML = '<html><head><title>Show POVI Appls</title></head>'!!,     04759305
             '<body>'!!,                                                04759403
             '<h3 align="LEFT">Available POVI Environments</h3>'!!,     04759505
             '<table border=0 cellpadding=3 cellspacing=0>'!!,          04759605
             '<input type="hidden" name="Mode" value="Select">'!!,      04759705
             '<tr valign="middle">' !!,                                 04759805
             '<th>Env Name</th>'!!,                                     04759905
             '<th>Appl Id</th>'!!,                                      04760005
             '<th>Type</th>'!!,                                         04760105
             '<th>User</th>'!!,                                         04760205
             '<th>Trace</th>'!!,                                        04760305
             '<th>Logon Script</th>'!!,                                 04760405
             '<th>Diagnose Level</th></tr>'                             04760505
                                                                        04760604
      VarName = ''                                                      04760704
      Do i = 1 To AFSHOW.0                                              04760804
         Parse Var AFSHOW.i msgid msg                                   04760904
         If msgid = 'šAOP0767' Then Do                                  04761004
            If substr(msg,1,6) = 'NAME =' Then Do                       04761104
               If VarName >< '' Then Do                                 04761204
                  Call POVItr VarName                                   04761304
                  End                                                   04761404
               Varname = strip(substr(msg,7))                           04761504
               End                                                      04761604
            Else Do                                                     04761704
               VarName = VarName !! strip(msg)                          04761804
               End                                                      04761904
            End                                                         04762004
         End                                                            04762104
      If VarName >< '' Then Do                                          04762204
         Call POVItr VarName                                            04762304
         End                                                            04762404
      HTML = HTML !! '</table></body></html>'                           04762505
      End                                                               04762604
   Else Do                                                              04762704
      HTML = '<html><head><title>Show RSVS</title></head>'!!,           04762804
             '<body>'!!,                                                04762904
             MsgId(,'SHOW Command failed with RC='RC)                   04763005
      Do i = 1 to afshow.0                                              04763104
         HTML = HTML !! AFSHOW.a !! CRLF                                04763204
         End                                                            04763304
      HTML = HTML !! '</body></html>'                                   04763404
      End                                                               04763504
                                                                        04763604
                                                                        04763704
   HTTP._MsgBody = HTML                                                 04763804
   HTTP._MsgBody = e2a(HTTP._MsgBody)                                   04763904
   HTTP._Status = 200                                                   04764004
   Return                                                               04764104
                                                                        04764204
                                                                        04764304
ModelPOVI: Procedure Expose HTTP. GLB. (CC)                             04764405
/* TODO */                                                              04764505
   Parse Arg RequestParms                                               04764605
                                                                        04764705
   Parse Var RequestParms . 'Name=' PoviName '&'                        04764805
                                                                        04764905
   Pool = "SYSTEM"                                                      04765005
                                                                        04765105
   RC = SHARVGET(Pool, 'AOM.ENV.'PoviName'.TYPE')                       04765205
   If RC = 0 Then Do                                                    04765305
      PoviAppl  = POVIRSVS(Pool, PoviName, 'Applid')                    04765405
      PoviType  = POVIRSVS(Pool, PoviName, 'Type')                      04765505
      PoviUser  = POVIRSVS(Pool, PoviName, 'Userid', 'N')               04765605
      PoviPass  = POVIRSVS(Pool, PoviName, 'Password', 'N')             04765705
      PoviTrace = POVIRSVS(Pool, PoviName, 'Trace', 'N')                04765805
      PoviLogon = POVIRSVS(Pool, PoviName, 'LogonScript', 'N')          04765905
      PoviLevel = POVIRSVS(Pool, PoviName, 'DiagnoseLevel', 'N')        04766005
                                                                        04766105
      HTML = '<html><head><title>Show POVI Appl</title></head>'!!,      04766205
             '<body>'!!,                                                04766305
             '<h3 align="LEFT">POVI Environment 'PoviName'</h3>'!!,     04766405
             '<table border=0 cellpadding=3 cellspacing=0>'!!,          04766505
             '<form method="get" action="/POVI">'!!,                    04766605
             '<tr><td>'!!,                                              04766705
             '<input type="hidden" name="Name" value="'PoviName'">'!!,  04766805
             '</td></tr>'!!,                                            04766905
             '<tr><td>Application Id</td><td>'!!,                       04767005
             '<input name="Appl" size=8 value="'PoviAppl'">'!!,         04767105
             '</td></tr>'!!,                                            04767205
             '<tr><td>Type</td><td>'!!,                                 04767305
             '<input name="Type" size=8 value="'PoviType'">'!!,         04767405
             '</td></tr>'!!,                                            04767505
             '<tr><td>User</td><td>'!!,                                 04767605
             '<input name="Userid" size=8 value="'PoviUser'">'!!,       04767705
             '</td></tr>'!!,                                            04767805
             '<tr><td>Password</td><td>'!!,                             04767905
             '<input name="Password" size=8 value="'PoviPass'">'!!,     04768005
             '</td></tr>'!!,                                            04768105
             '<tr><td>Trace</td><td>'!!,                                04768205
             '<input name="Trace" size=8 value="'PoviTrace'">'!!,       04768305
             '</td></tr>'!!,                                            04768405
             '<tr><td>Logon Script</td><td>'!!,                         04768505
             '<input name="Logon" size=8 value="'PoviLogon'">'!!,       04768605
             '</td></tr>'!!,                                            04768705
             '<tr><td>Trace Level</td><td>'!!,                          04768805
             '<input name="Level" size=8 value="'PoviLevel'">'!!,       04768905
             '</td></tr>'!!,                                            04769005
             '<tr><td>'!!,                                              04769105
             '<input type="hidden" name="Pool" value="'Pool'">'!!,      04769205
             '</td></tr>'!!,                                            04769305
             '</table>'!!,                                              04769405
             '<table border=0 cellpadding=0 cellspacing=12>'!!,         04769505
             '<tr><td>'!!,                                              04769605
             '<input type="submit" name="Mode" value="Update">'!!,      04769705
             '</td><td>'!!,                                             04769805
             '<input type="submit" name="Mode" value="Delete">'!!,      04769905
             '</td><td>'!!,                                             04770005
             '<input type="submit" name="Mode" value="Cancel">'!!,      04770105
             '</td></tr></table></form></body></html>'                  04770205
      End                                                               04770305
   Else Do                                                              04770405
      HTML = '<html><head><title>Select RSVS</title></head>'!!,         04770505
             '<body>'!!,                                                04770605
             Msgid(, 'Environment' PoviName 'not defined, RC='RC)!!,    04770705
             '</body></html>'                                           04770905
      End                                                               04771005
                                                                        04771105
   HTTP._MsgBody = HTML                                                 04771205
   HTTP._MsgBody = e2a(HTTP._MsgBody)                                   04771305
   HTTP._Status = 200                                                   04771405
   Return                                                               04771505
                                                                        04771605
                                                                        04771705
SelectPOVI: Procedure Expose HTTP. GLB. (CC)                            04771805
                                                                        04771905
   Parse Arg RequestParms                                               04772005
                                                                        04772105
   Parse Var RequestParms . 'Name=' PoviName '&'                        04772205
                                                                        04772305
   Pool = "SYSTEM"                                                      04772405
                                                                        04772505
   RC = SHARVGET(Pool, 'AOM.ENV.'PoviName'.TYPE')                       04772605
   If RC = 0 Then Do                                                    04772705
      PoviAppl  = POVIRSVS(Pool, PoviName, 'Applid')                    04772805
      PoviType  = POVIRSVS(Pool, PoviName, 'Type')                      04772905
      PoviUser  = POVIRSVS(Pool, PoviName, 'Userid', 'N')               04773005
      PoviPass  = POVIRSVS(Pool, PoviName, 'Password', 'N')             04773105
      PoviTrace = POVIRSVS(Pool, PoviName, 'Trace', 'N')                04773205
      PoviLogon = POVIRSVS(Pool, PoviName, 'LogonScript', 'N')          04773305
      PoviLevel = POVIRSVS(Pool, PoviName, 'DiagnoseLevel', 'N')        04773405
                                                                        04773505
      HTML = '<html><head><title>Show POVI Appl</title></head>'!!,      04773605
             '<body>'!!,                                                04773705
             '<h3 align="LEFT">POVI Environment 'PoviName'</h3>'!!,     04773805
             '<table border=0 cellpadding=3 cellspacing=0>'!!,          04773905
             '<form method="get" action="/POVI">'!!,                    04774005
             '<tr><td>'!!,                                              04774105
             '<input type="hidden" name="Name" value="'PoviName'">'!!,  04774205
             '</td></tr>'!!,                                            04774305
             '<tr><td>Application Id</td><td>'!!,                       04774405
             '<input name="Appl" size=8 value="'PoviAppl'">'!!,         04774505
             '</td></tr>'!!,                                            04774605
             '<tr><td>Type</td><td>'!!,                                 04774705
             '<input name="Type" size=8 value="'PoviType'">'!!,         04774805
             '</td></tr>'!!,                                            04774905
             '<tr><td>User</td><td>'!!,                                 04775005
             '<input name="Userid" size=8 value="'PoviUser'">'!!,       04775105
             '</td></tr>'!!,                                            04775205
             '<tr><td>Password</td><td>'!!,                             04775305
             '<input name="Password" size=8 value="'PoviPass'">'!!,     04775405
             '</td></tr>'!!,                                            04775505
             '<tr><td>Trace</td><td>'!!,                                04775605
             '<input name="Trace" size=8 value="'PoviTrace'">'!!,       04775705
             '</td></tr>'!!,                                            04775805
             '<tr><td>Logon Script</td><td>'!!,                         04775905
             '<input name="Logon" size=8 value="'PoviLogon'">'!!,       04776005
             '</td></tr>'!!,                                            04776105
             '<tr><td>Trace Level</td><td>'!!,                          04776205
             '<input name="Level" size=8 value="'PoviLevel'">'!!,       04776305
             '</td></tr>'!!,                                            04776405
             '<tr><td>'!!,                                              04776505
             '<input type="hidden" name="Pool" value="'Pool'">'!!,      04776605
             '</td></tr>'!!,                                            04776705
             '</table>'!!,                                              04776805
             '<table border=0 cellpadding=0 cellspacing=12>'!!,         04776905
             '<tr><td>'!!,                                              04777005
             '<input type="submit" name="Mode" value="Update">'!!,      04777105
             '</td><td>'!!,                                             04777205
             '<input type="submit" name="Mode" value="Delete">'!!,      04777305
             '</td><td>'!!,                                             04777405
             '<input type="submit" name="Mode" value="Cancel">'!!,      04777505
             '</td></tr></table></form></body></html>'                  04777605
      End                                                               04777705
   Else Do                                                              04777805
      HTML = '<html><head><title>Select RSVS</title></head>'!!,         04777905
             '<body>'!!,                                                04778005
             Msgid(, 'Environment' PoviName 'not defined, RC='RC)!!,    04778105
             '</body></html>'                                           04778205
      End                                                               04778305
                                                                        04778405
   HTTP._MsgBody = HTML                                                 04778505
   HTTP._MsgBody = e2a(HTTP._MsgBody)                                   04778605
   HTTP._Status = 200                                                   04778705
   Return                                                               04778805
                                                                        04778905
                                                                        04779005
UpdatePOVI: Procedure Expose HTTP. GLB. (CC)                            04779105
                                                                        04779205
   Parse Arg RequestParms                                               04779305
                                                                        04779405
   Parse Var RequestParms . 'Name=' PoviName '&'                        04779505
   Parse Var RequestParms . 'Appl=' PoviAppl '&'                        04779605
   Parse Var RequestParms . 'Type=' PoviType '&'                        04779705
   Parse Var RequestParms . 'Userid=' PoviUser '&'                      04779805
   Parse Var RequestParms . 'Password=' PoviPass '&'                    04779905
   Parse Var RequestParms . 'Trace=' PoviTrace '&'                      04780005
   Parse Var RequestParms . 'Logon=' PoviLogon '&'                      04780105
   Parse Var RequestParms . 'Level=' PoviLevel '&'                      04780205
                                                                        04780305
   Pool = "SYSTEM"                                                      04780405
                                                                        04780505
   RC = SHARVGET(Pool, 'AOM.ENV.'PoviName'.TYPE')                       04780605
   If RC = 0 Then Do                                                    04780705
      If PoviAppl >< '' Then Do                                         04780805
         void = value('AOM.ENV.'PoviName'.APPLID', PoviAppl)            04780905
         RC = SHARVPUT(Pool, 'AOM.ENV.'PoviName'.APPLID')               04781005
         End                                                            04781105
                                                                        04781205
      void = value('AOM.ENV.'PoviName'.TYPE', PoviType)                 04781305
                                                                        04781405
      If PoviUser = '' Then Do                                          04781505
         RC = SHARVDEL(Pool, 'AOM.ENV.'PoviName'.USERID')               04781605
         End                                                            04781705
      Else Do                                                           04781805
         void = value('AOM.ENV.'PoviName'.USERID', PoviUser)            04781905
         RC = SHARVPUT(Pool, 'AOM.ENV.'PoviName'.USERID')               04782005
         End                                                            04782105
                                                                        04782205
      If PoviPass = '' Then Do                                          04782305
         RC = SHARVDEL(Pool, 'AOM.ENV.'PoviName'.PASSWORD')             04782405
         End                                                            04782505
      Else Do                                                           04782605
         void = value('AOM.ENV.'PoviName'.PASSWORD', PoviPass)          04782705
         RC = SHARVPUT(Pool, 'AOM.ENV.'PoviName'.PASSWORD')             04782805
         End                                                            04782905
                                                                        04783005
      If PoviTrace = '' Then Do                                         04783105
         RC = SHARVDEL(Pool, 'AOM.ENV.'PoviName'.TRACE')                04783205
         End                                                            04783305
      Else Do                                                           04783405
         void = value('AOM.ENV.'PoviName'.TRACE', PoviTrace)            04783505
         RC = SHARVPUT(Pool, 'AOM.ENV.'PoviName'.TRACE')                04783605
         End                                                            04783705
                                                                        04783805
      If PoviLogon = '' Then Do                                         04783905
         RC = SHARVDEL(Pool, 'AOM.ENV.'PoviName'.LOGONSCRIPT')          04784005
         End                                                            04784105
      Else Do                                                           04784205
         void = value('AOM.ENV.'PoviName'.LOGONSCRIPT', PoviLogon)      04784305
         RC = SHARVPUT(Pool, 'AOM.ENV.'PoviName'.LOGONSCRIPT')          04784405
         End                                                            04784505
                                                                        04784605
      If PoviLevel = '' Then Do                                         04784705
         RC = SHARVDEL(Pool, 'AOM.ENV.'PoviName'.DIAGNOSTICLEVEL')      04784805
         End                                                            04784905
      Else Do                                                           04785005
         void = value('AOM.ENV.'PoviName'.DIAGNOSTICLEVEL', PoviLevel)  04785105
         RC = SHARVPUT(Pool, 'AOM.ENV.'PoviName'.DIAGNOSTICLEVEL')      04785205
         End                                                            04785305
                                                                        04785405
      RC = SHARVPUT(Pool, 'AOM.ENV.'PoviName'.')                        04785505
                                                                        04785605
      HTML = '<html><head><title>Show POVI Appl</title></head>'!!,      04785705
             '<body>'!!,                                                04785805
             '<h3 align="LEFT">POVI Environment 'PoviName'</h3>'!!,     04785905
             '<table border=0 cellpadding=3 cellspacing=0>'!!,          04786005
             '<form method="get" action="/POVI">'!!,                    04786105
              '<tr><td>Application Id</td><td>'!!,                      04786205
              '<input type="hidden" name="Name" value="'PoviName'">'!!, 04786305
              '<input name="Appl" size=8 value="'PoviAppl'">'!!,        04786405
              '</tr></td>'!!,                                           04786505
              '<tr><td>Type</td><td>'!!,                                04786605
              '<input name="Type" size=8 value="'PoviType'">'!!,        04786705
              '</tr></td>'!!,                                           04786805
              '<tr><td>User</td><td>'!!,                                04786905
              '<input name="Userid" size=8 value="'PoviUser'">'!!,      04787005
              '</tr></td>'!!,                                           04787105
              '<tr><td>Password</td><td>'!!,                            04787205
              '<input name="Password" size=8 value="'PoviPass'">'!!,    04787305
              '</tr></td>'!!,                                           04787405
              '<tr><td>Trace</td><td>'!!,                               04787505
              '<input name="Trace" size=8 value="'PoviTrace'">'!!,      04787605
              '</tr></td>'!!,                                           04787705
              '<tr><td>Logon Script</td><td>'!!,                        04787805
              '<input name="Logon" size=8 value="'PoviLogon'">'!!,      04787905
              '</tr></td>'!!,                                           04788005
              '<tr><td>Trace Level</td><td>'!!,                         04788105
              '<input name="Level" size=8 value="'PoviLevel'">'!!,      04788205
              '</tr></td>'!!,                                           04788305
              '<tr><td>'!!,                                             04788405
              '<input type="hidden" name="Pool" value="'Pool'">'!!,     04788505
              '</td></tr>'!!,                                           04788605
             '</table>'!!,                                              04788705
             '<table border=0 cellpadding=0 cellspacing=12>'!!,         04788805
             '<tr><td>'!!,                                              04788905
             '<input type="submit" name="Mode" value="Update">'!!,      04789005
             '</td><td>'!!,                                             04789105
             '<input type="submit" name="Mode" value="Delete">'!!,      04789205
             '</td><td>'!!,                                             04789305
             '<input type="submit" name="Mode" value="Cancel">'!!,      04789405
             '</td></tr></table></form>'!!,                             04789505
             MsgId(,'Environment changed')!!,                           04789605
             '</body></html>'                                           04789705
                                                                        04789805
      HTTP._MsgBody = HTML                                              04789905
      HTTP._MsgBody = e2a(HTTP._MsgBody)                                04790005
      HTTP._Status = 200                                                04790105
      End                                                               04790205
   Else Do                                                              04790305
      HTTP._Status = 404                                                04790405
      End                                                               04790505
   Return                                                               04790605
                                                                        04790705
                                                                        04790805
DeletePOVI: Procedure Expose HTTP. GLB. (CC)                            04790905
                                                                        04791005
   Parse Arg RequestParms                                               04791105
                                                                        04791205
   Parse Var RequestParms . 'Name=' PoviName '&'                        04791305
                                                                        04791405
   Pool = "SYSTEM"                                                      04791505
                                                                        04791605
   PoviName = translate(PoviName)                                       04791705
                                                                        04791805
   RC = SHARVDEL(Pool, 'AOM.ENV.'PoviName'.')                           04791905
   If RC = 0 Then Do                                                    04792005
      HTML = '<html><head><title>Delete RSVS</title></head>'!!,         04792105
             '<body>'!!,                                                04792205
             MsgId(, 'Environment' PoviName 'deleted')!!,               04792305
             '</body></html>'                                           04792405
      End                                                               04792505
   Else Do                                                              04792605
      HTML = '<html><head><title>Show RSVS</title></head>'!!,           04792705
             '<body>'!!,                                                04792805
             Msgid(, 'Environment delete failed for' PoviName !!,       04792905
             ', RC='RC)!!,                                              04793005
             '</body></html>'                                           04793105
      End                                                               04793205
                                                                        04793305
   HTTP._MsgBody = HTML                                                 04793405
   HTTP._MsgBody = e2a(HTTP._MsgBody)                                   04793505
   HTTP._Status = 200                                                   04793605
   Return                                                               04793705
                                                                        04793805
                                                                        04793905
CancelPOVI: Procedure Expose HTTP. GLB. (CC)                            04794005
                                                                        04794105
   HTML = '<html><head><title>Cancel POVI</title></head>'!!,            04794205
          '<body>'!!,                                                   04794305
           MsgId(, 'Request canceled') !!,                              04794405
          '</body></html>'                                              04794505
                                                                        04794605
   HTTP._MsgBody = HTML                                                 04794705
   HTTP._MsgBody = e2a(HTTP._MsgBody)                                   04794805
   HTTP._Status = 200                                                   04794905
   Return                                                               04795005
                                                                        04795105
                                                                        04795205
                                                                        04795305
                                                                        04796005
POVItr:                                                                 04798204
                                                                        04798304
   Parse Arg VarName                                                    04798404
                                                                        04798504
   Parse Var VarName 'AOM.ENV.' PoviName '.' .                          04798605
   PoviAppl  = POVIRSVS(Pool, PoviName, 'Applid')                       04798705
   PoviType  = POVIRSVS(Pool, PoviName, 'Type')                         04798805
   PoviUser  = POVIRSVS(Pool, PoviName, 'Userid')                       04798905
   PoviTrace = POVIRSVS(Pool, PoviName, 'Trace')                        04799005
   PoviLogon = POVIRSVS(Pool, PoviName, 'LogonScript')                  04799105
   PoviLevel = POVIRSVS(Pool, PoviName, 'DiagnoseLevel')                04799205
                                                                        04799304
   HTML = HTML !! '<tr valign="middle">'!!,                             04799405
                  '<td>'!!,                                             04799505
                  '<a href="/POVI?Mode=Select&Name='PoviName'">'!!,     04799605
                  PoviName'</a></td>'!!,                                04799705
                  '<td>'PoviAppl'</td>'!!,                              04799805
                  '<td>'!!,                                             04799905
                  '<a href="/POVI?Mode=Select&Name='PoviType'">'!!,     04800005
                  PoviType'</a></td>'!!,                                04800105
                  '<td>'PoviUser'</td>'!!,                              04800205
                  '<td>'PoviTrace'</td>'!!,                             04800305
                  '<td>'PoviLogon'</td>'!!,                             04800405
                  '<td>'PoviLevel'</td></tr>'                           04800505
   Return                                                               04800604
                                                                        04800704
                                                                        04800804
ManageRSVS: Procedure Expose HTTP. GLB. (CC)                            04800904
                                                                        04801004
   Parse Arg RequestParms                                               04801104
                                                                        04801204
   RequestParms = RequestParms !! '&'                                   04801304
                                                                        04801404
   Parse Var RequestParms . 'Mode=' Mode '&'                            04801504
                                                                        04801604
   Select                                                               04801704
      When Mode = 'Define'  Then Call DefineRSVS RequestParms           04801804
      When Mode = 'Delete'  Then Call DeleteRSVS RequestParms           04801904
      When Mode = 'Display' Then Call DisplayRSVS RequestParms          04802004
      When Mode = 'Select'  Then Call SelectRSVS RequestParms           04802104
      When Mode = 'Update'  Then Call UpdateRSVS RequestParms           04802204
      When Mode = 'Cancel'  Then Call CancelRSVS RequestParms           04802304
      Otherwise                                                         04802404
      HTTP._Status = 501                                                04802504
      HTTP._MsgBody = ''                                                04802604
      End                                                               04802704
                                                                        04802804
   Return                                                               04802904
                                                                        04803004
                                                                        04803104
DefineRSVS: Procedure Expose HTTP. GLB. (CC)                            04803204
                                                                        04803304
   Parse Arg RequestParms                                               04803404
                                                                        04803504
   Parse Var RequestParms . 'Name=' VarName '&' .                       04803602
   Parse Var RequestParms . 'Value=' VarValue '&' .                     04803702
   Parse Var RequestParms . 'Pool=' Pool '&' .                          04803802
                                                                        04803902
   VarName = translate(xx2c(translate(VarName, ' ', '+')))              04804002
   VarValue = xx2c(translate(VarValue, ' ', '+'))                       04804102
                                                                        04804202
   If Pool >< 'SYSTEM' Then                                             04804302
   If Pool >< 'SYSPLEX' Then Pool = 'SYSTEM'                            04804402
                                                                        04804502
   RC = SHARVGET(Pool, VarName)                                         04804602
   If RC = 8 Then Do                                                    04804702
      void = value(VarName, VarValue)                                   04804802
      RC = SHARVPUT(Pool, VarName)                                      04804902
      If RC = 0 Then Do                                                 04805002
         HTML = '<html><head><title>Define RSVS</title></head>'!!,      04805102
                '<body>'!!,                                             04805202
                '<table border=0 cellpadding=0 cellspacing=3>'!!,       04805302
                '<tr><td valign="top">'VarName'</td>'!!,                04805402
                    '<td valign="top">'value(VarName)'</td></tr>'!!,    04805502
                '</table>'!!,                                           04805605
                MsgId(,'Variable define completed')!!,                  04805705
                '</body></html>'                                        04805805
         End                                                            04805902
      Else Do                                                           04806002
         HTML = '<html><head><title>Show RSVS</title></head>'!!,        04806102
                '<body>'!!,                                             04806202
                MsgId(,'Variable define failed for 'VarName)!!,         04806305
                '</body></html>'                                        04806404
         End                                                            04806502
      End                                                               04806602
   Else Do                                                              04806702
      HTML = '<html><head><title>Show RSVS</title></head>'!!,           04806802
             '<body>'!!,                                                04806902
             MsgId(,'Variable define failed for 'VarName)!!,            04807005
             '</body></html>'                                           04807105
      End                                                               04807302
                                                                        04807402
   HTTP._MsgBody = HTML                                                 04807502
   HTTP._MsgBody = e2a(HTTP._MsgBody)                                   04807602
   HTTP._Status = 200                                                   04807702
   Return                                                               04807802
                                                                        04807902
                                                                        04808002
DisplayRSVS: Procedure Expose HTTP. GLB. (CC)                           04808102
                                                                        04808202
   Parse Arg RequestParms                                               04808302
                                                                        04808402
   Parse Var RequestParms . 'Name=' VarName '&' .                       04808502
   Parse Var RequestParms . 'Pool=' Pool '&' .                          04808602
                                                                        04809002
   VarName = translate(xx2c(translate(VarName, ' ', '+')))              04821002
                                                                        04822002
   If Pool >< 'SYSTEM' Then                                             04890002
   If Pool >< 'SYSPLEX' Then Pool = 'SYSTEM'                            04900002
                                                                        04910002
   Data = ''                                                            04911002
   If pos('*', VarName) = 0 Then Do                                     04912002
      Pattern = ''                                                      04912302
      If right(VarName,1) >< '.' Then VarName = VarName'.'              04912402
      End                                                               04912502
   Else Pattern = 'PATTERN'                                             04912602
                                                                        04913002
   showcmd = "SHOW RSVS("VarName")",                                    04920002
             "POOL("Pool") "Pattern "LIMIT(0) NODATA"                   04930002
                                                                        04940002
   RC = afshow(showcmd)                                                 04950002
   If RC = 0 Then Do                                                    04960002
      HTML = '<html><head><title>Show RSVS</title></head>'!!,           04970002
             '<body>'!!,                                                04980002
             '<h3 align="LEFT">Result of SHOW Command</h3>'!!,          04990002
             '<table border=0 cellpadding=0 cellspacing=3>'!!,          05000002
             '<input type="hidden" name="Mode" value="Select">'         05020002
                                                                        05030002
      VarName = ''                                                      05040002
      Do i = 1 To AFSHOW.0                                              05050002
         Parse Var AFSHOW.i msgid msg                                   05060002
         If msgid = 'šAOP0767' Then Do                                  05070002
            If substr(msg,1,6) = 'NAME =' Then Do                       05080002
               If VarName >< '' Then Do                                 05090002
                  Call TR VarName, GetVarValue(Pool, VarName)           05100002
                  End                                                   05110002
               Varname = strip(substr(msg,7))                           05120002
               End                                                      05130002
            Else Do                                                     05140002
               VarName = VarName !! strip(msg)                          05150002
               End                                                      05160002
            End                                                         05170002
         End                                                            05180002
      If VarName >< '' Then Do                                          05190002
         Call TR VarName, GetVarValue(Pool, VarName)                    05200002
         End                                                            05210002
      HTML = HTML !! '</form></table></body></html>'                    05220002
      End                                                               05230002
   Else Do                                                              05240002
      HTML = '<html><head><title>Show RSVS</title></head>'!!,           05250002
             '<body>'!!,                                                05260002
             MsgId(,'SHOW Command failed with RC='RC)!!,                05262005
             '</body></html>'                                           05263005
      Do i = 1 to afshow.0                                              05280002
         HTML = HTML !! AFSHOW.a !! CRLF                                05290002
         End                                                            05300002
      HTML = HTML !! '</body></html>'                                   05310002
      End                                                               05320002
                                                                        05330002
                                                                        05340002
   HTTP._MsgBody = HTML                                                 05350002
   HTTP._MsgBody = e2a(HTTP._MsgBody)                                   05360002
   HTTP._Status = 200                                                   05370002
   Return                                                               05380002
                                                                        05390002
                                                                        05400002
SelectRSVS: Procedure Expose HTTP. GLB. (CC)                            05410002
                                                                        05420002
   Parse Arg RequestParms                                               05430002
                                                                        05440002
   Parse Var RequestParms . 'Name=' VarName '&' .                       05460002
   Parse Var RequestParms . 'Pool=' Pool '&' .                          05470002
                                                                        05480002
   VarName = translate(xx2c(translate(VarName, ' ', '+')))              05481002
                                                                        05483002
   If Pool >< 'SYSTEM' Then                                             05490002
   If Pool >< 'SYSPLEX' Then Pool = 'SYSTEM'                            05500002
                                                                        05510002
   RC = SHARVGET(Pool, VarName)                                         05520002
                                                                        05530002
   If RC = 0 Then Do                                                    05540002
      HTML = '<html><head><title>Select RSVS</title></head>'!!,         05560002
             '<body>'!!,                                                05570002
             '<h3 align="LEFT"> </h3>'!!,                               05580002
             '<form method="get" action="/RSVS">'!!,                    05621002
             '<table border=0 cellpadding=0 cellspacing=3>'!!,          05621102
             '<tr><td valign="top">'!!,                                 05621202
              '<input type="hidden" name="Name" value="'!!,             05621302
              VarName'">'VarName'</td></tr>'!!,                         05621402
              '<tr><td valign="top">'!!,                                05621702
              '<input name="Value" size=95 maxsize=4096 value="'!!,     05621802
              value(VarName)'">'!!,                                     05621902
              '<input type="hidden" name="OldValue" value="'!!,         05622102
              value(VarName)'">'!!,                                     05622202
              '<input type="hidden" name="Pool" value="'Pool'">'!!,     05622302
              '</td></tr>'!!,                                           05622402
         '<tr><td> Length of VarName:' length(VarName)'</td></tr>'!!,   05622502
         '<tr><td>Length of VarValue:' length(value(VarName))!!,        05622602
         '</td></tr>'!!,                                                05622702
             '</table>'!!,                                              05622802
             '<table border=0 cellpadding=0 cellspacing=12>'!!,         05622902
             '<tr>'!!,                                                  05623002
   '<td><input type="submit" name="Mode" value="Update"> </td>'!!,      05623102
   '<td><input type="submit" name="Mode" value="Delete"> </td>'!!,      05624002
   '<td><input type="submit" name="Mode" value="Cancel"> </td>'!!,      05624202
             '</tr>'!!,                                                 05624302
             '</table></form>'                                          05624402
      End                                                               05640002
   Else Do                                                              05650002
      HTML = '<html><head><title>Show RSVS</title></head>'!!,           05660002
             '<body>'!!,                                                05670002
             MsgId(, 'Variable' VarName 'not found RC='RC) !!,          05722005
             '</body></html>'                                           05723005
      End                                                               05730002
                                                                        05740002
   HTTP._MsgBody = HTML                                                 05760002
   HTTP._MsgBody = e2a(HTTP._MsgBody)                                   05770002
   HTTP._Status = 200                                                   05780002
   Return                                                               05790002
                                                                        05800002
                                                                        05810002
UpdateRSVS: Procedure Expose HTTP. GLB. (CC)                            05811002
                                                                        05812002
   Parse Arg RequestParms                                               05813002
                                                                        05814002
   Parse Var RequestParms . 'Name=' VarName '&' .                       05816002
   Parse Var RequestParms . 'Value=' VarValue '&' .                     05816102
   Parse Var RequestParms . 'OldValue=' oldVarValue '&' .               05816202
   Parse Var RequestParms . 'Pool=' Pool '&' .                          05817002
                                                                        05818002
   VarName = translate(xx2c(translate(VarName, ' ', '+')))              05818102
   VarValue = xx2c(translate(VarValue, ' ', '+'))                       05818202
   oldVarValue = xx2c(translate(oldVarValue, ' ', '+'))                 05818302
                                                                        05818402
   If Pool >< 'SYSTEM' Then                                             05819002
   If Pool >< 'SYSPLEX' Then Pool = 'SYSTEM'                            05819102
                                                                        05819202
   RC = SHARVGET(Pool, VarName)                                         05819602
   void = value(VarName, VarValue)                                      05819702
   RC = SHARVUPD(Pool, VarName, oldVarValue)                            05819902
   If RC = 0 Then Do                                                    05820002
      HTML = '<html><head><title>Update RSVS</title></head>'!!,         05820102
             '<body>'!!,                                                05820202
             '<form method="get" action="/RSVS">'!!,                    05820402
             '<table border=0 cellpadding=0 cellspacing=3>'!!,          05820502
             '<tr><td valign="top">'!!,                                 05820602
              '<input type="hidden" name="Name" value="'!!,             05820702
              VarName'">'VarName'</td></tr>'!!,                         05820802
              '<tr><td valign="top">'!!,                                05820902
              '<input name="Value" size=95 maxsize=4096 value="'!!,     05821002
              value(VarName)'"></td></tr>'!!,                           05821102
              '<input type="hidden" name="OldValue" value="'!!,         05821202
              value(VarName)'">'!!,                                     05821302
         '<tr><td> Length of VarName:' length(VarName)'</td></tr>'!!,   05821405
         '<tr><td>Length of VarValue:' length(value(VarName))!!,        05821505
         '</td></tr>'!!,                                                05821605
             '</table>'!!,                                              05821702
             '<table border=0 cellpadding=0 cellspacing=12>'!!,         05821802
             '<tr>'!!,                                                  05821902
   '<td><input type="submit" name="Mode" value="Update"> </td>'!!,      05822002
   '<td><input type="submit" name="Mode" value="Delete"> </td>'!!,      05822102
   '<td><input type="submit" name="Mode" value="Cancel"> </td>'!!,      05822202
             '</tr>'!!,                                                 05822302
             '</table></form>'!!,                                       05822405
             MsgId(, 'Update completed')!!,                             05822505
             '</body></html>'                                           05822605
      End                                                               05822702
   Else Do                                                              05822802
      HTML = '<html><head><title>Show RSVS</title></head>'!!,           05822902
             '<body>'!!,                                                05823002
             MsgId(, 'Variable Update failed for' VarName 'RC='RC)!!,   05823105
             '</body></html>'                                           05823202
      End                                                               05823302
                                                                        05823402
   HTTP._MsgBody = HTML                                                 05823502
   HTTP._MsgBody = e2a(HTTP._MsgBody)                                   05823602
   HTTP._Status = 200                                                   05823702
   Return                                                               05823802
                                                                        05823902
                                                                        05824002
DeleteRSVS: Procedure Expose HTTP. GLB. (CC)                            05824102
                                                                        05824202
   Parse Arg RequestParms                                               05824302
                                                                        05824402
   Parse Var RequestParms . 'Name=' VarName '&' .                       05824502
   Parse Var RequestParms . 'Pool=' Pool '&' .                          05824602
                                                                        05824702
   VarName = translate(xx2c(translate(VarName, ' ', '+')))              05824802
                                                                        05824902
   If Pool >< 'SYSTEM' Then                                             05825002
   If Pool >< 'SYSPLEX' Then Pool = 'SYSTEM'                            05825102
                                                                        05825202
   RC = SHARVDEL(Pool, VarName)                                         05825302
                                                                        05825402
   If RC = 0 Then Do                                                    05825502
      HTML = '<html><head><title>Delete RSVS</title></head>'!!,         05825602
             '<body>'!!,                                                05825702
             MsgId(, 'Variable' VarName 'deleted from Pool' Pool)!!,    05825805
             '</body></html>'                                           05827005
      End                                                               05827602
   Else Do                                                              05827702
      HTML = '<html><head><title>Show RSVS</title></head>'!!,           05827802
             '<body>'!!,                                                05827902
             Msgid(, 'Variable delete failed for' VarName ', RC='RC)!!, 05828005
             '</body></html>'                                           05828802
      End                                                               05828902
                                                                        05829002
   HTTP._MsgBody = HTML                                                 05829102
   HTTP._MsgBody = e2a(HTTP._MsgBody)                                   05829202
   HTTP._Status = 200                                                   05829302
   Return                                                               05829402
                                                                        05829502
                                                                        05829602
CancelRSVS: Procedure Expose HTTP. GLB. (CC)                            05829702
                                                                        05829802
   HTML = '<html><head><title>Cancel RSVS</title></head>'!!,            05831202
          '<body>'!!,                                                   05831302
           MsgId(, 'Request canceled') !!,                              05831405
          '</body></html>'                                              05831505
                                                                        05832402
   HTTP._MsgBody = HTML                                                 05832502
   HTTP._MsgBody = e2a(HTTP._MsgBody)                                   05832602
   HTTP._Status = 200                                                   05832702
   Return                                                               05832802
                                                                        05832902
                                                                        05833002
TR1:                                                                    05833102
   HTML = HTML !! '<tr valign="middle">'                                05834002
   HTML = HTML !! '<form method="post" action="/RSVS">'                 05840002
   HTML = HTML !! '<td valign="top">'                                   05850002
   HTML = HTML !! '<input type="submit" value="Update">'                05860002
   HTML = HTML !! '</td>'                                               05870002
   HTML = HTML !! '<input type="hidden" name="Mode" value="Update">'    05880002
   HTML = HTML !! '</td>'                                               05890002
   HTML = HTML !! '<td valign="top">'                                   05900002
   HTML = HTML !! '<input name="Name" size="35" '                       05910002
   HTML = HTML !! 'value="'arg(1)'"></td>'                              05920002
   HTML = HTML !! '<td valign="top">'                                   05930002
   HTML = HTML !! '<input name="Name" size="55" '                       05940002
   HTML = HTML !! 'value="'arg(2)'"></td></form></tr>'                  05950002
   Return                                                               05960002
                                                                        05970002
TR2:                                                                    05980002
   HTML = HTML !! '<tr valign="middle">'                                05990002
   HTML = HTML !! '<form method="post" action="/RSVS">'                 06000002
   HTML = HTML !! '<td valign="top">'                                   06010002
   HTML = HTML !! '<input type="submit" value="Update">'                06020002
   HTML = HTML !! '</td>'                                               06030002
   HTML = HTML !! '<td valign="top">'                                   06040002
   HTML = HTML !! '<input type="hidden" name="Mode" value="'arg(1)'">'  06050002
   HTML = HTML !! arg(1)'</td>'                                         06060002
   HTML = HTML !! '<td valign="top">'                                   06070002
   HTML = HTML !! arg(2)'</td></form></tr>'                             06080002
   Return                                                               06090002
                                                                        06100002
                                                                        06110002
TR:                                                                     06120002
   HTML = HTML !! '<tr valign="middle">' !!,                            06130002
                  '<td valign="top">' !!,                               06140002
                  '</td>' !!,                                           06150002
                  '<td valign="top">' !!,                               06160002
                  '<a href="/RSVS?Mode=Select&Name='arg(1) !!,          06170002
                  '&Pool='Pool'">' !!,                                  06180002
                  arg(1)'</a></td>' !!,                                 06190002
                  '<td valign="top">' !!,                               06200002
                  arg(2)'</td></tr>'                                    06210002
   Return                                                               06220002
                                                                        06230002
                                                                        06240002
                                                                        06250002
ReadFile: Procedure Expose HTTP. GLB. (CC)                              06260002
                                                                        06270002
   Parse Arg FileName                                                   06280002
                                                                        06290002
   p = lastpos('/', FileName)                                           06300002
   If p > 0 Then Do                                                     06310002
      PathName = left(FileName,p)                                       06320002
      FileName = substr(FileName, p+1)                                  06330002
      End                                                               06340002
   Else PathName = ''                                                   06350002
                                                                        06360002
   If FileName = "" Then FileName = "index.html"                        06370002
                                                                        06380002
   p = lastpos('.', FileName)                                           06390002
   If p > 0 Then Do                                                     06400002
      Name = left(FileName,p-1)                                         06410002
      Ext = translate(substr(FileName, p+1))                            06420002
      End                                                               06430002
   Else Do                                                              06440002
      FileName = FileName'.html'                                        06450002
      Ext = 'HTML'                                                      06460002
      End                                                               06470002
                                                                        06480002
   Select                                                               06490002
      When Ext = 'GIF'  Then Type = 'ASCII'                             06500002
      When Ext = 'JAR'  Then Type = 'ASCII'                             06510002
      When Ext = 'JPEG' Then Type = 'ASCII'                             06520002
      Otherwise                                                         06530002
      Type = 'EBCDID'                                                   06540002
      End                                                               06550002
                                                                        06560002
   If syscalls('ON') > 3 Then Do                                        06570002
      Say 'Unable to establish the SYSCALL environment'                 06580002
      HTTP._Status = 500                                                06590002
      Return ''                                                         06600002
      End                                                               06610002
   Address SYSCALL                                                      06620002
                                                                        06630002
   PathName = HTTP._Root !! PathName !! FileName                        06640002
   Signal Off Error                                                     06650002
                                                                        06660002
   "readfile (PathName) line."                                          06670002
                                                                        06680002
/*%INCLUDE AO$EXCE */                                                   06690002
   Data = ''                                                            06700002
   Do l = 1 To line.0                                                   06710002
      Data = Data !! line.l                                             06720002
      If left(Type, 1) = 'E' Then                                       06730002
         If l < line.0 Then Data = Data !! '25'x                        06740002
      End                                                               06750002
                                                                        06760002
   RC = syscalls('OFF')                                                 06770002
                                                                        06780002
   HTTP._Status = 200                                                   06790002
   If left(Type, 1) = 'E' Then Data = e2a(Data)                         06800002
   Return Data                                                          06810002
                                                                        06820002
                                                                        06830002
SetReason: Procedure                                                    06840002
                                                                        06850002
   Parse Arg Status                                                     06860002
                                                                        06870002
        If Status = 100 Then R = "Continue"                             06880002
   Else If Status = 101 Then R = "Switching Protocols"                  06890002
   Else If Status = 200 Then R = "OK"                                   06900002
   Else If Status = 201 Then R = "Created"                              06910002
   Else If Status = 202 Then R = "Accepted"                             06920002
   Else If Status = 203 Then R = "Non-Authoritative Information"        06930002
   Else If Status = 204 Then R = "No Content"                           06940002
   Else If Status = 205 Then R = "Reset Content"                        06950002
   Else If Status = 206 Then R = "Partial Content"                      06960002
   Else If Status = 300 Then R = "Multiple Choices"                     06970002
   Else If Status = 301 Then R = "Moved Permanently"                    06980002
   Else If Status = 302 Then R = "Found"                                06990002
   Else If Status = 303 Then R = "See Other"                            07000002
   Else If Status = 304 Then R = "Not Modified"                         07010002
   Else If Status = 305 Then R = "Use Proxy"                            07020002
   Else If Status = 307 Then R = "Temporary Redirect"                   07030002
   Else If Status = 400 Then R = "Bad Request"                          07040002
   Else If Status = 401 Then R = "Unauthorized"                         07050002
   Else If Status = 402 Then R = "Payment Required"                     07060002
   Else If Status = 403 Then R = "Forbidden"                            07070002
   Else If Status = 404 Then R = "Not Found"                            07080002
   Else If Status = 405 Then R = "Method Not Allowed"                   07090002
   Else If Status = 406 Then R = "Not Acceptable"                       07100002
   Else If Status = 407 Then R = "Proxy Authentication Required"        07110002
   Else If Status = 408 Then R = "Request Time-out"                     07120002
   Else If Status = 409 Then R = "Conflict"                             07130002
   Else If Status = 410 Then R = "Gone"                                 07140002
   Else If Status = 411 Then R = "Length Required"                      07150002
   Else If Status = 412 Then R = "Precondition Failed"                  07160002
   Else If Status = 413 Then R = "Request Entity Too Large"             07170002
   Else If Status = 414 Then R = "Request-URI Too Large"                07180002
   Else If Status = 415 Then R = "Unsupported Media Type"               07190002
   Else If Status = 416 Then R = "Requested range not satisfiable"      07200002
   Else If Status = 417 Then R = "Expectation Failed"                   07210002
   Else If Status = 500 Then R = "Internal Server Error"                07220002
   Else If Status = 501 Then R = "Not Implemented"                      07230002
   Else If Status = 502 Then R = "Bad Gateway"                          07240002
   Else If Status = 503 Then R = "Service Unavailable"                  07250002
   Else If Status = 504 Then R = "Gateway Time-out"                     07260002
   Else If Status = 505 Then R = "HTTP Version not supported"           07270002
   Else R = "Unknown Extension Code"                                    07280002
                                                                        07290002
   Return R                                                             07300002
                                                                        07310002
                                                                        07320005
MsgId: Procedure                                                        07330005
                                                                        07340002
   Parse Arg MsgId, Text                                                07350005
   Return '<b>Aom.Http ('MsgId ') - ' Text '  -' date() time('L')'</b>' 07360005
                                                                        07370002
                                                                        07380002
/*                                                                      07381005
a2e: Procedure                                                          07382005
                                                                        07383005
   Call SYSVGET 'AOASCII', 'AOEBCDIC'                                   07384005
   Return translate(arg(1), AOEBCDIC, AOASCII)                          07385005
                                                                        07386005
                                                                        07387005
e2a: Procedure                                                          07390002
                                                                        07400002
   Call SYSVGET 'AOASCII', 'AOEBCDIC'                                   07410002
   Return translate(arg(1), AOASCII, AOEBCDIC)                          07420002
                                                                        07430000
                                                                        07440000
xx2c: Procedure                                                         07450000
                                                                        07460000
   Parse Arg String                                                     07470000
                                                                        07480000
   Do Forever                                                           07490000
      p = pos('%', String)                                              07500000
      If p = 0 Then Leave                                               07510000
      XX = substr(String, p+1, 2)                                       07520000
      C = a2e(x2c(XX))                                                  07530000
      String = left(String, p-1) !! C !! substr(String, p+3)            07540000
      End                                                               07550000
                                                                        07560000
   Return String                                                        07570000
*/                                                                      07580000
                                                                        07590000
GetVarValue: Procedure                                                  07600000
                                                                        07610000
   Parse Arg Pool, VarName                                              07620000
                                                                        07630000
   RC = SHARVGET(Pool, VarName)                                         07640000
   If RC = 0 Then VarValue = value(VarName)                             07650000
             Else VarValue = '++ SHARVGET RC='RC                        07660000
                                                                        07670000
   Return VarValue                                                      07680000
                                                                        07690000
                                                                        07700000
/*%INCLUDE AO$ERROR */                                                  07710000
                                                                        07720000
