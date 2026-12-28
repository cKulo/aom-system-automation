/* Rexx */                                                              00005101
/*%Copyright Copyright (c) 2000.  Christian Kulovits  */                00005201
/*%Copyright All Rights Reserved.  */                                   00005301
/*                                                                      00005401
                                                                        00005501
   ZREPLY:                                                              00005601
                                                                        00005701
   Issue a reply after a specified delay to an outstanding WTOR.        00005801
                                                                        00006001
   Input:                                                               00006101
     arg1      Reply Id,                                                00006201
     arg2      Reply text                                               00006301
     arg3      Delay                                                    00006401
                                                                        00006501
   Output:                                                              00006601
                                                                        00006801
*/                                                                      00006901
                                                                        00007001
/*%INCLUDE AO$TRACE */                                                  00007101
   Parse arg Repid, Reply, Delay                                        00007202
                                                                        00007301
   Repid = right(Repid,2,'0')                                           00007403
                                                                        00007503
   "WTO 'Reply to WTOR "Repid" in" Delay "secs:" Reply "'",             00008000
        "DESC(1) WTONO(WTONR)"                                          00009000
   If Delay > 0 Then Do                                                 00010002
      "WAIT WTO('IEE600I REPLY TO "Repid" IS;*') SECONDS("Delay")"      00020000
      Call GLBVGET 'AOCASE'                                             00030002
      If AOCASE ^= 11 Then Do                                           00040002
         "DOM &WTONR"                                                   00050000
         Return                                                         00060002
         End                                                            00070002
      End                                                               00080002
   "OPER 'R "Repid","Reply"'"                                           00090000
   "DOM &WTONR"                                                         00100000
   Return                                                               00110002
