/* Rexx */                                                              00010002
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020002
/*%Copyright All Rights Reserved.  */                                   00030002
/*                                                                      00040010
   Uses TCP/IP REXX Socket API to send Messages to the Message          00041010
   Collector Session of the AF/Remote PC.                               00042010
                                                                        00043010
   Arg1:   Activity                                                     00043715
             START    Connect to Message Collector                      00043815
             SEND     Store Message in Queue and post Queue             00043915
             STOP     Disconnect from Message Collector                 00044015
             DOIT     includes START, SEND, STOP                        00044115
                                                                        00044215
   Arg2:   AF/Remote Name                                               00044315
             AFR1                                                       00044415
                                                                        00044515
   Arg3:   Message (if activity = SEND, DOIT)                           00044615
                                                                        00044715
                                                                        00044815
   Usage:    call aom$afr 'SEND' 'AFR1' msg                             00044915
             rc = aom$afr('SEND' 'AFR1' msg)                            00045015
                                                                        00045115
*/                                                                      00046010
/*%INCLUDE AO$EXC */                                                    00050002
/*%INCLUDE AO$TRACE */                                                  00060002
/*%INCLUDE AO$ARG */                                                    00070002
                                                                        00080002
parse upper var arg arg1 arg2 .                                         00090013
parse var arg . . arg3                                                  00091013
                                                                        00100002
activity = arg1                                                         00110002
afrpc = arg2                                                            00120002
                                                                        00130002
AOM.AFR.AFR1.IPAddress      = "10.1.193.10"                             00161005
AOM.AFR.AFR1.Port           = "1000"                                    00162005
AOM.AFR.AFR1.QUEUE.WaitTime = 1                                         00163005
                                                                        00164005
call SYSVGET 'AOSYSID'                                                  00165008
rc = SHARVGET("SYSTEM","AOM.AFR."afrpc".")                              00170005
                                                                        00180002
if symbol("AOM.AFR."afrpc".IPAddress") >< "VAR" then do                 00180106
   if Src.Mode = "COMMAND" then do                                      00180205
      say Src.Exec afrpc ": Unknown destination requested ..."          00180306
      return                                                            00180505
      end                                                               00180605
                                                                        00180705
   if Src.Mode = "FUNCTION" then do                                     00180805
      return 12                                                         00181005
      end                                                               00181105
                                                                        00181205
   if Src.Mode = "SUBROUTINE" then do                                   00181305
      return 12                                                         00181505
   end                                                                  00181605
                                                                        00181705
   end                                                                  00181805
                                                                        00181905
if symbol("AOM.AFR."afrpc".Queue.0") >< "VAR" then,                     00182006
           AOM.AFR.afrpc.Queue.0 = 0                                    00182105
if symbol("AOM.AFR."afrpc".WaitTime") >< "VAR" then,                    00183006
           AOM.AFR.afrpc.WaitTime = 1                                   00184005
if symbol("AOM.AFR."afrpc".Port") >< "VAR" then,                        00185006
           AOM.AFR.afrpc.Port = 1000                                    00186005
                                                                        00202002
Qname = 'AOM'                                                           00202405
Rname = 'AOM$AFR QUEUE:' left(afrpc, 8)                                 00202505
                                                                        00202605
select                                                                  00203002
   when activity = 'START' then do                                      00204002
      if StartConnection() = 0 then do                                  00204109
         call WaitQueue                                                 00204205
         rc = StopConnection()                                          00204405
         end                                                            00204505
      end                                                               00208002
   when activity = 'SEND' then do                                       00209002
      call PostQueue arg3                                               00210002
      end                                                               00220002
   when activity = 'STOP' then do                                       00230002
      call StopQueue                                                    00240002
      end                                                               00250002
   when activity = 'DOIT' then do                                       00260002
      if StartConnection() = 0 then do                                  00280005
         rc = SendMessage(arg3)                                         00280106
         rc = StopConnection()                                          00281005
         end                                                            00282005
      end                                                               00300002
   otherwise                                                            00310002
      call INFO "Exec" Src.Exec "does not support activity" activity    00320002
   end                                                                  00330002
                                                                        00340002
return                                                                  00350002
                                                                        00360002
                                                                        00370002
WaitQueue:                                                              00380002
                                                                        00390002
   say Src.Exec afrpc ": WaitQueue entered ..."                         00391006
   rc = SHARVGET("SYSTEM","AOM.AFR."afrpc".QUEUE.")                     00400002
   if symbol("AOM.AFR."afrpc".Queue.0") >< "VAR" then,                  00410006
      AOM.AFR.afrpc.Queue.0 = 0                                         00411003
   AOM.AFR.afrpc.QUEUE.Status = "ON"                                    00420002
   rc = SHARVPUT("SYSTEM","AOM.AFR."afrpc".QUEUE.","CKPT")              00430004
                                                                        00440002
   do until AOM.AFR.afrpc.QUEUE.Status = 'OFF'                          00450002
      rc = ENQUEUE(Qname, Rname, 'STEP', 'EXCL', 'WAIT')                00590002
      if rc = 0 then do                                                 00600002
         rc = SHARVGET("SYSTEM","AOM.AFR."afrpc".QUEUE.")               00610002
         do i = 1 to AOM.AFR.afrpc.QUEUE.0                              00620002
            rc = SendMessage(AOM.AFR.afrpc.QUEUE.i)                     00630005
            if rc > 0 then AOM.AFR.afrpc.QUEUE.Status = 'OFF'           00631005
            drop AOM.AFR.afrpc.QUEUE.i                                  00640002
            rc = SHARVDEL("SYSTEM","AOM.AFR."afrpc".QUEUE."i)           00650002
            end                                                         00660002
         AOM.AFR.afrpc.QUEUE.0 = 0                                      00670002
         rc = SHARVPUT("SYSTEM","AOM.AFR."afrpc".QUEUE.","CKPT")        00680004
         rc = DEQUEUE(Qname, Rname, 'STEP')                             00690002
         end                                                            00700002
      else do                                                           00710002
         say Src.Exec afrpc ": WaitQueue ENQUEUE failed"                00720006
         say Src.Exec afrpc ": rc = "rc                                 00730006
         say Src.Exec afrpc ": qname = "qname                           00740006
         say Src.Exec afrpc ": rname = "rname                           00750006
         leave                                                          00760002
         end                                                            00770002
      "WAIT SECONDS("AOM.AFR.afrpc.QUEUE.WaitTime")"                    00772016
      end                                                               00780002
   say Src.Exec afrpc ": WaitQueue done ..."                            00790006
   return                                                               00800002
                                                                        00810002
                                                                        00820002
PostQueue:                                                              00830002
                                                                        00840002
   parse arg Message                                                    00850002
                                                                        00860002
   rc = ENQUEUE(Qname, Rname, 'STEP', 'EXCL', 'WAIT')                   00870002
   if rc = 0 then do                                                    00880002
      rc = SHARVGET("SYSTEM","AOM.AFR."afrpc".QUEUE.")                  00890002
      if symbol("AOM.AFR."afrpc".Queue.0") >< "VAR" then,               00891006
         AOM.AFR.afrpc.Queue.0 = 0                                      00892003
      i = AOM.AFR.afrpc.QUEUE.0 + 1                                     00900002
      AOM.AFR.afrpc.QUEUE.0 = i                                         00910002
      Message = left(AOSYSID,4),                                        00911007
                time(),                                                 00912003
                Message,                                                00913003
                d2c(37)                                                 00914003
      AOM.AFR.afrpc.QUEUE.i = Message                                   00920002
      rc = SHARVPUT("SYSTEM","AOM.AFR."afrpc".QUEUE.","CKPT")           00930004
      rc = DEQUEUE(Qname, Rname, 'STEP')                                00940002
      end                                                               00950002
   else do                                                              00960002
      say Src.Exec afrpc ": PostQueue ENQUEUE failed"                   00970006
      say Src.Exec afrpc ": rc = "rc                                    00980006
      say Src.Exec afrpc ": qname = "qname                              00990006
      say Src.Exec afrpc ": rname = "rname                              01000006
      end                                                               01010002
   say Src.Exec afrpc ": PostQueue done ..."                            01020006
   return                                                               01030002
                                                                        01040002
                                                                        01050002
StopQueue:                                                              01060002
                                                                        01070002
   rc = ENQUEUE(Qname, Rname, 'STEP', 'EXCL', 'WAIT')                   01080002
   if rc = 0 then do                                                    01090002
      rc = SHARVGET("SYSTEM","AOM.AFR."afrpc".QUEUE.")                  01100002
      AOM.AFR.afrpc.QUEUE.Status = 'OFF'                                01110002
      rc = SHARVPUT("SYSTEM","AOM.AFR."afrpc".QUEUE.","CKPT")           01120004
      rc = DEQUEUE(Qname, Rname, 'STEP')                                01130002
      end                                                               01140002
   else do                                                              01150002
      say Src.Exec afrpc ": StopQueue ENQUEUE failed"                   01160006
      say Src.Exec afrpc ": rc = "rc                                    01170006
      say Src.Exec afrpc ": qname = "qname                              01180006
      say Src.Exec afrpc ": rname = "rname                              01190006
      end                                                               01200002
   rc = SHARVDEL("SYSTEM","AOM.AFR."afrpc".SOCKET.")                    01201006
   say Src.Exec afrpc ": StopQueue done ..."                            01210006
   return                                                               01220002
                                                                        01230002
                                                                        01240002
StartConnection:                                                        01250002
                                                                        01260002
   parse value Socket('Version'),                                       01270012
          with API_rc,                                                  01280002
               AOM.AFR.afrpc.Socket.Version                             01290002
                                                                        01300002
   parse value Socket('Initialize',,                                    01310012
                      'AFRSEND'),                                       01320009
          with API_rc,                                                  01330002
               API_Data                                                 01340005
                                                                        01361005
   if API_rc = 0 then do                                                01362005
      parse value API_Data,                                             01362105
             with AOM.AFR.afrpc.Socket.SubTaskId,                       01362405
                  AOM.AFR.afrpc.Socket.MaxDesc,                         01362505
                  AOM.AFR.afrpc.Socket.Service                          01362605
      end                                                               01362705
   else do                                                              01362805
      parse value API_Data,                                             01362905
             with Error.Name,                                           01363005
                  Error.Socket,                                         01363105
                  Error.Description                                     01363205
      say Src.Exec afrpc ": Socket(Initialze) failed,"                  01363306
      say Src.Exec afrpc ":    Error Number" API_rc                     01363506
      say Src.Exec afrpc ":    Message Name" Error.Name                 01363606
      say Src.Exec afrpc ":    Socket Type " Error.Socket               01363706
      say Src.Exec afrpc ":    Description " Error.Description          01363806
      return API_rc                                                     01363905
      end                                                               01364005
                                                                        01370002
   parse value Socket('GetHostId'),                                     01380012
          with API_rc,                                                  01390005
               AOM.AFR.afrpc.Socket.Host                                01400005
                                                                        01410005
   parse value Socket('GetHostName'),                                   01420012
          with API_rc,                                                  01430005
               AOM.AFR.afrpc.Socket.HostName                            01440005
                                                                        01450005
   parse value Socket('GetDomainName'),                                 01460012
          with API_rc,                                                  01470005
               AOM.AFR.afrpc.Socket.DomainName                          01480005
                                                                        01490005
   parse value Socket('Socket',,                                        01500012
                      'AF_INET',,                                       01510005
                      'SOCK_STREAM'),                                   01520005
          with API_rc,                                                  01530005
               API_Data                                                 01531005
   if API_rc = 0 then do                                                01551005
      parse value API_Data,                                             01552005
             with AOM.AFR.afrpc.Socket.Id                               01553106
      end                                                               01556005
   else do                                                              01557005
      parse value API_Data,                                             01558005
             with Error.Name,                                           01559005
                  Error.Socket,                                         01559105
                  Error.Description                                     01559205
      say Src.Exec afrpc ": Socket(Socket) failed,"                     01559306
      say Src.Exec afrpc ":    Error Number" API_rc                     01559406
      say Src.Exec afrpc ":    Message Name" Error.Name                 01559506
      say Src.Exec afrpc ":    Socket Type " Error.Socket               01559606
      say Src.Exec afrpc ":    Description " Error.Description          01559706
      return API_rc                                                     01559805
      end                                                               01559905
                                                                        01560005
   parse value Socket('SetSockOpt',,                                    01570012
                       AOM.AFR.afrpc.Socket.Id,,                        01580005
                      'SOL_SOCKET',,                                    01590005
                      'SO_ASCII',,                                      01600005
                      'On'),                                            01610005
          with API_rc,                                                  01620005
               API_Data                                                 01641005
   if API_rc > 0 then do                                                01642006
      parse value API_Data,                                             01647005
             with Error.Name,                                           01648005
                  Error.Socket,                                         01649005
                  Error.Description                                     01649105
      say Src.Exec afrpc ": Socket(SetSockOpt) failed,"                 01649206
      say Src.Exec afrpc ":    Error Number" API_rc                     01649306
      say Src.Exec afrpc ":    Message Name" Error.Name                 01649406
      say Src.Exec afrpc ":    Socket Type " Error.Socket               01649506
      say Src.Exec afrpc ":    Description " Error.Description          01649606
      return API_rc                                                     01649705
      end                                                               01649805
                                                                        01650005
   parse value Socket('Connect',,                                       01660012
                       AOM.AFR.afrpc.Socket.Id,,                        01670005
                      'AF_INET',                                        01680005
                       AOM.AFR.afrpc.Port,                              01690005
                       AOM.AFR.afrpc.IpAddress),                        01700005
          with API_rc,                                                  01710005
               API_Data                                                 01721105
   if API_rc > 0 then do                                                01721206
      parse value API_Data,                                             01721505
             with Error.Name,                                           01721605
                  Error.Socket,                                         01721705
                  Error.Description                                     01721805
      say Src.Exec afrpc ": Socket(Connect) failed,"                    01721906
      say Src.Exec afrpc ":    Error Number" API_rc                     01722006
      say Src.Exec afrpc ":    Message Name" Error.Name                 01722106
      say Src.Exec afrpc ":    Socket Type " Error.Socket               01722206
      say Src.Exec afrpc ":    Description " Error.Description          01722306
      return API_rc                                                     01722405
      end                                                               01722505
                                                                        01722605
   rc = SHARVPUT("SYSTEM","AOM.AFR."afrpc".SOCKET.","CKPT")             01723005
                                                                        01723202
   return 0                                                             01723305
                                                                        01723402
                                                                        01723502
SendMessage:                                                            01723602
                                                                        01723702
   parse arg Message                                                    01723802
                                                                        01723902
   parse value Socket('Send',,                                          01726012
                       AOM.AFR.afrpc.Socket.Id,,                        01727002
                       Message),                                        01728003
          with API_rc,                                                  01729005
               API_Data                                                 01729105
   if API_rc > 0 then do                                                01729206
      parse value API_Data,                                             01729505
             with Error.Name,                                           01729605
                  Error.Socket,                                         01729705
                  Error.Description                                     01729805
      say Src.Exec afrpc ": Socket(Send) failed,"                       01729906
      say Src.Exec afrpc ":    Error Number" API_rc                     01730006
      say Src.Exec afrpc ":    Message Name" Error.Name                 01730106
      say Src.Exec afrpc ":    Socket Type " Error.Socket               01730206
      say Src.Exec afrpc ":    Description " Error.Description          01730306
      return API_rc                                                     01730405
      end                                                               01730505
                                                                        01731002
   return 0                                                             01740005
                                                                        01750002
StopConnection:                                                         01760002
                                                                        01770002
   parse value Socket('Close',,                                         01801112
                       AOM.AFR.afrpc.Socket.Id),                        01801212
          with API_rc,                                                  01801312
               API_Data                                                 01801412
   if API_rc > 0 then do                                                01802005
      parse value API_Data,                                             01805005
             with Error.Name,                                           01806005
                  Error.Socket,                                         01807005
                  Error.Description                                     01808005
      say Src.Exec afrpc ": Socket(Close) failed,"                      01809006
      say Src.Exec afrpc ":    Error Number" API_rc                     01809106
      say Src.Exec afrpc ":    Message Name" Error.Name                 01809206
      say Src.Exec afrpc ":    Socket Type " Error.Socket               01809306
      say Src.Exec afrpc ":    Description " Error.Description          01809406
      end                                                               01809605
                                                                        01810002
   parse value Socket('Terminate',,                                     01820012
                       AOM.AFR.afrpc.Socket.SubTaskId),                 01830002
          with API_rc,                                                  01840002
               API_Data                                                 01851005
   if API_rc > 0 then do                                                01852005
      parse value API_Data,                                             01853005
             with Error.Name,                                           01854005
                  Error.Socket,                                         01855005
                  Error.Description                                     01856005
      say Src.Exec afrpc ": Socket(Close) failed,"                      01857006
      say Src.Exec afrpc ":    Error Number" API_rc                     01858006
      say Src.Exec afrpc ":    Message Name" Error.Name                 01859006
      say Src.Exec afrpc ":    Socket Type " Error.Socket               01859106
      say Src.Exec afrpc ":    Description " Error.Description          01859206
      end                                                               01859305
                                                                        01860002
   return 0                                                             01870005
                                                                        01880002
/*%INCLUDE AO$ERROR */                                                  01890002
                                                                        01900002
