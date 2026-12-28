/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.16  2008.05.28   20:33:59.273434 */             00030115
/*                                                                      00031012
<help>                                                                  00032012
                                                                        00033012
   AOM EXEC AOM$SD 'CPC(cpc [,cpc])                                     00033112
                    LPAR(lpar [,lpar])                                  00033212
                    SYSTEM(system [, system])'                          00033312
                                                                        00033412
   Shutdown a system using System Automation                            00033514
</help>                                                                 00034012
*/                                                                      00035012
                                                                        00040000
/*%INCLUDE AO$EXC */                                                    00050000
/*%INCLUDE AO$TRACE */                                                  00060000
/*%INCLUDE AO$ARG */                                                    00070000
                                                                        00080000
Call SYSVGET 'AOSMFID'                                                  00080111
                                                                        00080211
Parse Upper Var Arg arg1 arg2 .                                         00080301
                                                                        00080400
Parse Upper Var Arg "CPC(" CPC ")"                                      00080501
Parse Upper Var Arg "LPAR(" LPAR ")"                                    00080601
Parse Upper Var Arg "SYSTEM(" SYS ")"                                   00080701
/*Parse Upper Var Arg "RESET(" ResetMode ")"*/                          00080812
                                                                        00080900
CpcName = mvsvar('SYMDEF','CPCNAME')                                    00081001
LparName = mvsvar('SYMDEF','LPARNAME')                                  00081106
If LparName = '' Then LparName = mvsvar('SYMDEF','LPARNAM')             00081201
If LparName = '' Then LparName = mvsvar('SYMDEF','LPAR')                00081306
SysName = mvsvar('SYMDEF','SYSNAME')                                    00081406
                                                                        00081506
If CPC = '*' Then CPC = CpcName                                         00081606
If LPAR = '*' Then LPAR = LparName                                      00081706
If SYS = '*' Then SYS = SysName                                         00081806
                                                                        00081906
If pos(CPC, CpcName) > 0 ! CPC = '*' Then Do                            00082006
   If pos(LPAR, LparName) > 0 ! LPAR = '*' Then Do                      00082106
      If pos(SYS, SysName) > 0 ,                                        00082206
      Then Do                                                           00082306
         Echo = 'CPC('Cpcname') LPAR('LparName') SYSTEM('SysName')'     00082406
         Reply = '?'                                                    00082506
         Do Until Reply = 'OK'                                          00082606
            "WTOR 'Reenter Shutdown Option ''"Echo"'' or ''CANCEL'''",  00082706
                 "REPLY(Reply)",                                        00082806
                 "TIMEOUT(120,'CANCEL')"                                00082906
            Call GLBVGET('REPLY')                                       00083006
            Upper Reply                                                 00083106
            Select                                                      00083206
               When Reply = 'CANCEL' Then Do                            00083306
                  Call Info '++' Src.Exec 'Shutdown canceled'           00083406
                  Reply = 'OK'                                          00083506
                  End                                                   00083606
               When Reply = Echo ,                                      00083709
                  ! Reply = "'"Echo"'" ,                                00083809
               Then Do                                                  00083909
                  Call Info '++' Src.Exec 'Prepare for Shutdown'        00084006
                  Call Shutdown                                         00084106
                  Reply = 'OK'                                          00084206
                  End                                                   00084306
               Otherwise                                                00084406
                  "WTO 'Invalid Reply: "Reply"'",                       00084506
                       "MSGID(!AOM000I)",                               00084606
                       "ROUT(1)"                                        00084706
                  Reply = 'BAD'                                         00084806
               End                                                      00084906
            End                                                         00085006
         End                                                            00085106
      End                                                               00085206
   End                                                                  00085306
                                                                        00085406
Return                                                                  00085506
                                                                        00085606
ShutDown: Procedure expose AOSMFID Src.                                 00087215
                                                                        00087301
/*                                                                      00087403
RCF STOP * PURGE                                                        00087503
 KAO09000 Verify STOP action to ALL resources. (KAORRCFF)               00087603
*27 KAO09001 Reply Y to continue or N to abort. The default is Y.       00087703
    (KAORRCFF)                                                          00087807
*/                                                                      00088303
   Do Retry = 1 To 2                                                    00088401
      "WAIT WTO('##REPID KAO09001 *')",                                 00089010
           "AFTER('OPER ''RCF STOP * PURGE SMFID="AOSMFID"''')",        00089111
           "SECONDS(60)"                                                00089210
                                                                        00089310
      RC = GLBVGET('AOCASE')                                            00089410
                                                                        00089510
      Select                                                            00089610
         When AOCASE = 1 Then Do                                        00089710
            RC = GLBVGET('REPID')                                       00089810
            Call ZREPLY REPID, 'Y', 30                                  00089910
            End                                                         00090001
         When AOCASE = 11 Then Do   /* time out */                      00092803
            Call INFO '++' Src.Exec "No WTOR after 'RCF STOP *' command"00092903
            Return 8                                                    00093002
            End                                                         00093201
         Otherwise                                                      00093301
         End                                                            00093501
                                                                        00093602
      Leave                                                             00093701
      End                                                               00093801
                                                                        00093902
                                                                        00094003
/*                                                                      00094103
RCF SHOW * WAIT                                                         00094203
KAO09800 13.45.54 AF/OPERATOR 275                                       00094303
Profile:OSPLEX     WAIT QUEUE STATUS         SYSTEM                     00094403
Smfid Resource     Activity    Waiting on Resources                     00094503
----- ------------ --------    --------------------                     00094603
IPO3  NFS          STOP        NFSLOCKD™IPO3                            00094703
                               NFSSTATD™IPO3                            00094803
IPO3  NFSSTATD     STOP        NFSLOCKD™IPO3                            00094903
                                                                        00095003
*** End of List ***                                                     00095103
*/                                                                      00095803
   RC = REDIRECT("Line.", "*")                                          00095903
                                                                        00096003
                                                                        00096704
   JES3wasActive = 0                                                    00096808
   Do Retry = 1 to 20                                                   00096904
      If active('JES3') Then Do                                         00097004
         "WAIT WTO('IEF404I JES3 - ENDED *') SECONDS(60)"               00097104
         JES3wasActive = 1                                              00097208
         End                                                            00097304
      Else Do                                                           00097404
         If JES3wasActive = 0 Then "WAIT SECONDS(60)"                   00097508
         End                                                            00097604
                                                                        00097704
      "OPER 'RCF SHOW * WAIT SMFID="AOSMFID"' RESP"                     00097811
                                                                        00097904
      RC = GLBVGET('AOCASE')                                            00098004
                                                                        00098104
      Select                                                            00098204
         When AOCASE = 0 Then Do                                        00098305
            If Line.0 = 6 Then Do                                       00098405
               If Line.6 = '*** End of List ***' Then Leave             00098505
               End                                                      00098605
            Do l = 1 To Line.0                                          00098705
               If space(Line.l) ^= '' Then Queue Line.l                 00098805
               End                                                      00098905
            Call ZINFO                                                  00099005
            End                                                         00099104
         Otherwise /* any kind of timeout has occured */                00099205
         End                                                            00099304
                                                                        00099405
      End /* Retry */                                                   00099505
                                                                        00099703
   RC = REDIRECT("OFF")                                                 00099803
                                                                        00099903
                                                                        00100003
/*                                                                      00100103
Z EOD                                                                   00100203
IEE334I HALT EOD SUCCESSFUL                                             00100303
IEE498I HALT    LOGREC   ERROR. RETURN CODE = 0016                      00100415
IEE497I HALT     COMPLETED WITH ERRORS.                                 00100515
*/                                                                      00100603
                                                                        00100703
   "WAIT WTO('IEE334I HALT EOD SUCCESSFUL*',",                          00100815
            "'IEE497I HALT COMPLETED WITH ERRORS*')",                   00100915
        "AFTER('OPER ''Z EOD''')",                                      00101015
        "SECONDS(60)"                                                   00101115
                                                                        00101215
   RC = GLBVGET('AOCASE')                                               00101315
                                                                        00101415
   Select                                                               00101515
      When AOCASE = 1 Then Nop                                          00101615
      When AOCASE = 2 Then Nop                                          00101715
      When AOCASE = 11 Then Do   /* time out */                         00101815
         Call INFO '++' Src.Exec "Z EOD timed out"                      00101915
         End                                                            00102015
      Otherwise                                                         00102115
      End                                                               00102215
                                                                        00102315
                                                                        00102415
/*                                                                      00102515
90 IXC371D CONFIRM REQUEST TO VARY SYSTEM SY3 OFFLINE. REPLY SYSNAME=SY300102615
TO REMOVE SY3 OR C TO CANCEL.                                           00102715
*/                                                                      00102815
   Call SYSVGET 'AOSYSID'                                               00102915
                                                                        00103015
   "WAIT WTO('##REPID IXC371D * SYSTEM "AOSYSID" OFFLINE. * ')",        00103115
        "AFTER('OPER ''V XCF,"AOSYSID",OFFLINE''')",                    00103215
        "SYSID('"AOSYSID"')",                                           00103315
        "SECONDS(20)"                                                   00103415
                                                                        00103515
   RC = GLBVGET('AOCASE')                                               00103615
                                                                        00103715
   Select                                                               00103815
      When AOCASE = 1 Then Do                                           00103915
         Call GLBVGET 'REPID'                                           00104015
         Call ZREPLY REPID, 'SYSNAME='AOSYSID, 30                       00104115
         End                                                            00104215
      When AOCASE = 11 Then Do   /* time out */                         00104315
         Call INFO "++" Src.Exec ": WAIT WTO has timed out"             00104415
         End                                                            00104515
      Otherwise                                                         00104615
      End                                                               00104715
                                                                        00104815
                                                                        00104915
   "AF FREE(RKOGLOGM)"                                                  00105015
   "AF STOP"                                                            00105115
                                                                        00105215
   Return 0                                                             00105315
                                                                        00105415
                                                                        00105515
                                                                        00105615
RouteCommand: Procedure                                                 00105715
                                                                        00105815
   Parse Arg LinkId CmdBuffer                                           00105915
                                                                        00106000
   RC = LNKCHECK(LinkId)                                                00110001
   If RC = 0 Then Do                                                    00120001
      RC = COMSDRCV(LinkId, CmdBuffer, 'EXEC')                          00130001
      End                                                               00140001
   Else Do                                                              00150001
      Say Src.Exec': Link' LinkId 'not Ready !!'                        00160001
      End                                                               00170001
   Return                                                               00180001
                                                                        00190000
/*%INCLUDE AO$ERROR */                                                  00200000
                                                                        00210000
