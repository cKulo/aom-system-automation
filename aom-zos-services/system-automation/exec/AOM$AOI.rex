/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.11  2005.02.16   15:29:29.482897 */             00030111
/*                                                                      00031000
<help>                                                                  00032000
                                                                        00032100
    Automated Operation Interactive                                     00032200
    AOI is a ISPF/PDF Interface to AF/Operator.                         00032300
    Enables and processes requests from AOI.                            00032400
                                                                        00032500
    Available activities                                                00032600
       START                                                            00032700
       ENABLE                                                           00032800
       DISABLE                                                          00032900
       MANAGE CONNECTION                                                00033008
       STOP                                                             00033100
                                                                        00033200
</help>                                                                 00034000
*/                                                                      00034100
                                                                        00034200
/*%INCLUDE AO$EXC */                                                    00034300
/*%INCLUDE AO$TRACE */                                                  00034400
/*%INCLUDE AO$ARG */                                                    00034500
                                                                        00034600
Call SYSVGET 'AOSYSID', 'AOTASK', 'AOSUBSYS'                            00034700
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOCONNM'                             00034800
                                                                        00034900
If AOTTYPE = 'WTO' Then Do                                              00035000
   Return                                                               00035100
   End                                                                  00035200
                                                                        00035300
If AOTTYPE = 'CMD' ! AOTTYPE = 'TOD' Then Do                            00035400
   Parse Upper Var Arg arg1 arg2 arg3 .                                 00035502
                                                                        00035600
   If arg2 = '.' Then arg2 = ''                                         00035700
   activity = space(arg1 arg2)                                          00035800
                                                                        00035900
   Select                                                               00036000
      /*%INCLUDE AO$HELP */                                             00036100
                                                                        00037000
      When activity = 'START' Then Do                                   00038000
         "TRAP DEL("Src.TrapId"*)"                                      00039000
         "COMM START TYPE(TCPIP)",                                      00039100
                    "PORTNUMBER(2088)",                                 00039209
                    "AFPACKET(OFF)",                                    00039300
                    "CONNECT_EXEC("Src.Exec")"                          00039400
         End                                                            00040000
                                                                        00050000
      When activity = 'ENABLE' Then Do                                  00060000
         "TRAP CHANGE("Src.TrapId"*) ENABLE"                            00070002
         End                                                            00080000
                                                                        00090000
      When activity = 'DISABLE' Then Do                                 00091000
         "TRAP CHANGE("Src.TrapId"*) DISABLE"                           00092002
         End                                                            00093000
                                                                        00094000
      When activity = 'MANAGE CONNECTION' Then Do                       00094102
         rc = COMADMIN('TAKE', arg3)                                    00094204
         say "COMADMIN TAKE RC =" RC                                    00094304
                                                                        00094404
         If RC = 0 Then Do                                              00094504
            Call ConnectionManager arg3                                 00094604
            If RESULT > 0 Then Do                                       00094704
               Data = 'Disconnected ...'                                00094804
               Out.LinkId = ""                                          00094904
               Out.dType = "DATARERR"                                   00095004
               Out.lReply = 0                                           00095104
               Out.lData = length(Data)                                 00095204
               Buffer = BuildBuffer(Data)                               00095411
                                                                        00096204
               RC = COMSDRCV(arg3, Buffer, 'SEND')                      00096304
               End                                                      00096404
            End                                                         00096504
         End                                                            00096604
                                                                        00096704
      When activity = 'STOP' Then Do                                    00096804
         "TRAP DEL("Src.TrapId"*)"                                      00096904
         End                                                            00097000
                                                                        00098000
      Otherwise                                                         00099000
      Queue "Exec" Src.Exec "does not support activity" activity        00100000
      End                                                               00110000
   End                                                                  00120000
                                                                        00130000
If AOTTYPE = 'COM' Then Do                                              00140000
                                                                        00150000
   Call GLBVGET 'AOCLNTID', 'AOMATNUM'                                  00160000
                                                                        00170400
   AOCLNTID = AOCLNTID                                                  00170500
   AOMATNUM = AOMATNUM                                                  00170800
                                                                        00170900
   RC = COMSDRCV(,, 'RECEIVE',4096)                                     00171002
                                                                        00172002
   AOCLNTID = AOCLNTID                                                  00173002
   AOMATNUM = AOMATNUM                                                  00174002
                                                                        00175002
   Packet = COMDATA.1                                                   00176002
   Data = ParseBuffer(Packet)                                           00176111
                                                                        00176211
   If In.dType = 'ID' Then Do                                           00260202
      Parse Var Data . 'NAME=' Conn.Name ';' .                          00260302
      Parse Var Data . 'VERSION=' Conn.Version ';' .                    00260402
      Parse Var Data . 'MAINTENANCE=' Conn.Maint ';' .                  00260502
      Parse Var Data . 'DATA=' Conn.DType ';' .                         00260602
      Parse Var Data . 'CLIENTID=' Conn.ConnId ';' .                    00260702
      Parse Var Data . 'REPLY=' Conn.Reply ';' .                        00260802
                                                                        00261002
      Data = "NAME="Src.Exec";",                                        00261103
             "VERSION=1;",                                              00261202
             "MAINTENANCE=INITIAL," !! ,                                00261402
                      " (c) Copyright Christian Kulovits 2003;" !! ,    00261502
             "DATA=EBCDIC",                                             00261602
             "REPLY=NO"                                                 00261702
                                                                        00261802
      Out.LinkId = In.LinkId                                            00261902
      Out.dType = "ID"                                                  00262002
      Out.lReply = 0                                                    00262102
      Out.lData = length(Data)                                          00262203
      Buffer = BuildBuffer(Data)                                        00262311
                                                                        00262402
      RC = COMSDRCV(, Buffer, 'SEND')                                   00263402
      say "COMSDRCV SEND, RC =" RC                                      00263502
                                                                        00263602
      Do 10                                                             00263707
         RC = COMADMIN('ASSIGN', Conn.ConnId)                           00263807
         say "COMADMIN ASSIGN RC =" RC                                  00264307
         If RC = 0 Then Leave                                           00264407
         "WAIT SECONDS(1)"                                              00264506
         End                                                            00264606
                                                                        00264702
     "TRAP ADD("Src.TrapId"CONN"AOMATNUM")",                            00264802
          "TOD(*)",                                                     00264902
          "ENABLE LOG",                                                 00265002
          "ACTION('EX "Src.Exec" ''MANAGE CONNECTION ",                 00265102
                                   Conn.ConnId"''')"                    00265202
                                                                        00265302
      rc = COMADMIN('GIVE', Conn.ConnId, 30)                            00265403
      say "COMADMIN GIVE RC =" RC                                       00265503
                                                                        00265603
      End                                                               00266002
   End                                                                  00266502
                                                                        00266602
                                                                        00266702
/*%INCLUDE AO$INFO */                                                   00266810
Return                                                                  00267002
                                                                        00267102
                                                                        00267202
                                                                        00267302
ConnectionManager:                                                      00267402
                                                                        00267502
   Parse Arg ConnId                                                     00267602
                                                                        00267702
   Do Forever                                                           00269704
                                                                        00269802
      Packet = ''                                                       00270105
      In.lSend = 0                                                      00270205
      Do While length(Packet) < In.lSend + 20                           00270311
         RC = COMSDRCV(ConnId,, 'RECEIVE',4096)                         00270405
         If RC = 0 Then Do                                              00271005
            Data = COMDATA.1                                            00271105
            If Packet = '' Then Do                                      00271305
               void = ParseBuffer(Data)                                 00271411
               Packet = Data                                            00272405
               End                                                      00272505
            Else Packet = Packet !! Data                                00272605
            End                                                         00272705
         Else Do                                                        00272805
            Say "++ COMSDRCV RECEIVE failed, RC="RC                     00272905
            Return 16                                                   00273205
            End                                                         00273305
         End                                                            00273405
                                                                        00273505
/*%INCLUDE AO$TRACE */                                                  00273704
                                                                        00273802
      Data = ParseBuffer(Packet)                                        00273911
                                                                        00274702
      Parse Var Data arg1 arg2 .                                        00274802
                                                                        00274902
      If arg2 = '.' Then arg2 = ''                                      00275002
      activity = space(arg1 arg2)                                       00275102
                                                                        00275202
      Select                                                            00275302
                                                                        00275402
         When activity = 'SHARVLST' Then Do                             00275507
            l = 0                                                       00275602
            Parse Var Data "RSVS" "("Mask")" Data                       00275702
            Parse Var Data d1 "POOL" "("Pool")" d2                      00275802
            Data = d1 !! d2                                             00275902
            Parse Var Data d1 "NODATA" d2                               00276002
            Data = d1 !! d2                                             00276102
                                                                        00276202
            showcmd = "SHOW RSVS("Mask")",                              00276302
                      "POOL("Pool") "Data" NODATA"                      00276402
            Say "AFSHOW("showcmd")"                                     00276502
            RC = afshow(showcmd)                                        00276602
            Say "AFSHOW.0="afshow.0                                     00276702
            If RC = 0 Then Do                                           00276802
               VarName = ''                                             00276902
               Do i = 1 To AFSHOW.0                                     00277002
                  Parse Var AFSHOW.i msgid msg                          00277102
                  If msgid = 'šAOP0767' Then Do                         00277202
                     If substr(msg,1,6) = 'NAME =' Then Do              00277302
                        If VarName >< '' Then Do                        00277405
                           l = l + 1                                    00277505
                           Line.l = VarName GetVarValue(Pool, VarName)  00277605
                           End                                          00277705
                        Varname = strip(substr(msg,7))                  00277802
                        End                                             00277902
                     Else Do                                            00278002
                        VarName = VarName !! strip(msg)                 00278102
                        End                                             00278202
                     End                                                00278302
                  End                                                   00278402
               If VarName >< '' Then Do                                 00278505
                  l = l + 1                                             00278605
                  Line.l = VarName GetVarValue(Pool, VarName)           00278705
                  End                                                   00278805
               End                                                      00278904
            Line.0 = l                                                  00279004
            End                                                         00279104
                                                                        00279204
         When activity = 'SHARVPUT' Then Do                             00279307
            Parse Var Data . . Data                                     00279605
            Pool = ParseVarParms(Data)                                  00279805
            VarName = ParseVarParms(Data)                               00279905
            VarValue = ParseVarParms(Data)                              00280107
            RC = value(VarName, VarValue)                               00280207
            RC = SHARVPUT(Pool, VarName)                                00282007
            Line.0 = 2                                                  00283007
            If RC = 0 Then Line.1 = 'Variable added'                    00283107
                      Else Line.1 = 'Variable not added'                00283207
            Line.2 = 'SHARVPUT Completed, RC='RC                        00283307
            End                                                         00283405
                                                                        00283505
         When activity = 'SHARVUPD' Then Do                             00283607
            Parse Var Data . . Data                                     00283707
            Pool = ParseVarParms(Data)                                  00283807
            VarName = ParseVarParms(Data)                               00283907
            OldValue = ParseVarParms(Data)                              00284007
            NewValue = ParseVarParms(Data)                              00284107
            RC = value(VarName, NewValue)                               00284207
            RC = SHARVUPD(Pool, VarName, OldValue)                      00284307
            Line.0 = 2                                                  00284607
            If RC = 0 Then Line.1 = 'Variable changed'                  00284707
                      Else Line.1 = 'Variable not changed'              00284807
            Line.2 = 'SHARVUPD Completed, RC='RC                        00284907
            End                                                         00285007
                                                                        00285107
         When activity = 'SHARVDEL' Then Do                             00285207
            Parse Var Data . . Data                                     00285307
            Pool = ParseVarParms(Data)                                  00285407
            VarName = ParseVarParms(Data)                               00285507
            RC = SHARVDEL(Pool, VarName)                                00285607
            Line.0 = 2                                                  00285707
            If RC = 0 Then Line.1 = 'Variable deleted'                  00285807
                      Else Line.1 = 'Deleted failed'                    00285907
            Line.2 = 'SHARVDEL Completed, RC='RC                        00286007
            End                                                         00286107
                                                                        00286207
         When activity = 'DISCONNECT' Then Do                           00286307
            Say 'Disconnect Request received ...'                       00286407
            Leave                                                       00286507
            End                                                         00286607
                                                                        00286707
         Otherwise                                                      00286807
         Line.0 = 1                                                     00286907
         Line.1 = "Exec" Src.Exec "does not support activity" activity  00287007
         End                                                            00287107
                                                                        00287207
      dlm = '00'x                                                       00287307
      COMReply = dlm !! line.0 !! dlm                                   00287407
      Do l = 1 To Line.0                                                00287507
         COMReply = COMReply !! length(line.l) !! dlm !! line.l !! dlm  00287607
         End                                                            00287707
                                                                        00287807
      Out.LinkId = In.LinkId                                            00287907
      Out.dType = "DATARESP"                                            00288007
      Out.lReply = 0                                                    00288107
      Out.lData = length(COMReply)                                      00288207
      Buffer = BuildBuffer(COMReply)                                    00288411
                                                                        00289107
      Do While length(Buffer) > In.lReply                               00289207
         RC = COMSDRCV(ConnId, left(Buffer,In.lReply), 'SEND')          00289307
         Buffer = substr(Buffer,In.lReply+1)                            00289407
         say "COMSDRCV SEND, RC =" RC                                   00289507
         If RC > 0 Then Return 16                                       00289607
         End                                                            00289707
      RC = COMSDRCV(ConnId, Buffer, 'SEND')                             00289807
      say "COMSDRCV SEND, RC =" RC                                      00289907
      If RC > 0 Then Return 16                                          00290007
      End                                                               00290107
                                                                        00290207
   Return 0                                                             00290307
                                                                        00290411
                                                                        00290511
BuildBuffer:                                                            00290611
                                                                        00290711
   $Buffer = ''                                                         00290811
   $Buffer = overlay(Out.LinkId,        $Buffer, 1, 8)                  00290911
   $Buffer = overlay(Out.dType,         $Buffer, 9, 8)                  00291011
   $Buffer = overlay(d2c(Out.lReply,2), $Buffer, 17, 2)                 00291111
   $Buffer = overlay(d2c(Out.lData,2),  $Buffer, 19, 2)                 00291211
   If arg(1, 'Exists') Then Do                                          00291311
      $Buffer = overlay(arg(1), $Buffer, 21)                            00291411
      End                                                               00291511
   Return $Buffer                                                       00291611
                                                                        00291707
                                                                        00291807
ParseBuffer:                                                            00291911
                                                                        00292011
   Parse arg $Packet                                                    00292111
   Parse Var $Packet 1 In.LinkId,                                       00292211
                     9 In.dType,                                        00292311
                    17 In.lReply,                                       00292411
                    19 In.lSend,                                        00292511
                    21 $Data                                            00292611
   In.lReply = c2d(In.lReply)                                           00292711
   In.lSend  = c2d(In.lSend)                                            00292811
   Return $Data                                                         00292911
                                                                        00293011
                                                                        00293111
GetVarValue: Procedure                                                  00293211
                                                                        00293311
   Parse Arg Pool, VarName                                              00293411
                                                                        00293511
   RC = SHARVGET(Pool, VarName)                                         00293611
   If RC = 0 Then VarValue = value(VarName)                             00293711
             Else VarValue = '++ SHARVGET RC='RC                        00293811
                                                                        00293911
   Return VarValue                                                      00294011
                                                                        00294111
                                                                        00294211
ParseVarParms:                                                          00294311
                                                                        00294411
   lValue = c2d(left(Data,2))                                           00294511
   Data = substr(Data,3)                                                00294611
   cValue = left(Data,lValue)                                           00294711
   Data = substr(Data,lValue+1)                                         00294811
   Return cValue                                                        00294911
                                                                        00295011
                                                                        00295111
/*%INCLUDE AO$ERROR */                                                  00296011
                                                                        00300007
