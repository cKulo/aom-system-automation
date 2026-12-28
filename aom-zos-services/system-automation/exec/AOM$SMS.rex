/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
/*%Copyright Version 01.10  2005.09.30   10:38:40.788468 */             00031010
/*                                                                      00040001
   Uses AOM Remote Services to send SMS.                                00050001
                                                                        00060001
   Arg1:   Requested User or Group                                      00070001
                                                                        00080001
   Arg2:   Message                                                      00090001
                                                                        00100001
                                                                        00110001
   Usage:    Call aom$sms 'KUL' msg                                     00120001
             RC = aom$sms('KUL' msg)                                    00130001
                                                                        00140001
   Returns: "Y" If Call is sucessful or "N" If not.                     00150001
                                                                        00160001
*/                                                                      00170001
                                                                        00180001
/*%INCLUDE AO$EXC */                                                    00190001
/*%INCLUDE AO$TRACE */                                                  00200001
/*%INCLUDE AO$ARG */                                                    00210001
                                                                        00220001
Parse Var Arg ReqName ReqMsg                                            00230001
                                                                        00240001
RC = SHARVGET("SYSTEM","AOM.PhoneBook.PoolName")                        00240103
PoolName = AOM.PhoneBook.PoolName                                       00240203
                                                                        00240303
If verify(ReqName,'+0123456789') > 0 Then Do                            00241008
   RC = SHARVGET(PoolName,"AOM.User.")                                  00242003
   RC = SHARVGET(PoolName,"AOM.Group.")                                 00243003
   iGrp = SearchList("AOM.Group.", "Name", ReqName)                     00420003
   If iGrp > 0 Then Do                                                  00430003
      SMSStatus = ""                                                    00440003
      UserList = ExpandGroup(iGrp, '')                                  00441010
      Do i = 1 to words(UserList)                                       00450010
         u = word(Userlist,i)                                           00460010
         Call SMSUser u, ReqMsg                                         00461003
         Queue "SMS: Page for group" AOM.Group.iGrp.Name,               00470003
               "user" AOM.User.u.DisplayAs,                             00480010
               "has status" RESULT                                      00490003
         SMSStatus = SMSStatus !! RESULT                                00500003
         End                                                            00510003
      End                                                               00520003
   Else Do                                                              00530003
      iUsr = SearchList("AOM.User.", "NickName", ReqName)               00540003
      If iUsr > 0 Then Do                                               00550003
         Call SMSUser iUsr, ReqMsg                                      00560003
         Queue "SMS: Page for" ,                                        00570003
               "user" AOM.User.iUsr.Name,                               00580003
               "has status" RESULT                                      00590003
         SMSStatus = RESULT                                             00600003
         End                                                            00610003
      Else Do                                                           00620003
         Queue "SMS: Page failed,",                                     00630003
               ReqName "not found in List"                              00640003
         SMSStatus = "N"                                                00641005
         End                                                            00650003
      End                                                               00660003
   End                                                                  00661003
Else Do                                                                 00662003
   Call RPC ReqName, ReqMsg                                             00662309
   SMSStatus = Result                                                   00662609
   End                                                                  00664003
                                                                        00670001
If Src.Mode = "COMMAND" Then Do                                         00680001
   /*%INCLUDE AO$INFO */                                                00681006
   Return                                                               00700001
   End                                                                  00710001
                                                                        00720001
SMSStatus = left(strip(SMSStatus),1)                                    00730001
                                                                        00770001
Return SMSStatus                                                        00780001
                                                                        00790001
                                                                        00800001
SMSUser: Procedure Expose AOM. PoolName                                 00810001
                                                                        00820001
   Parse Arg u, ReqMsg                                                  00830001
   If AOM.User.u.Office.Mobile = "" Then Do                             00840009
      Queue "SMS: SMS Service is unavailable for user",                 00850001
             AOM.User.u.Name", no mobile phone defined"                 00860001
      Return "N"                                                        00870001
      End                                                               00880001
                                                                        00890001
   Call RPC space(AOM.User.u.Office.Mobile,0), ReqMsg                   01040109
   Return Result                                                        01040409
                                                                        01240001
                                                                        01250001
ExpandGroup: Procedure Expose AOM.                                      01260010
                                                                        01260110
   Parse Arg g UserList                                                 01260210
                                                                        01260310
   Do m = 1 To AOM.Group.g.Member.0                                     01260610
      mToken = AOM.Group.g.Member.m.Token                               01260710
      Type = left(mToken,1)                                             01260810
      Select                                                            01260910
         When Type = 'U' Then Do                                        01261010
            If AOM.Group.g.CheckOnDuty = '1' Then Do                    01261110
               If AOM.Group.g.Member.m.Status = 'OnDuty' Then           01261210
               UserList = space(Userlist AOM.User.mToken)               01261310
               End                                                      01261410
            Else UserList = space(Userlist AOM.User.mToken)             01261510
            End                                                         01261610
         When Type = 'G' Then Do                                        01261710
            UserList = space(Userlist ExpandGroup(AOM.Group.mToken,,    01261810
                                                  Userlist))            01261910
            End                                                         01262010
         Otherwise                                                      01262110
         End                                                            01262210
      End                                                               01262310
                                                                        01262410
   Return UserList                                                      01262510
                                                                        01262610
                                                                        01263010
RPC: Procedure Expose AOM. PoolName                                     01264010
                                                                        01270001
   Parse Arg ReqNumber, ReqMsg                                          01280009
                                                                        01290001
   RemoteExec = 'CCqPUT SMS'      /* used with ControlCenter */         01301007
   ReqTimeOut = 60                                                      01310001
   ReqMsg = left(ReqMsg,min(length(ReqMsg),,                            01340001
                 114-length(RemoteExec)-length(ReqNumber)))             01350001
                                                                        01360001
   Data = "REXX "RemoteExec ReqTimeOut ReqNumber ReqMsg                 01370001
   RC = LNKCHECK('COM1')                                                01380001
   IF RC = -4 Then Do                                                   01390001
      "LINK START LINKID('COM1')"                                       01400001
      RC = LNKCHECK('COM1')                                             01410001
      End                                                               01420001
   If RC = 0 Then Do                                                    01430001
      RC = COMSDRCV('COM1', Data, 'EXEC',128)                           01440001
      If RC = 0 ! RC = 4 Then Do                                        01450001
         parse var COMDATA.1 RC Message                                 01460001
         Queue "SMS: "ReqNumber ReqMsg                                  01470001
         Queue "SMS: "Message" RC="RC                                   01480001
         if RC = 0 then Return 'Y'                                      01490001
         End                                                            01510001
      Else Queue 'SMS: No response received from remote EXEC'           01520001
      End                                                               01560001
   Else Queue "Link COM1 is not active !"                               01570001
   Return "N"                                                           01610001
                                                                        01620001
SearchList: Procedure expose PoolName                                   01760001
   Parse Arg List, Key, String                                          01770001
   RC = SHARVGET(PoolName,List)                                         01780001
   Do i = 1 to value(List"0")                                           01790001
      If value(List""i"."Key) = String Then Do                          01800001
         Return i                                                       01810001
         End                                                            01820001
      End                                                               01830001
   Return 0                                                             01840001
                                                                        01850001
/*%INCLUDE AO$ERROR */                                                  01860001
                                                                        01870001
