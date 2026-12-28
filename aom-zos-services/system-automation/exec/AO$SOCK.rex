/*         AO$SOCK - TCPIP Socket Client Connection to AF/Operator    */00001028
/*                   for use in Environments where COMSDRCV is        */00002028
/*                   unavailable                                      */00003028
/* ------------------------------------------------------------------ */00004028
                                                                        00005028
/*                                                                      00006028
On Entry:                                                               00007028
      Socket. = ''                                                      00008028
      Socket.SubTaskId = 'AO/BATCH'                                     00009028
      Socket.ConnectHostName = 'LOCALHOST'                              00010028
      Socket.ConnectPort = 2087                                         00011028
                                                                        00012028
      Socket.LinkId            for SendId                               00013028
      Socket.ClientId          for SendId                               00014028
                                                                        00015028
On Return:                                                              00016028
      Socket.Version                                                    00017028
      Socket.HostId                                                     00018028
      Socket.HostName                                                   00019028
      Socket.Domain                                                     00020028
*/                                                                      00021028
                                                                        00022028
SockInit: Procedure expose Socket. Src.                                 00023028
                                                                        00024028
   If Socket.SubTaskId = '' Then,                                       00025028
      Socket.SubTaskId = left(translate('123456789ABXYZ',,              00026028
                              time('L'),'12X34Y56Z789AB'),8)            00027028
                                                                        00028028
   Parse Value Socket('Version'),                                       00029028
          With API_RC,                                                  00030028
               Socket.Version                                           00031028
                                                                        00032028
   Parse Value Socket('Initialize',,                                    00033028
                      Socket.SubTaskId),                                00034028
          With API_RC,                                                  00035028
               API_Data                                                 00036028
                                                                        00037028
   If API_RC = 0 Then Do                                                00038028
      Parse Value API_Data,                                             00039028
             With Socket.SubTaskId,                                     00040028
                  Socket.MaxDesc,                                       00041028
                  Socket.Service                                        00042028
      End                                                               00043028
   Else Do                                                              00044028
      Parse Value API_Data,                                             00045028
             With Error.Name,                                           00046028
                  Error.Socket,                                         00047028
                  Error.Description                                     00048028
      E = "++" Src.Exec ":"                                             00049028
      Say E "SockInit:"                                                 00050034
      Say E "Socket(Initialize) failed at" stck()","                    00050134
      Say E "   Error Number" API_RC                                    00051028
      Say E "   Message Name" Error.Name                                00052028
      Say E "   Socket Type " Error.Socket                              00053028
      Say E "   Description " Error.Description                         00054028
      Exit API_RC                                                       00055028
      End                                                               00056028
                                                                        00057028
   Parse Value Socket('GetHostId'),                                     00058028
          With API_RC,                                                  00059028
               Socket.HostId                                            00060028
                                                                        00061028
   Parse Value Socket('GetHostName'),                                   00062028
          With API_RC,                                                  00063028
               Socket.HostName                                          00064028
                                                                        00065028
   Parse Value Socket('GetDomainName'),                                 00066028
          With API_RC,                                                  00067028
               Socket.Domain                                            00068028
                                                                        00069028
   Return API_RC                                                        00070028
                                                                        00071028
                                                                        00072028
SockConnect: Procedure expose Socket. Src.                              00073028
                                                                        00074028
/*----------------------------------------------------------------*/    00075028
/*                                                                */    00076028
/* Connect to the server                                          */    00077028
/*                                                                */    00078028
/* If connect fails (ETIMEDOUT), we must close the socket,        */    00079028
/* get a new one and try to connect to the next IP Address        */    00080028
/* in the list, we received on the gethostbyname Call.            */    00081028
/*                                                                */    00082028
/*----------------------------------------------------------------*/    00083028
                                                                        00084028
   Parse Arg ConnectHostName, ConnectPort, Retries, Option              00085028
                                                                        00086028
   If words(Retries) > 1 Then Do                                        00087028
      Delay = word(Retries,2)                                           00088028
      Retries = word(Retries,1)                                         00089028
      End                                                               00090028
   If Retries = '' Then Do                                              00091028
      Retries = 1                                                       00092028
      Delay = ''                                                        00093028
      End                                                               00094028
   Else Do                                                              00095028
      If verify(Retries,'0123456789') > 0 Then Retries = 1              00096028
      If Retries > 5 Then Retries = 5                                   00097028
      Delay = ''                                                        00098028
      End                                                               00099028
   If Delay = '' Then Delay = 20                                        00100028
   Else Do                                                              00101028
      If verify(Delay,'0123456789') > 0 Then Delay = 20                 00102028
      If Delay > 120  Then Delay = 120                                  00103028
      End                                                               00104028
                                                                        00105028
   connected = 0                                                        00106028
   E = "++" Src.Exec ":"                                                00107028
                                                                        00108028
   Parse Value Socket('GetHostByName', ConnectHostName),                00109028
          With API_RC,                                                  00110028
               ConnectHostIpAddressList                                 00111028
                                                                        00112028
   If API_RC = 0 Then Do                                                00113028
      ips = words(ConnectHostIpAddressList)                             00114028
      Do i = 1 to ips                                                   00115028
         ConnectHostIpAddress.i = word(ConnectHostIpAddressList,i)      00116028
         End                                                            00117028
      ConnectHostIpAddress.0 = ips                                      00118028
      End                                                               00119028
   Else Do                                                              00120028
      ConnectHostIpAddress.1 = ConnectHostName                          00121028
      ConnectHostIpAddress.0 = 1                                        00122028
      End                                                               00123028
                                                                        00124028
   Do r = 1 To Retries Until(connected)                                 00125028
      Do i = 1 To ConnectHostIpAddress.0 Until(connected)               00126028
                                                                        00127028
         Parse Value Socket('Socket',,                                  00128028
                            'AF_INET',,                                 00129028
                            'SOCK_STREAM'),                             00130028
                With API_RC,                                            00131028
                     API_Data                                           00132028
         If API_RC = 0 Then Do                                          00133028
            Parse Value API_Data,                                       00134028
                   With Socket.SocketId                                 00135028
            End                                                         00136028
         Else Do                                                        00137028
            Parse Value API_Data,                                       00138028
                   With Error.Name,                                     00139028
                        Error.Socket,                                   00140028
                        Error.Description                               00141028
            Say E "SockConnect:"                                        00142034
            Say E "Socket(Socket) failed at" stck()","                  00142134
            Say E "   Error Number" API_RC                              00143028
            Say E "   Message Name" Error.Name                          00144028
            Say E "   Socket Type " Error.Socket                        00145028
            Say E "   Description " Error.Description                   00146028
            Exit API_RC                                                 00147028
            End                                                         00148028
                                                                        00149028
         If API_RC = 0 & Option >< '' Then Do until Option = ''         00150028
            Parse Var Option OptName '(' OptVal ')' Option              00150128
            OptName = strip(OptName)                                    00150228
            OptVal = strip(OptVal)                                      00150328
            Parse Value Socket('SetSockOpt',,                           00150428
                                Socket.SocketId,,                       00150528
                               'SOL_SOCKET',,                           00150628
                                OptName,,                               00150728
                                OptVal),                                00150828
                   With API_RC,                                         00150928
                        API_Data                                        00151028
            If API_RC > 0 Then Do                                       00152028
               Parse Value API_Data,                                    00153028
                      With Error.Name,                                  00154028
                           Error.Socket,                                00155028
                           Error.Description                            00156028
               Say E "SockConnect:"                                     00156134
               Say E "Socket(SetSockOpt) failed at" stck()","           00157033
               Say E "   Error Number" API_RC                           00158028
               Say E "   Message Name" Error.Name                       00159028
               Say E "   Socket Type " Error.Socket                     00160028
               Say E "   Description " Error.Description                00161028
               Exit API_RC                                              00162028
               End                                                      00163028
            End                                                         00164028
                                                                        00165028
         Parse Value Socket('Connect',,                                 00166028
                             Socket.SocketId,,                          00167028
                            'AF_INET',                                  00168028
                             ConnectPort,                               00169028
                             ConnectHostIpAddress.i),                   00170028
                With API_RC,                                            00171028
                     API_Data                                           00172028
         If API_RC = 0 Then Do                                          00173028
            connected = 1                                               00174028
            End                                                         00175028
         Else Do                                                        00176028
            Parse Value API_Data,                                       00177028
                   With Error.Name,                                     00178028
                        Error.Socket,                                   00179028
                        Error.Description                               00180028
            Say E "SockConnect:"                                        00180134
            Say E "Socket(Connect) failed at" stck()","                 00181033
            Say E "   Error Number" API_RC                              00182028
            Say E "   Message Name" Error.Name                          00183028
            Say E "   Socket Type " Error.Socket                        00184028
            Say E "   Description " Error.Description                   00185028
            Say E "   Socket Id   " Socket.SocketId                     00186028
            Say E "   Port Number " ConnectPort                         00187028
            Say E "   Host Address" ConnectHostIpAddress.i              00188028
                                                                        00189028
            Parse Value Socket('Close',,                                00190028
                                Socket.SocketId),                       00191028
                   With CLAPI_RC,                                       00192028
                        CLAPI_Data                                      00193028
            Socket.SocketId = ''                                        00194028
            If CLAPI_RC > 0 Then Do                                     00195028
               Parse Value CLAPI_Data,                                  00196028
                      With Error.Name,                                  00197028
                           Error.Socket,                                00198028
                           Error.Description                            00199028
               Say E "SockConnect:"                                     00199134
               Say E "Socket(Close) failed at" stck()","                00200033
               Say E "   Error Number" CLAPI_RC                         00201028
               Say E "   Message Name" Error.Name                       00202028
               Say E "   Socket Type " Error.Socket                     00203028
               Say E "   Description " Error.Description                00204028
               Exit CLAPI_RC                                            00205028
               End                                                      00206028
            If r < Retries Then Do                                      00207028
               If syscalls('ON') = 0 Then Do                            00208028
                  Address SYSCALL "sleep " Delay                        00209028
                  RC = syscalls('OFF')                                  00210028
                  End                                                   00211028
               End                                                      00212028
            End                                                         00213028
         End                                                            00214028
      End                                                               00215028
                                                                        00216028
   Return API_RC                                                        00217028
                                                                        00218028
                                                                        00219028
SockSendId: Procedure expose Socket. Src.                               00220028
                                                                        00221028
   dType = "ID"                                                         00222028
   lReply = 4096                                                        00223028
   Data = "NAME=AO/SOCKET;" !! ,                                        00224028
          "Version=1;" !! ,                                             00225028
          "MAINTENANCE=INITIAL," !! ,                                   00226028
                      " (c) Copyright Christian Kulovits 2004;" !! ,    00227028
          "DATA=EBCDIC;" !! ,                                           00228028
          "CLIENTID="Socket.ClientId";" !! ,                            00229028
          "REPLY=YES;"                                                  00230028
   lSend = length(Data)                                                 00231028
                                                                        00232028
   Buffer = ''                                                          00233028
   Buffer = overlay(Socket.LinkId, Buffer, 1, 8)                        00234028
   Buffer = overlay(dType,         Buffer, 9, 8)                        00235028
   Buffer = overlay(d2c(lReply,2), Buffer, 17, 2)                       00236030
   Buffer = overlay(d2c(lSend,2),  Buffer, 19, 2)                       00237030
   Buffer = overlay(Data,          Buffer, 21)                          00238030
                                                                        00239028
   Parse Value Socket('Send',,                                          00240028
                       Socket.SocketId,,                                00241028
                       Buffer),                                         00242028
          With API_RC,                                                  00243028
               API_Data                                                 00244028
   If API_RC > 0 Then Do                                                00245028
      Parse Value API_Data,                                             00246028
             With Error.Name,                                           00247028
                  Error.Socket,                                         00248028
                  Error.Description                                     00249028
      E = "++" Src.Exec ":"                                             00250028
      Say E "SockSendId:"                                               00250134
      Say E "Socket(Send) failed at" stck()","                          00251033
      Say E "   Error Number" API_RC                                    00252028
      Say E "   Message Name" Error.Name                                00253028
      Say E "   Socket Type " Error.Socket                              00254028
      Say E "   Description " Error.Description                         00255028
      End                                                               00256028
   Return API_RC                                                        00257028
                                                                        00258028
                                                                        00259028
SockReceive: Procedure expose Socket. Src.                              00260028
                                                                        00261028
   Parse Value Socket('Recv',,                                          00262028
                       Socket.SocketId),                                00263028
          With API_RC,                                                  00264028
               API_Data                                                 00265028
   If API_RC > 0 Then Do                                                00266028
      Parse Value API_Data,                                             00267028
             With Error.Name,                                           00268028
                  Error.Socket,                                         00269028
                  Error.Description                                     00270028
      E = "++" Src.Exec ":"                                             00271028
      Say E "SockReceive:"                                              00272034
      Say E "Socket(Recv) failed at" stck()","                          00272134
      Say E "   Error Number" API_RC                                    00273028
      Say E "   Message Name" Error.Name                                00274028
      Say E "   Socket Type " Error.Socket                              00275028
      Say E "   Description " Error.Description                         00276028
      End                                                               00277028
   Return API_RC API_Data                                               00278028
                                                                        00279028
                                                                        00280028
SockReceiveId: Procedure expose Socket. Src.                            00281028
   Parse Value SockReceive(),                                           00282028
          With API_RC,                                                  00283028
               API_Data                                                 00284028
   If API_RC > 0 Then Do                                                00284134
      E = "++" Src.Exec ":"                                             00284334
      Say E "SockReceiveId:"                                            00284434
      Say E "Socket(Recv) failed at" stck()","                          00284534
      Say E "   Error Number" API_RC                                    00284634
      Say E "   Error Text  " API_Data                                  00284734
      End                                                               00284934
   Return API_RC                                                        00285028
                                                                        00286028
                                                                        00287028
SockSendData: Procedure expose Socket. Src.                             00288028
                                                                        00289028
   Parse Arg Buffer                                                     00290028
                                                                        00291028
   Parse Value Socket('Send',,                                          00292028
                       Socket.SocketId,,                                00293028
                       Buffer),                                         00294028
          With API_RC,                                                  00295028
               API_Data                                                 00296028
                                                                        00297028
   If API_RC > 0 Then Do                                                00298028
      Parse Value API_Data,                                             00299028
             With Error.Name,                                           00300028
                  Error.Socket,                                         00301028
                  Error.Description                                     00302028
      E = "++" Src.Exec ":"                                             00303028
      Say E "SockSendData:"                                             00303134
      Say E "Socket(Send) failed at" stck()","                          00304033
      Say E "   Error Number" API_RC                                    00305028
      Say E "   Message Name" Error.Name                                00306028
      Say E "   Socket Type " Error.Socket                              00307028
      Say E "   Description " Error.Description                         00308028
      Exit API_RC                                                       00309028
      End                                                               00310028
   Return API_RC                                                        00311028
                                                                        00312028
                                                                        00313028
SockReceiveData: Procedure expose Socket. Src.                          00314028
                                                                        00315028
   Packet = ''                                                          00316028
   lSend = 0                                                            00317028
   Do While length(Packet) < lSend + 20                                 00318031
      Parse Value Socket('Recv',,                                       00319028
                          Socket.SocketId),                             00320028
             With API_RC,                                               00321028
                  API_Data                                              00322028
                                                                        00323028
      If API_RC = 0 Then Do                                             00324028
         Parse Var API_Data lData Data                                  00325028
         If Packet = '' Then Do                                         00326028
            Parse Var Data 1 LinkId 9 dType 17 lReply 19 lSend 21 .     00327030
            lSend = c2d(lSend)                                          00328028
            Packet = Data                                               00329028
            End                                                         00330028
         Else Packet = Packet !! Data                                   00331028
         End                                                            00332028
      Else Do                                                           00333028
         E = "++" Src.Exec ":"                                          00334028
         Say E "SockReceiveData:"                                       00334134
         Say E "Socket(Recv) failed at" stck()","                       00335033
         Say E "   Error Number" API_RC                                 00336028
         Say E "   Error Text  " API_Data                               00337028
         Leave                                                          00338028
         End                                                            00339028
      End                                                               00340028
                                                                        00341028
   Return API_RC Packet                                                 00342028
                                                                        00343028
                                                                        00344028
SockSendRequest: Procedure expose Socket. Src.                          00345028
                                                                        00346028
   Parse Arg Request                                                    00347028
                                                                        00348028
   dType = "EXEC"                                                       00349028
   lReply = 32767                                                       00350028
   Data = Request                                                       00351028
   lSend = length(Data)                                                 00352028
                                                                        00353028
   Buffer = ''                                                          00354028
   Buffer = overlay(Socket.LinkId, Buffer, 1, 8)                        00355028
   Buffer = overlay(dType,         Buffer, 9, 8)                        00356028
   Buffer = overlay(d2c(lReply,2), Buffer, 17, 2)                       00357030
   Buffer = overlay(d2c(lSend,2),  Buffer, 19, 2)                       00358030
   Buffer = overlay(Data,          Buffer, 21)                          00359030
                                                                        00360028
   RC = SockSendData(Buffer)                                            00361028
   Return RC                                                            00362028
                                                                        00363028
                                                                        00364028
SockDisconnect: Procedure expose Socket. Src.                           00365028
                                                                        00366028
   Parse Value Socket('Close',,                                         00367028
                       Socket.SocketId),                                00368028
          With API_RC,                                                  00369028
               API_Data                                                 00370028
   If API_RC = 0 Then Socket.SocketId = ''                              00371028
   Else Do                                                              00372028
      Parse Value API_Data,                                             00373028
             With Error.Name,                                           00374028
                  Error.Socket,                                         00375028
                  Error.Description                                     00376028
      E = "++" Src.Exec ":"                                             00377028
      Say E "SockDisconnect:"                                           00378034
      Say E "Socket(Close) failed at" stck()","                         00378134
      Say E "   Error Number" API_RC                                    00379028
      Say E "   Message Name" Error.Name                                00380028
      Say E "   Socket Type " Error.Socket                              00381028
      Say E "   Description " Error.Description                         00382028
      End                                                               00383028
                                                                        00384028
   Return API_RC                                                        00385028
                                                                        00386028
                                                                        00387028
SockTerminate: Procedure expose Socket. Src.                            00388028
                                                                        00389028
                                                                        00390028
   Parse Value Socket('Terminate',,                                     00391028
                       Socket.SubTaskId),                               00392028
          With API_RC,                                                  00393028
               API_Data                                                 00394028
   If API_RC = 0 Then Socket.SubTaskId = ''                             00395028
   Else Do                                                              00396028
      Parse Value API_Data,                                             00397028
             With Error.Name,                                           00398028
                  Error.Socket,                                         00399028
                  Error.Description                                     00400028
      E = "++" Src.Exec ":"                                             00401028
      Say E "SockTerminate:"                                            00402034
      Say E "Socket(Terminate) failed at" stck()","                     00402134
      Say E "   Error Number" API_RC                                    00403028
      Say E "   Message Name" Error.Name                                00404028
      Say E "   Socket Type " Error.Socket                              00405028
      Say E "   Description " Error.Description                         00406028
      Exit API_RC                                                       00407028
      End                                                               00408028
                                                                        00409028
   Return API_RC                                                        00410028
                                                                        00411028
                                                                        00412028
a2e: Procedure                                                          00413028
                                                                        00414028
   RC = SHARVGET("SYSTEM", "AOASCII")                                   00415032
   RC = SHARVGET("SYSTEM", "AOEBCDIC")                                  00416032
   Return translate(arg(1), AOEBCDIC, AOASCII)                          00560029
                                                                        00570028
                                                                        00580028
e2a: Procedure                                                          00590028
                                                                        00600028
   RC = SHARVGET("SYSTEM", "AOASCII")                                   00610032
   RC = SHARVGET("SYSTEM", "AOEBCDIC")                                  00620032
   Return translate(arg(1), AOASCII, AOEBCDIC)                          00800029
                                                                        00810028
                                                                        00811033
stck: Procedure                                                         00820033
                                                                        00821033
  Return translate('1234.56.78',date('S'),'12345678')"  "time('L')      00830033
