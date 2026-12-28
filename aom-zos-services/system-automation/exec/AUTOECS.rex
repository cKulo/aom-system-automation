/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 2003.  Christian Kulovits  */                00002001
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00004000
<help>                                                                  00004101
                                                                        00004201
   Manage ECS (Enhanced Catalog Sharing)                                00004301
                                                                        00004402
   To activate ECS, perform the following steps:                        00004502
                                                                        00004602
   1.  Define the ECS structure in the CFRM policy and activate the     00004702
       policy. This action should connect all ECS-eligible systems to th00004802
       e ECS structure.                                                 00004902
                                                                        00005102
   2.  Specify the ECSHARING attribute for the desired catalogs so that 00005202
       they are ECS-eligible.                                           00005302
                                                                        00005502
   3.  Issue the MODIFY CATALOG,ECSHR(AUTOADD) command on one system to 00005602
       enable AutoAdd throughout the sysplex. This will cause all       00005702
       catalogs that are eligible to be automatically activated on their00005802
       next reference.                                                  00005902
                                                                        00006102
   Restriction:  AutoAdd should never be enabled if all participating   00006202
           systems are not connected because once AutoAdd is enabled, it00006302
           will automatically add catalogs to the ECS structure on the  00006402
           next reference on each system. For example, if System A is   00006502
           connected and System B is not connected and AutoAdd is       00006602
           enabled, catalogs will automatically be added on System A but00006702
           not on System B.  Therefore, two systems would try to share  00006802
           the same catalog using different sharing protocols (System A 00006902
           uses ECS; System B uses VVDS sharing).  Because data         00007002
           integrity would be compromised in this situation, ECS detects00007102
           and prevents this situation by rejecting System B's catalog  00007202
           requests with RC228 RSN26. If this situation occurs, issue   00007302
           the MODIFY CATALOG, ECSHR(DISCONNECT) command on all         00007402
           connected systems.                                           00007502
                                                                        00007600
   4.  If a catalog is eligible (has the ECSHARING attribute) but still 00007702
       does not activate automatically and the                          00007802
          MODIFY CATALOG, ECSHR(STATUS)                                 00007902
       command shows a status of Inact(NonECSAcc), then use the         00008002
          MODIFY CATALOG,ECSHR(ENABLE,catname)                          00008202
       command to activate the catalog.                                 00008302
                                                                        00008500
</help>                                                                 00008601
*/                                                                      00008700
/*%INCLUDE AO$EXC */                                                    00008800
/*%INCLUDE AO$TRACE */                                                  00008900
/*%INCLUDE AO$ARG */                                                    00009000
                                                                        00009100
Parse Upper Var Arg arg1 arg2 .                                         00009201
                                                                        00009300
If arg2 = '.' Then arg2 = ''                                            00009401
activity = space(arg1 arg2)                                             00009501
                                                                        00009600
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOREPID', 'AOTRAP'                   00009701
                                                                        00009800
If AOTTYPE = 'WTO' Then Do                                              00009901
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00010001
                         Else Parse Var AOTEXT msgid .                  00010101
   Select                                                               00010301
      When msgid = 'IEC377I' Then Call IEC377I                          00010401
      Otherwise                                                         00020801
      End                                                               00020901
   End                                                                  00021001
                                                                        00026000
If AOTTYPE = 'CMD',                                                     00026101
 ! AOTTYPE = 'TOD' Then Do                                              00026201
   Select                                                               00026301
/*%INCLUDE AO$HELP */                                                   00026401
      When activity = 'START' Then Do                                   00026501
         "TRAP DEL("Src.TrapId"*)"                                      00026600
                                                                        00026700
/*                                                                      00031200
    IEC377I ENHANCED CATALOG SHARING:                                   00031401
            {CONNECT COMPLETE |                                         00031501
             DISCONNECT COMPLETE |                                      00031601
             NOT CONNECTED: rc-rsn( sfi),mm |                           00031701
             ERROR: rc-rsn( sfi),mm |                                   00031801
             ADDED catname |                                            00031901
             REMOVED catname |                                          00032001
             ERROR ADDING catname: rc-rsn( sfi), mm |                   00032101
             AUTOADD IS NOT CURRENTLY ENABLED |                         00032201
             AUTOADD ENABLED |                                          00032301
             ALL CATALOGS REMOVED |                                     00032401
             WAITING FOR IOSAS TO INITIALIZE}                           00032501
*/                                                                      00032700
/*                                                                      00032802
    Do not set this trap, because MSG is issed during IPL before        00032902
    any Automation STC is available                                     00033002
                                                                        00033102
         "TRAP ADD("Src.TrapId"IEC377IAUTOADD)",                        00033201
          "WTO('IEC377I * AUTOADD IS NOT CURRENTLY ENABLED')",          00033301
          "ACTION('EX "Src.Exec" ''START AUTOADD''')",                  00033402
          "LOG",                                                        00033500
          "ENABLE"                                                      00034000
*/                                                                      00034102
         Call StartAutoAdd                                              00034202
                                                                        00034500
         End                                                            00034901
                                                                        00035000
      When activity = 'START AUTOADD' Then Do                           00035102
         Call StartAutoAdd                                              00035302
         End                                                            00037402
                                                                        00037502
      When activity = 'STOP' Then Do                                    00037602
         "TRAP DEL("Src.TrapId"*)"                                      00037702
         End                                                            00037802
                                                                        00037902
      Otherwise                                                         00038002
      Queue "Exec" Src.Exec "does not support activity" activity        00038102
      End                                                               00038202
   End                                                                  00038302
                                                                        00038402
/*%INCLUDE AO$INFO */                                                   00038502
Return                                                                  00038602
                                                                        00038702
                                                                        00038802
                                                                        00039002
StartAutoAdd: Procedure                                                 00040802
                                                                        00040900
                                                                        00042401
   "WAIT WTO('IEC377I * AUTOADD ENABLED')",                             00043102
        "AFTER('OPER ''F CATALOG,ECSHR(AUTOADD)''')",                   00043202
        "SECONDS(60)"                                                   00043302
                                                                        00043701
   Return                                                               00043801
                                                                        00043901
                                                                        00044001
IEC377I: Procedure expose AOTEXT AOTRAP                                 00045002
                                                                        00046002
                                                                        00047002
   Select                                                               00048002
      When AOTRAP = Src.Exec'IEC377IAUTOADD' Then Do                    00049002
         "WAIT WTO('IEC377I * AUTOADD ENABLED')",                       00050002
              "AFTER('OPER ''F CATALOG,ECSHR(AUTOADD)''')",             00060002
              "SECONDS(60)"                                             00060102
         End                                                            00060202
      Otherwise                                                         00060302
      End                                                               00060402
                                                                        00060502
   Return                                                               00060602
                                                                        00060702
                                                                        00060802
                                                                        00060902
/*%INCLUDE AO$ERROR */                                                  00061000
                                                                        00070000
