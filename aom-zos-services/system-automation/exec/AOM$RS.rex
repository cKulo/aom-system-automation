/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
/*%Copyright Version 01.41  2009.04.17   15:57:37.336865 */             00030140
/*                                                                      00031001
<help>                                                                  00032001
                                                                        00032101
    Enables and processes requests from AOM Remote Services             00032229
    stations.                                                           00032329
                                                                        00032429
    Available activities                                                00032529
       START                                                            00032629
       START   LINK                                                     00032729
       STOP    LINK                                                     00032829
       ENABLE                                                           00032929
       DISABLE                                                          00033029
      [EXEC    ON] linkid  execname                                     00033130
       STOP                                                             00033329
                                                                        00033429
    Available activities for AOTTYPE = 'COM'                            00033529
       HEARTBEAT                                                        00033629
       PING                                                             00033729
       START LINK                                                       00033829
       CMDRSP                                                           00033929
       WTOR                                                             00034129
                                                                        00034229
</help>                                                                 00034301
*/                                                                      00034401
                                                                        00034501
/*%INCLUDE AO$EXC */                                                    00034601
/*%INCLUDE AO$TRACE */                                                  00034701
/*%INCLUDE AO$ARG */                                                    00034801
                                                                        00034901
Call SYSVGET 'AOSYSID', 'AOTASK', 'AOSUBSYS'                            00035001
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOCONNM'                             00035101
                                                                        00035201
If AOTTYPE = 'WTO' Then Do                                              00035301
   Return                                                               00035401
   End                                                                  00035501
                                                                        00035601
If AOTTYPE = 'CMD' ! AOTTYPE = 'TOD' Then Do                            00035701
   Parse Upper Var Arg arg1 arg2 arg3 arg4                              00035818
                                                                        00035911
   If arg2 = '.' Then arg2 = ''                                         00036001
   activity = space(arg1 arg2)                                          00036101
                                                                        00036201
   Select                                                               00037001
      When arg3 = 'COM1' ! arg3 = '' Then Do                            00040311
         COM.Linkid    = 'COM1'                                         00040511
/*       COM.IPaddress = 'V0057226.vie.aua.com'*/                       00040621
/*       COM.IPaddress = 'V0065916.vie.aua.com'*/                       00040722
/*       COM.IPaddress = '10.8.255.250' */                              00040826
/*       COM.IPaddress = '10.1.194.20' */                               00040933
/*       COM.IPaddress = '10.1.193.10' */                               00041035
/*       COM.IPaddress = 'wvie057226.gate01.skylines.global' */         00041137
/*       COM.IPaddress = '10.8.255.197' */                              00041238
         COM.IPaddress = '10.207.46.233'                                00041338
         COM.IPport    = 1604                                           00041438
         arg3 = COM.LinkId                                              00041538
         End                                                            00041638
      Otherwise                                                         00041738
      arg3 = ''                                                         00041838
      COM.Linkid = ''                                                   00041938
      COM.IPaddress = ''                                                00042038
      COM.IPport = ''                                                   00042138
      End                                                               00042238
                                                                        00042338
   Select                                                               00042438
      /*%INCLUDE AO$HELP */                                             00042538
                                                                        00042638
      When activity = 'START' Then Do                                   00042738
         "TRAP DEL("Src.TrapId"*)"                                      00042838
         Signal Off Error                                               00042938
         "LINK STOP    LINKID("COM.LinkId")"                            00043038
         "LINK DELETE  LINKID("COM.LinkId")"                            00043138
/*%INCLUDE AO$EXCE */                                                   00043238
                                                                        00043338
/* šAOP3783 COM('EXEC AOM$RS ''HEARTBEAT''') */                         00043438
         "TRAP ADD("Src.Trapid"AOP3783)",                               00043538
          "WTO('šAOP3783 * AOM$RS *HEARTBEAT*')",                       00043638
          "AOTRAP SUPPRESS",                                            00043738
          "NOLOG",                                                      00043838
          "ENABLE"                                                      00043938
                                                                        00044038
         "TRAP ADD("Src.Trapid"CMD"COM.LinkId")",                       00044138
          "CMD('"AOSUBSYS COM.LinkId" *CMD')",                          00044238
          "ACTION('EX "Src.Exec" ''EXEC ON "COM.LinkId" &&CMD''')",     00044338
          "AOTRAP SUPPRESS",                                            00044438
          "LOG",                                                        00044538
          "ENABLE"                                                      00044638
                                                                        00044738
         Call DefineLinkAndStart COM.LinkId,,                           00044838
                                 COM.IPaddress,,                        00044938
                                 COM.IPport                             00045032
         End                                                            00095001
                                                                        00096001
      When activity = 'START LINK' Then Do                              00096101
         "LINK START   LINKID("COM.LinkId")"                            00096711
         "LINK DISPLAY LINKID("COM.LinkId")"                            00096811
         End                                                            00097001
                                                                        00097101
      When activity = 'STOP LINK' Then Do                               00097201
         "LINK STOP    LINKID("COM.LinkId")"                            00097311
         End                                                            00097501
                                                                        00097601
      When activity = 'ENABLE' Then Do                                  00097701
         "TRAP CHANGE("Src.Exec"*) ENABLE"                              00098001
         End                                                            00099001
                                                                        00100001
      When activity = 'DISABLE' Then Do                                 00110001
         "TRAP CHANGE("Src.Exec"*) DISABLE"                             00120001
         End                                                            00130001
                                                                        00140001
      When activity = 'EXEC ON' Then Do                                 00240618
         Data = "Call REXX "arg4                                        00241018
         RC = LNKCHECK(COM.Linkid)                                      00241118
         IF RC = -4 Then Do                                             00241218
            "LINK START LINKID("COM.Linkid")"                           00241318
            RC = LNKCHECK('COM1')                                       00241418
            End                                                         00241518
         If RC = 0 Then Do                                              00241618
            RC = COMSDRCV(COM.Linkid, Data, 'USRDATA',4096)             00241718
            If RC = 0 ! RC = 4 Then Do                                  00241825
               Parse Var COMDATA.1 dlm 2 lines.0 (dlm) lines            00241925
               Do lines.0                                               00242025
                  Parse Var lines line (dlm) lines                      00242125
                  Queue line                                            00242225
                  End                                                   00242325
               End                                                      00242425
            Else Do                                                     00242525
               Queue "++" Src.Exec "COMSDRCV RC="RC,                    00242739
                                   " LinkId("COM.Linkid") "             00242825
               End                                                      00242925
            End                                                         00243025
         Else Do                                                        00243125
            Queue "++" Src.Exec "LINK "COM.Linkid" is inactive !!!!!"   00243225
            Return 12                                                   00243325
            End                                                         00243425
         End                                                            00243525
                                                                        00243625
      When activity = 'STOP' Then Do                                    00243725
         "TRAP DEL("Src.TrapId"*)"                                      00243825
          "LINK STOP    LINKID("COM.LinkId")"                           00243925
          "LINK DELETE  LINKID("COM.LinkId")"                           00244025
         End                                                            00244125
                                                                        00244225
      Otherwise                                                         00244325
      Queue "Exec" Src.Exec "does not support activity" activity        00244425
      End                                                               00244525
   End                                                                  00244625
                                                                        00245001
If AOTTYPE = 'COM' Then Do                                              00245105
                                                                        00245205
   Call GLBVGET 'AOCLNTID', 'AOMATNUM'                                  00245505
   Parse Upper Var Arg arg1 arg2 Data                                   00245605
                                                                        00245705
   If arg2 = '.' Then arg2 = ''                                         00245805
   activity = space(arg1 arg2)                                          00245905
                                                                        00246005
   Select                                                               00246105
                                                                        00246205
      When activity = 'HEARTBEAT' Then Do                               00246315
         Line.0 = 1                                                     00246516
         Line.1 = 'BEAT'                                                00246616
         end                                                            00246715
                                                                        00246815
      When activity = 'PING' Then Do                                    00246905
                                                                        00247005
         parse value Socket('Initialize',,                              00247106
                            'AFRSEND'),                                 00247206
                with API_rc,                                            00247306
                     API_Data                                           00247406
                                                                        00247506
         if API_rc = 0 then do                                          00247606
            parse value API_Data,                                       00247706
                   with Socket.SubTaskId,                               00247806
                        Socket.MaxDesc,                                 00247906
                        Socket.Service                                  00248006
            end                                                         00248106
         else do                                                        00248206
            parse value API_Data,                                       00248306
                   with Error.Name,                                     00248406
                        Error.Socket,                                   00248506
                        Error.Description                               00248606
            queue Src.Exec ": Socket(Initialze) failed,"                00248731
            queue Src.Exec ":  Error Number" API_rc                     00248831
            queue Src.Exec ":  Message Name" Error.Name                 00248931
            queue Src.Exec ":  Socket Type " Error.Socket               00249031
            queue Src.Exec ":  Description " Error.Description          00249131
            return API_rc                                               00249206
            end                                                         00249306
                                                                        00249406
         parse value Socket('GetHostId'),                               00249505
                with API_rc,                                            00249605
                     Socket.Host                                        00249705
                                                                        00249805
         parse value Socket('GetHostName'),                             00249905
                with API_rc,                                            00250005
                     Socket.HostName                                    00250105
                                                                        00250205
         parse value Socket('GetDomainName'),                           00250305
                with API_rc,                                            00250405
                     Socket.DomainName                                  00250505
                                                                        00250605
         parse value Socket('Terminate',,                               00250706
                             Socket.SubTaskId),                         00250806
                with API_rc,                                            00250906
                     API_Data                                           00251006
                                                                        00251106
         Line.0 = 1                                                     00251216
         Line.1 = "Reply from" Socket.HostName"."Socket.DomainName,     00251416
                  "("Socket.Host"), Client:"AOCLNTID "Match:"AOMATNUM   00251516
         End                                                            00251806
                                                                        00251906
      When activity = 'START LINK' Then Do                              00252006
         Parse Var Data dlm 2 AOMRS.LinkId (dlm),                       00252111
                              AOMRS.ClientId (dlm),                     00252211
                              AOMRS.IPaddress (dlm),                    00252311
                              AOMRS.IPport (dlm)                        00252411
                                                                        00252511
         Call DefineLinkAndStart AOMRS.LinkId,,                         00252611
                                 AOMRS.IPaddress,,                      00252711
                                 AOMRS.IPport                           00252811
                                                                        00252911
         Line.0 = 1                                                     00253816
         Line.1 = "Link started, Client:"AOCLNTID "Match:"AOMATNUM      00253916
         End                                                            00254311
                                                                        00254411
      When activity = 'CMDRSP' Then Do                                  00254511
         RC = REDIRECT("Line.", "*")                                    00254616
         "OPER '"ZQUOTE(Data)"' RESP"                                   00254740
         Do l = 1 to Line.0                                             00254816
            Line.l = strip(Line.l,'T')                                  00254916
            End                                                         00255016
         End                                                            00256007
                                                                        00256107
      When activity = 'WTOR' Then Do                                    00256208
         Parse Var Data dlm 2 WTOR.Text (dlm),                          00256308
                              WTOR.Rout (dlm),                          00256408
                              WTOR.Desc (dlm),                          00256508
                              WTOR.Timeout (dlm),                       00256608
                              WTOR.DefaultReply (dlm),                  00256708
                              WTOR.ValidReplies (dlm)                   00256808
         WTOR.Text = ZQUOTE(WTOR.Text)                                  00257008
         if WTOR.Rout >< '' then                                        00257108
            WTOR.Rout = "ROUT("WTOR.Rout")"                             00257208
         if WTOR.Desc >< '' then                                        00257308
            WTOR.Desc = "DESC("WTOR.Desc")"                             00257408
         if WTOR.Timeout >< '' then do                                  00257508
            WTOR.Timeout = "TIMEOUT("WTOR.Timeout                       00257708
            if WTOR.DefaultReply >< '' then                             00257808
               WTOR.Timeout = WTOR.Timeout",'",                         00257908
                  ZQUOTE(WTOR.DefaultReply)"'"                          00258008
            WTOR.Timeout = WTOR.Timeout")"                              00258108
            End                                                         00258208
                                                                        00258308
         WTOR.Status = '?'                                              00258408
         Do Until WTOR.Status = 'ok'                                    00258608
            drop REPLY                                                  00258710
            "WTOR '"WTOR.Text"' REPLY(REPLY)",                          00258808
                WTOR.Rout,                                              00258908
                WTOR.Desc,                                              00259008
                WTOR.Timeout                                            00259108
            Call GLBVGET 'REPLY'                                        00259209
            Upper REPLY                                                 00259308
            if WTOR.Status = 'bad' then "DOM &WTONR"                    00259408
                                                                        00259508
            Select                                                      00259608
               When wordpos(REPLY, WTOR.ValidReplies) > 0 then          00259710
                  WTOR.Status = 'ok'                                    00259908
               When REPLY == WTOR.DefaultReply then                     00260008
                  WTOR.Status = 'ok'                                    00260108
               Otherwise                                                00260708
               WTOR.Status = 'bad'                                      00260808
               "WTO 'Invalid Reply, expected one of (" !! ,             00260908
                  WTOR.ValidReplies")'",                                00261008
                  "WTONO(WTONR)",                                       00261108
                  WTOR.Rout,                                            00261208
                  WTOR.DESC                                             00261308
               End                                                      00261408
            End                                                         00261508
                                                                        00261608
         Line.0 = 1                                                     00261716
         Line.1 = REPLY                                                 00261816
         End                                                            00262308
                                                                        00262408
      Otherwise                                                         00262508
      Line.0 = 1                                                        00262616
      Line.1 = "Exec" Src.Exec "does not support activity" activity     00262716
      End                                                               00263008
                                                                        00263116
   dlm = '00'x                                                          00263816
   COMReply = dlm !! line.0 !! dlm                                      00263916
   Do l = 1 To Line.0                                                   00264016
      COMReply = COMReply !! length(line.l) !! dlm !! line.l !! dlm     00264216
      End                                                               00264316
   RC = COMSDRCV(, COMReply, 'DATARPLY')                                00264516
   End                                                                  00264608
                                                                        00264708
/*%INCLUDE AO$INFO */                                                   00264834
Return                                                                  00265008
                                                                        00270001
                                                                        00271011
DefineLinkAndStart: procedure                                           00280011
                                                                        00290011
   Parse Arg LinkId, IPaddress, IPport                                  00291011
                                                                        00292011
   Signal off Error                                                     00292124
   "LINK DEFINE  LINKID("LinkId")",                                     00322011
                "HOSTNAME("IPaddress") PORT("IPport")",                 00323036
                "RECOVER"                                               00323124
   "LINK START   LINKID("LinkId")"                                      00324024
   "LINK DISPLAY LINKID("LinkId")"                                      00325011
   return 0                                                             00326011
                                                                        00327011
                                                                        00328001
/*%INCLUDE AO$ERROR */                                                  00329001
                                                                        00330001
