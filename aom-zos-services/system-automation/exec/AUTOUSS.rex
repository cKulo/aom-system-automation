/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
                                                                        00040000
/*%INCLUDE AO$EXC */                                                    00050000
/*%INCLUDE AO$TRACE */                                                  00060000
/*%INCLUDE AO$ARG */                                                    00070000
                                                                        00080000
Parse Upper Var Arg arg1 arg2 .                                         00090000
                                                                        00100000
If arg2 = '.' Then arg2 = ''                                            00110000
activity = space(arg1 arg2)                                             00120000
                                                                        00130000
Call SYSVGET 'AOSYSID'                                                  00140000
Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT'                               00150000
                                                                        00160000
If aottype = 'WTO' Then Do                                              00161000
                                                                        00162000
   /* Wait max 30 seconds for exclusive REXX Exec enqueue */            00163000
   enqrc = enqueue('AFOPER', Src.Exec, 'STEP', 'EXCL', 'WAIT', 30)      00164000
   if enqrc <> 0 then return                                            00165000
                                                                        00166000
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00167000
                         Else Parse Var AOTEXT msgid .                  00168000
   Select                                                               00169000
      When msgid = 'BPXI004I' Then Call OMVSInitComplete                00170000
      Otherwise                                                         00180000
      End                                                               00190000
   End                                                                  00200000
                                                                        00210000
If aottype = 'CMD',                                                     00220000
 ! aottype = 'TOD' Then Do                                              00230000
   Select                                                               00240000
                                                                        00250000
      When activity = 'START' Then Do                                   00260000
         "TRAP DEL("Src.TrapId"*)"                                      00270009
                                                                        00270107
/*       If active('OMVS.OMVS') Then Do                                 00271011
            Call SYSVGET 'AOVSN', 'AORLS'                               00271108
            Version = AOVSN !! AORLS                                    00271408
            If Version >= '0340' Then "AF DUB_AS_PROCESS"               00271508
            End*/                                                       00273011
/*                                                                      00280000
   BPXI004I OMVS INITIALIZATION COMPLETE                                00290000
*/                                                                      00300000
         "TRAP ADD("Src.TrapId"BPXI004I)",                              00310009
          "WTO('BPXI004I *')",                                          00320000
          "ACTION('EX "Src.Exec"')",                                    00330000
          "LOG",                                                        00340000
          "ENABLE"                                                      00350000
                                                                        00370000
/*                                                                      00371005
   BPXF024I (OMVSKERN) Feb 15 13:03:58 sysc FSUM1220 syslogd: *         00372005
*/                                                                      00373005
         "TRAP ADD("Src.TrapId"BPXF024I)",                              00374009
          "WTO('BPXF024I *') JOBNAME(BPXSYSLD)",                        00375005
          "NOLOG SUPPRESS NOHCOPY ENABLE"                               00377006
                                                                        00379105
/*                                                                      00379205
   BPXF024I * EZZ*                                                      00379305
*/                                                                      00379405
         "TRAP ADD("Src.TrapId"BPXF024IEZZ)",                           00379509
          "WTO('BPXF024I * EZZ*') JOBNAME(BPXSYSLD)",                   00379605
          "LOG SUPPRESS HCOPY ENABLE"                                   00379706
         End                                                            00379805
                                                                        00379905
      When activity = 'STOP' Then Do                                    00380000
         "TRAP DEL("Src.TrapId"*)"                                      00390009
         End                                                            00400000
                                                                        00400101
      When activity = 'SET' Then Do                                     00400202
         Call OMVSInitComplete                                          00400302
         End                                                            00400402
                                                                        00400502
      Otherwise                                                         00420000
/*%INCLUDE AO$EVENT */                                                  00430004
      End                                                               00440000
   End                                                                  00450000
Return                                                                  00460000
                                                                        00470000
                                                                        00480000
OMVSInitComplete: Procedure Expose AOTEXT AOSID AOM.                    00490001
                                                                        00500000
/*                                                                      00510000
   BPXI004I OMVS INITIALIZATION COMPLETE                                00520000
*/                                                                      00530000
   If active('OMVS.OMVS') Then Do                                       00530108
      Call SYSVGET 'AOVSN', 'AORLS'                                     00530208
      Version = AOVSN !! AORLS                                          00530308
/* Laut Candle Hr.Weickert wird dieser Parameter nicht ben”tigt !!      00530414
      If Version >= '0340' Then "AF DUB_AS_PROCESS" */                  00530514
      End                                                               00530608
                                                                        00530708
   Select                                                               00531008
      When AOSID = "SY1" Then Do                                        00532008
         End                                                            00533008
      When AOSID = "SY2" Then Do                                        00534008
         End                                                            00535008
      When AOSID = "SY3" Then Do                                        00536008
         End                                                            00537008
      When AOSID = "SY4" Then Do                                        00538008
         End                                                            00539008
      When AOSID = "SY5" Then Do                                        00539108
         call MoveHFStoSystem("OMVS.SAP.ROOT")                          00539308
         call MoveHFStoSystem("OMVS.SAP.INSTDIR")                       00539408
         call MoveHFStoSystem("OMVS.SAP.CD1")                           00539508
         call MoveHFStoSystem("OMVS.SAP.CD2")                           00539608
         call MoveHFStoSystem("OMVS.SAP.CD3")                           00539708
         call MoveHFStoSystem("OMVS.SAP.CD4")                           00539808
         call MoveHFStoSystem("OMVS.SAP.CD5")                           00539908
         call MoveHFStoSystem("OMVS.SAP.CD6")                           00540008
/*       call MoveHFStoSystem("OMVS.SAP.P01")*/                         00540112
         call MoveHFStoSystem("OMVS.SAP.TRANS")                         00540208
         call MoveHFStoSystem("OMVS.SAP.TRANSFER")                      00540313
         call MoveHFStoSystem("OMVS.SAP.T01")                           00540413
         call MoveHFStoSystem("OMVS.SAP.X01")                           00540513
         call MoveHFStoSystem("OMVS.SAP.Y01")                           00540613
         call MoveHFStoSystem("OMVS.SAPMNT.ROOT")                       00540713
         call MoveHFStoSystem("OMVS.SAPMNT.X01")                        00540813
         call MoveHFStoSystem("OMVS.SAPMNT.Y01")                        00540913
         call MoveHFStoSystem("OMVS.USR.SAP.EXPORT")                    00541013
         End                                                            00541113
      Otherwise                                                         00541213
      End                                                               00541313
   Return                                                               00542003
                                                                        00550000
MoveHFStoSystem:                                                        00551001
   parse arg HFS .                                                      00551101
   "OPER 'SETOMVS FILESYS,FILESYSTEM=''"HFS"'',SYSNAME="AOSID"'"        00552010
   Return                                                               00561401
                                                                        00561501
                                                                        00562001
/*%INCLUDE AO$ERROR */                                                  00570000
                                                                        00580000
