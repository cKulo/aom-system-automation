/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 2000.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00040000
                                                                        00390000
*/                                                                      00400000
/*%INCLUDE AO$EXC */                                                    00410000
/*%INCLUDE AO$TRACE */                                                  00420000
/*%INCLUDE AO$ARG */                                                    00430000
                                                                        00440000
parse upper var arg arg1 arg2 arg3                                      00450000
                                                                        00460000
if arg2 = '.' then arg2 = ''                                            00470000
activity = space(arg1 arg2)                                             00480000
                                                                        00490000
call SYSVGET 'AOSYSID'                                                  00500001
call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00510003
                                                                        00520000
AOM.IPServer.Socket.Port = 6060                                         00530000
AOM.IPServer.Socket.Timeout = 60                                        00540000
                                                                        00550000
rc = SHARVGET("SYSTEM","AOM.IPServer.")                                 00560004
                                                                        00570000
if arg3 <> '' then AOM.IPServer.Socket.Port = arg3                      00580000
                                                                        00840000
If aottype = 'WTO' then do                                              00850001
   End                                                                  00860001
                                                                        00870001
if aottype = 'CMD',                                                     00871005
 ! aottype = 'TOD' then do                                              00872005
   Select                                                               00890001
      When activity = 'START' then do                                   00900001
         "TRAP ADD("Src.Exec"STARTSERVER) TOD(*) ENA ",                 00910001
               "ACT('EX "Src.Exec" ''",                                 00920001
               "START .",                                               00930001
               AOM.IPServer.Socket.Port,                                00940001
               "'' ')"                                                  00950001
         End                                                            00960001
/*    When activity = 'STOP' then do                                    00970002
         Call StopServerProgram AOM.IPServer.Socket.Port                00980001
         End*/                                                          00990002
      Otherwise                                                         01000001
         Call INFO "Exec" Src.Exec "does not support activity" activity 01010001
      End                                                               01020001
   End                                                                  01030001
                                                                        01040000
If aottype = 'TOD' then do                                              01050001
   Select                                                               01060001
      When activity = 'START' then do                                   01070001
         Call StartServerProgram AOM.IPServer.Socket.Port               01080001
         End                                                            01090001
/*    When activity = 'STOP' then do                                    01100002
         Call StopServerProgram AOM.IPServer.Socket.Port                01110001
         End*/                                                          01120002
      Otherwise                                                         01130001
         Call INFO "Exec" Src.Exec "does not support activity" activity 01140001
      End                                                               01150001
   End                                                                  01160001
                                                                        01170001
Return                                                                  01180000
                                                                        01190000
                                                                        01200000
StartServerProgram: Procedure expose AOM. Src.                          01210000
                                                                        01220000
   Parse arg AOM.IPServer.Socket.Port                                   01230000
                                                                        01240000
   parse value Socket('Initialize',,                                    01250000
                      'RSSERVER'),                                      01260000
          with API_rc,                                                  01270000
               API_Data                                                 01280000
                                                                        01290000
   if API_rc = 0 then do                                                01300000
      parse value API_Data,                                             01310000
             with AOM.IPServer.Socket.SubTaskId,                        01320000
                  AOM.IPServer.Socket.MaxDesc,                          01330000
                  AOM.IPServer.Socket.Service                           01340000
      end                                                               01350000
   else do                                                              01360000
      call API_Error 'Initialize'                                       01370000
      exit API_rc                                                       01380000
      end                                                               01390000
                                                                        01400000
                                                                        01410000
   Parse value Socket('GetHostId'),                                     01420000
          with API_rc,                                                  01430000
               API_Data                                                 01440000
                                                                        01450000
   If API_rc = 0 then do                                                01460000
      parse value API_Data,                                             01470000
             with AOM.IPServer.Socket.HostId                            01480000
      End                                                               01490000
   Else do                                                              01500000
      call API_Error 'GetHostId'                                        01510000
      exit API_rc                                                       01520000
      End                                                               01530000
                                                                        01540000
                                                                        01550000
   Parse value Socket('Socket'),                                        01560000
          with API_rc,                                                  01570000
               API_Data                                                 01580000
                                                                        01590000
   If API_rc = 0 then do                                                01600000
      parse value API_Data,                                             01610000
             with AOM.IPServer.Socket.SocketId                          01620000
      End                                                               01630000
   Else do                                                              01640000
      call API_Error 'Socket'                                           01650000
      exit API_rc                                                       01660000
      End                                                               01670000
                                                                        01680000
                                                                        01690000
   Parse value Socket('SetSockOpt',,                                    01700000
                       AOM.IPServer.Socket.SocketId,,                   01710000
                      'SOL_SOCKET',,                                    01720000
                      'SO_REUSEADDR',,                                  01730000
                      'ON'),                                            01740000
          with API_rc,                                                  01750000
               API_Data                                                 01760000
                                                                        01770000
   If API_rc > 0 then do                                                01780000
      call API_Error 'SetSockOpt'                                       01790000
      exit API_rc                                                       01800000
      End                                                               01810000
                                                                        01820000
                                                                        01830000
   Parse value Socket('Bind',,                                          01840000
                       AOM.IPServer.Socket.SocketId,,                   01850000
                      'AF_INET',                                        01860000
                       AOM.IPServer.Socket.Port,                        01870000
                       AOM.IPServer.Socket.HostId),                     01880000
          with API_rc,                                                  01890000
               API_Data                                                 01900000
                                                                        01910000
   If API_rc = 0 then do                                                01920000
      Say "RSSERVER: initialized, Host =" AOM.IPServer.Socket.HostId,   01930000
                               ", Port =" AOM.IPServer.Socket.Port      01940000
      End                                                               01950000
   Else do                                                              01960000
      call API_Error 'Bind'                                             01970000
      exit API_rc                                                       01980000
      End                                                               01990000
                                                                        02000000
                                                                        02010000
   Parse value Socket('Listen',,                                        02020000
                       AOM.IPServer.Socket.SocketId),                   02030000
          with API_rc,                                                  02040000
               API_Data                                                 02050000
                                                                        02060000
   If API_rc > 0 then do                                                02070000
      call API_Error 'Listen'                                           02080000
      exit API_rc                                                       02090000
      End                                                               02100000
                                                                        02110000
                                                                        02120000
   Parse value Socket('Ioctl',,                                         02130000
                       AOM.IPServer.Socket.SocketId,,                   02140000
                      'FIONBIO',,                                       02150000
                      'ON'),                                            02160000
          with API_rc,                                                  02170000
               API_Data                                                 02180000
   If API_rc > 0 then do                                                02190000
      call API_Error 'Ioctl'                                            02200000
      exit API_rc                                                       02210000
      End                                                               02220000
                                                                        02230000
   rc = SHARVPUT("SYSTEM","AOM.IPServer.")                              02240004
                                                                        02250000
   linecount. = 0                                                       02260000
   wl = ''                                                              02270000
                                                                        02280000
   Do forever                                                           02290000
                                                                        02300000
      If wl <> '' then Eventlist = 'Read * Write' wl 'Exception'        02310000
                  Else Eventlist = 'Read * Write Exception'             02320000
                                                                        02330000
      Parse value Socket('Select',,                                     02340000
                          Eventlist,,                                   02350000
                          AOM.IPServer.Socket.Timeout),                 02360000
             with API_rc,                                               02370000
                  API_Data                                              02380000
                                                                        02390000
      If API_rc = 0 then do                                             02400000
         parse upper value API_Data,                                    02410000
                      with ReadySockets,                                02420000
                           'READ' orlist,                               02430000
                           'WRITE' owlist,                              02440000
                           'EXCEPTION' .                                02450000
                                                                        02460000
         If ReadySockets = 0 then do                                    02470000
            Event = 'TIMEOUT'                                           02480000
            End                                                         02490000
         Else do                                                        02500000
            Event = 'SOCKET'                                            02510000
            Do i = 1 to words(orlist)                                   02520000
               Call Read word(orlist,i)                                 02530000
               End                                                      02540000
   /*       If orlist <> '' then do                                     02550000
               Parse var orlist orsocket .                              02560000
               Call Read orsocket                                       02570000
               End */                                                   02580000
                                                                        02590000
            Do i = 1 to words(owlist)                                   02600000
               Call Write word(owlist,i)                                02610000
               End                                                      02620000
   /*       If owlist <> '' then do                                     02630000
               Parse var owlist owsocket .                              02640000
               Call Write owsocket                                      02650000
               End */                                                   02660000
            End                                                         02670000
                                                                        02680000
         End                                                            02690000
      Else do                                                           02700000
         Call API_Error 'Select'                                        02710000
         Exit API_rc                                                    02720000
         End                                                            02730000
      End                                                               02740000
                                                                        02750000
                                                                        02760000
   Terminate:                                                           02770000
                                                                        02780000
   Parse value Socket('Terminate',,                                     02790000
                       AOM.IPServer.Socket.SubTaskId),                  02800000
          with API_rc,                                                  02810000
               API_Data                                                 02820000
                                                                        02830000
   If API_rc > 0 then do                                                02840000
      Call API_Error 'Terminate'                                        02850000
      End                                                               02860000
                                                                        02870000
   Say 'RSSERVER: Terminated'                                           02880000
   Exit 0                                                               02890000
                                                                        02900000
                                                                        02910000
   Read:                                                                02920000
                                                                        02930000
      parse arg tSocketId .                                             02940000
                                                                        02950000
      If tSocketId = AOM.IPServer.Socket.SocketId then do               02960000
         /* Accept new connection */                                    02970000
         Parse value Socket('Accept',,                                  02980000
                             AOM.IPServer.Socket.SocketId),             02990000
                with API_rc,                                            03000000
                     API_Data                                           03010000
                                                                        03020000
         If API_rc = 0 then do                                          03030000
            parse value API_Data,                                       03040000
                   with Client.SocketId,                                03050000
                        Client.Domain,                                  03060000
                        Client.Port,                                    03070000
                        Client.HostAddress .                            03080000
            Say 'RSSERVER: Connected by' Client.HostAddress,            03090000
                               'on port' Client.Port,                   03100000
                            'and socket' Client.SocketId                03110000
            End                                                         03120000
         End                                                            03130000
      Else do                                                           03140000
         Parse value Socket('Recv',,                                    03150000
                             tSocketId),                                03160000
                with API_rc,                                            03170000
                     API_Data                                           03180000
                                                                        03190000
         If API_rc = 0 then do                                          03200000
            Parse value API_Data,                                       03210000
                   with len,                                            03220000
                        nid,                                            03230000
                        uid,                                            03240000
                        count .                                         03250000
            If len > 0 & datatype(count, 'W') then do                   03260000
               If count = -1 then call Terminate                        03270000
               count = min(max(count,'0'),'5000')                       03280000
               Say 'RSSERVER: Request for ' count,                      03290000
                          'lines on socket' tSocketId,                  03300000
                                       'by' uid,                        03310000
                                       'at' nid                         03320000
               linecount.tSocketId = linecount.tSocketId + count        03330000
               wl = addsock(wl, tSocketId)                              03340000
         /*    Call Write tSocketId */                                  03350000
               End                                                      03360000
            Else do                                                     03370000
               Parse value Socket('Close',,                             03380000
                                   tSocketId),                          03390000
                      with API_rc,                                      03400000
                           API_Data                                     03410000
               If API_rc > 0 then do                                    03420000
                  call API_Error 'Close'                                03430000
                  End                                                   03440000
               linecount.tSocketId = 0                                  03450000
               wl = delsock(wl, tSocketId)                              03460000
               Say 'RSSERVER: Disconnected socket' tSocketId            03470000
               End                                                      03480000
            End                                                         03490000
         End                                                            03500000
                                                                        03510000
      Return                                                            03520000
                                                                        03530000
                                                                        03540000
   Write:                                                               03550000
                                                                        03560000
      parse arg tSocketId .                                             03570000
                                                                        03580000
      If linecount.tSocketId > 0 then do                                03590000
         num = random(1, sourceline())                                  03600000
         msg = sourceline(num) !! '15'x                                 03610000
         Parse value Socket('Send',,                                    03620000
                             tSocketId,,                                03630000
                             msg),                                      03640000
                with API_rc,                                            03650000
                     API_Data                                           03660000
         If API_rc = 0 then do                                          03670000
            Say 'RSSERVER: Sent Line' linecount.tSocketId,              03680000
                                ' to' tSocketId                         03690000
            linecount.tSocketId = linecount.tSocketId - 1               03700000
            End                                                         03710000
         Else do                                                        03720000
            linecount.tSocketId = 0                                     03730000
            call API_Error 'Send'                                       03740000
            End                                                         03750000
         End                                                            03760000
      Else do                                                           03770000
         Parse value Socket('Close',,                                   03780000
                             tSocketId),                                03790000
                with API_rc,                                            03800000
                     API_Data                                           03810000
         If API_rc > 0 then do                                          03820000
            call API_Error 'Close'                                      03830000
            End                                                         03840000
         linecount.tSocketId = 0                                        03850000
         wl = delsock(wl, tSocketId)                                    03860000
         Say 'RSSERVER: Disconnected socket' tSocketId                  03870000
         End                                                            03880000
                                                                        03890000
      Return                                                            03900000
                                                                        03910000
                                                                        03920000
AddSock: Procedure                                                      03930000
                                                                        03940000
   parse arg SocketList, Socket                                         03950000
                                                                        03960000
   p = wordpos(Socket, SocketList)                                      03970000
   If p = 0 then SocketList = space(SocketList Socket)                  03980000
                                                                        03990000
   Return SocketList                                                    04000000
                                                                        04010000
                                                                        04020000
DelSock: Procedure                                                      04030000
                                                                        04040000
   parse arg SocketList, Socket                                         04050000
                                                                        04060000
   p = wordpos(Socket, SocketList)                                      04070000
   If p > 0 then SocketList = space(delword(SocketList, p, 1))          04080000
                                                                        04090000
   Return SocketList                                                    04100000
                                                                        04110000
                                                                        04120000
API_Error:                                                              04130000
                                                                        04140000
   Parse arg function                                                   04150000
                                                                        04160000
   Say "++" Src.Exec "Socket("function") failed,"                       04170000
   Say "++" Src.Exec "   Error Code" API_rc                             04180000
   Say "++" Src.Exec "   Error Text" API_Data                           04190000
   Return                                                               04200000
                                                                        04210000
                                                                        04220000
/*%INCLUDE AO$ERROR */                                                  04230000
                                                                        04240000
