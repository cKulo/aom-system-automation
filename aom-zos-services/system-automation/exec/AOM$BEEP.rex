/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00010100
/*%Copyright All Rights Reserved.  */                                   00010200
/*%Copyright Version 01.21  2004.12.14   18:41:23.128752 */             00010321
/*                                                                      00010401
   Uses AF/Remote Beeper Service to issue A1SMS, CallMe, ...            00010520
   messages.                                                            00010601
                                                                        00010701
   Arg1:   Requested User or Group                                      00011315
                                                                        00011414
   Arg2:   Requested Service                                            00011515
                                                                        00011614
   Arg3:   Message                                                      00011715
                                                                        00011814
                                                                        00011914
   Usage:    Call aom$beep 'KUL' 'A1SMS' msg                            00012019
             RC = aom$beep('KUL' 'CallMe' msg)                          00012114
                                                                        00012214
   Returns: "Y" If beeper Call is sucessful or "N" If not.              00012314
                                                                        00012414
*/                                                                      00012514
                                                                        00012614
/*%INCLUDE AO$EXC */                                                    00012714
/*%INCLUDE AO$TRACE */                                                  00012814
/*%INCLUDE AO$ARG */                                                    00012914
                                                                        00013014
Parse Var Arg ReqName ReqService ReqMsg                                 00013115
                                                                        00013214
RC = SHARVGET("SYSTEM","AOM.PhoneBook.PoolName")                        00013316
PoolName = AOM.PhoneBook.PoolName                                       00013416
                                                                        00013516
RC = SHARVGET(PoolName,"AOM.Beep.")                                     00013616
RC = SHARVGET(PoolName,"AOM.User.")                                     00013716
RC = SHARVGET(PoolName,"AOM.Group.")                                    00013816
                                                                        00013914
If ReqService = '.' Then iSrv = 0                                       00014014
Else Do                                                                 00014114
   iSrv = SearchList("AOM.Beep.Service.", "Name", ReqService)           00014214
   If iSrv = 0 Then Do                                                  00014314
      Queue "Beep: Requested Service" ReqService "not available"        00014415
      If Src.Mode = "COMMAND" Then Return                               00014514
                              Else Return "N"                           00014614
      End                                                               00014714
   End                                                                  00014814
                                                                        00014914
iGrp = SearchList("AOM.Group.", "Name", ReqName)                        00015014
If iGrp > 0 Then Do                                                     00015114
   BeepStatus = ""                                                      00015214
   Do iGrpUsr = 1 to AOM.Group.iGrp.User.0                              00015314
      Call BeepUser iGrpUsr, iSrv, ReqMsg                               00015414
      Queue "Beep: Page for group" AOM.Group.iGrp.Name,                 00015515
            "user" AOM.User.iGrpUsr.Name,                               00015615
            "has status" RESULT                                         00015715
      BeepStatus = BeepStatus !! RESULT                                 00015814
      End                                                               00015914
   End                                                                  00016014
Else Do                                                                 00016114
   iUsr = SearchList("AOM.User.", "NickName", ReqName)                  00016214
   If iUsr > 0 Then Do                                                  00016314
      Call BeepUser iUsr, iSrv, ReqMsg                                  00016414
      Queue "Beep: Page for" ,                                          00016515
            "user" AOM.User.iUsr.Name,                                  00016615
            "has status" RESULT                                         00016715
      BeepStatus = RESULT                                               00016814
      End                                                               00016914
   Else Do                                                              00017014
      Queue "Beep: Page failed,",                                       00017115
            ReqName "not found in List"                                 00017215
      End                                                               00017314
   End                                                                  00017414
                                                                        00017514
If Src.Mode = "COMMAND" Then Do                                         00017615
   /*%INCLUDE AO$INFO */                                                00017721
   Return                                                               00017915
   End                                                                  00018015
                                                                        00018114
If length(BeepStatus) > 1 Then Do                                       00018214
   If verify(BeepStatus,"Y","M") = 0 Then BeepStatus = "N"              00018314
                                     Else BeepStatus = "Y"              00018414
   End                                                                  00018514
                                                                        00018614
Return BeepStatus                                                       00018714
                                                                        00018814
                                                                        00018914
BeepUser: Procedure Expose AOM. PoolName                                00019017
                                                                        00019114
   Parse Arg iUsr, iReqSrv, ReqMsg                                      00019214
   Do iUsrSrv = 1 to AOM.User.iUsr.Service.0                            00019314
      If iReqSrv = 0 Then Do                                            00019414
         iSrv = SearchList("AOM.Beep.Service.",,                        00019514
                           "Name",,                                     00019614
                            AOM.User.iUsr.Service.iUsrSrv.Name)         00019714
         End                                                            00019814
      Else Do                                                           00019914
         iSrv = SearchList("AOM.User."iUsr".Service.",,                 00020014
                           "Name",,                                     00020114
                            AOM.Beep.Service.iReqSrv.Name)              00020214
         If iSrv = 0 Then Do                                            00020314
            Queue "Beep: Service" AOM.Beep.Service.iReqSrv.Name,        00020415
                  "is not available for user" AOM.User.iUsr.Name        00020515
            Return "N"                                                  00020614
            End                                                         00020714
         iUsrSrv = AOM.User.iUsr.Service.0                              00020814
         End                                                            00020914
      If iSrv > 0 Then Do                                               00021014
         RemoteExec = 'PAGEqPUT' AOM.Beep.Service.iSrv.Name             00021105
         ReqTimeOut = 60                                                00021208
         ReqNumber = AOM.User.iUsr.Service.iSrv.Number                  00021308
                                                                        00021408
         ReqMsg = left(ReqMsg,min(length(ReqMsg),,                      00021508
                       114-length(RemoteExec)-length(ReqNumber)))       00021608
                                                                        00021708
         Data = "REXX "RemoteExec ReqTimeOut ReqNumber ReqMsg           00021808
         RC = LNKCHECK('COM1')                                          00021910
         IF RC = -4 Then Do                                             00022010
            "LINK START LINKID('COM1')"                                 00022110
            RC = LNKCHECK('COM1')                                       00022210
            End                                                         00022310
         If RC = 0 Then Do                                              00022410
            RC = COMSDRCV('COM1', Data, 'EXEC',128)                     00022510
            If RC = 0 ! RC = 4 Then Do                                  00022613
               parse var COMDATA.1 RC Message                           00022712
               Queue "Beep: "ReqNumber ReqMsg                           00022815
               Queue "Beep: "Message" RC="RC                            00022915
               if RC = 0 then Return 'Y'                                00023012
                         else Return 'N'                                00023112
               End                                                      00023212
            Else Do                                                     00023312
               Queue 'Beep: No response received from remote EXEC'      00023415
               Return 'N'                                               00023512
               End                                                      00023612
            End                                                         00023712
         Else Do                                                        00023810
            Queue "Link COM1 is not active !"                           00023915
            Return "N"                                                  00024010
            End                                                         00024110
         End                                                            00024210
      Else Do                                                           00024310
         Queue "Beep: Service" AOM.User.iUsr.Service.1.Name,            00024415
               "not found in AOM.Beep.Service list"                     00024515
         Return "N"                                                     00024610
         End                                                            00024710
      End                                                               00024810
                                                                        00024910
   Return                                                               00025010
                                                                        00025110
                                                                        00025210
SearchList: Procedure expose PoolName                                   00025316
   Parse Arg List, Key, String                                          00025410
   RC = SHARVGET(PoolName,List)                                         00025516
   Do i = 1 to value(List"0")                                           00025610
      If value(List""i"."Key) = String Then Do                          00025710
         Return i                                                       00025810
         End                                                            00025910
      End                                                               00026010
   Return 0                                                             00026110
                                                                        00026210
/*%INCLUDE AO$ERROR */                                                  00026310
                                                                        00027010
