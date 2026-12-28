/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00021010
/*%Copyright All Rights Reserved.  */                                   00021100
/*                                                                      00021223
<help>                                                                  00021323
                                                                        00021423
TCP/IP                                                                  00021523
                                                                        00021623
Introduction                                                            00021723
                                                                        00021823
   TCP/IP is a set of protocols and applications that allow you to      00021923
   perform certain computer functions in a similar manner independent   00022023
   of the types of computers or networks being used.  When you use      00022123
   TCP/IP, you are using a network of computers to communicate with     00022223
   other users, share data with each other, and share the processing    00022323
   resources of the computers connected to the TCP/IP network.          00022423
                                                                        00022623
Activities and Qualifiers                                               00022723
                                                                        00022823
   START              S TCPIP                                           00022923
                                                                        00023023
   STOP               P TCPIP                                           00023523
                                                                        00023623
   SET GATEWAY        V TCPIP,,O,SYS1.TCPPARMS(TCPIPG1)                 00023726
                      V TCPIP,,O,SYS1.TCPPARMS(TCPIPG2)                 00023826
                      V TCPIP,,O,SYS1.TCPPARMS(TCPIPG3)                 00023926
                                                                        00024023
                                                                        00024124
Resources managed by TCPIP                                              00024223
                                                                        00024323
   These resouces are started and stopped by TCPIP                      00024423
                                                                        00024523
   TCPFTPSV, FTPD1    File Transfer Protocol Daemon                     00024624
   TCPNAMED           Domain Name System Daemon                         00024724
   TCPOMPRT           OSPF Router Daemon                                00024824
   TCPPORTM           Port Mapper Daemon                                00024924
   TCPREXEC           Remote Exec Daemon                                00025024
   TCPSMTP            Simple Mail Transfer Protocol Server              00025124
   TCPSNMPD           Simple Network Management Protocol Agent          00025224
   TCPINETD           Inet Daemon                                       00025324
                                                                        00025424
                                                                        00025524
 mfg Kulovits / ITSOC                                                   00025628
                                                                        00025723
</help>                                                                 00025823
*/                                                                      00025923
/*%INCLUDE AO$EXC */                                                    00026023
/*%INCLUDE AO$TRACE */                                                  00026123
/*%INCLUDE AO$ARG */                                                    00026223
                                                                        00026323
Parse Upper Var Arg arg1 arg2 .                                         00026423
                                                                        00026523
If arg2 = '.' Then arg2 = ''                                            00026623
activity = space(arg1 arg2)                                             00026723
                                                                        00026823
Call SYSVGET 'AOSYSID'                                                  00026923
                                                                        00027023
jobname = "TCPIP"                                                       00027123
                                                                        00027223
Select                                                                  00027323
/*%INCLUDE AO$HELP */                                                   00027423
   When activity = 'START' Then Do                                      00027523
      "OPER 'S "jobname"'"                                              00027623
      End                                                               00027723
                                                                        00027823
   When activity = 'START SUCCESS' Then Do                              00027916
      call AOM$AOM 'START TCPIP'                                        00028020
      AOM.TCPIP.AOSYSID.Status = 'STARTED'                              00028119
      RC = SHARVPUT("SYSTEM","AOM.TCPIP.")                              00028219
/*    Call SetGateWay*/                                                 00028826
      End                                                               00029318
                                                                        00029418
   When activity = 'SET GATEWAY' Then Do                                00029523
      Call SetGateWay                                                   00030423
      End                                                               00030523
                                                                        00030623
   When activity = 'START FAILURE' Then Do                              00030723
      AOM.TCPIP.AOSYSID.Status = 'FAILED'                               00030823
      RC = SHARVPUT("SYSTEM","AOM.TCPIP.")                              00030923
      End                                                               00031023
                                                                        00031123
   When activity = 'STOP' Then Do                                       00031223
      AOM.TCPIP.AOSYSID.Status = 'STOPPING'                             00031323
      RC = SHARVPUT("SYSTEM","AOM.TCPIP.")                              00031423
      "WAIT WTO('* EZAIN22I *',",                                       00031523
               "'EZAIN09I *',",                                         00031623
               "'IEF404I *')",                                          00031723
           "JOBNAME("jobname") JOBTYPE(STC)",                           00031823
           "AFTER('OPER ''P "jobstep(jobname)"''')",                    00031923
           "SYSID('"aosysid"')",                                        00032023
           "SECONDS(120)"                                               00032123
      RC=GLBVGET('AOCASE')                                              00032223
      Select                                                            00032323
         When AOCASE=1 Then Do                                          00032423
            replyid = repid(jobname)                                    00032523
            If replyid <> '' Then "OPER 'R "replyid",C'"                00032623
               Return 0                                                 00032723
            End                                                         00032823
         When AOCASE=11 Then Do   /* time out */                        00032923
            Call INFO "Exec" Src.Exec ": WAIT WTO has timed out"        00033023
            End                                                         00033123
         Otherwise Nop                                                  00033223
         End                                                            00033323
      End                                                               00033423
                                                                        00033523
   When activity = 'STOP SUCCESS' Then Do                               00033623
      AOM.TCPIP.AOSYSID.Status = 'STOPPED'                              00033723
      RC = SHARVPUT("SYSTEM","AOM.TCPIP.")                              00033823
      End                                                               00033923
                                                                        00034023
   When activity = 'STOP FAILURE' Then Do                               00034123
      AOM.TCPIP.AOSYSID.Status = 'FAILED'                               00034223
      RC = SHARVPUT("SYSTEM","AOM.TCPIP.")                              00034323
      End                                                               00034423
                                                                        00034523
   Otherwise                                                            00034623
/*%INCLUDE AO$EVENT */                                                  00034723
   End                                                                  00034823
/*%INCLUDE AO$INFO */                                                   00034923
Return                                                                  00035023
                                                                        00035123
                                                                        00035223
SetGateWay:                                                             00035323
   "OPER 'D "jobname",,N,HOME'"                                         00035425
   "OPER 'D "jobname",,N,GATE'"                                         00035525
   "OPER 'D "jobname",,N,ROUTE'"                                        00035625
   "WAIT WTO('EZZ0053I *', 'EZZ0059I *')",                              00035725
        "JOBNAME("jobname") JOBTYPE(STC) SECONDS(20)",                  00035825
        "AFTER('OPER ''V TCPIP,"jobname",O,SYS1.TCPPARMS(TCPIPG1)''')"  00035927
   "WAIT WTO('EZZ0053I *', 'EZZ0059I *')",                              00036025
        "JOBNAME("jobname") JOBTYPE(STC) SECONDS(20)",                  00036125
        "AFTER('OPER ''V TCPIP,"jobname",O,SYS1.TCPPARMS(TCPIPG2)''')"  00036227
   "WAIT WTO('EZZ0053I *', 'EZZ0059I *')",                              00036325
        "JOBNAME("jobname") JOBTYPE(STC) SECONDS(20)",                  00036425
        "AFTER('OPER ''V TCPIP,"jobname",O,SYS1.TCPPARMS(TCPIPG3)''')"  00036527
   "OPER 'D TCPIP,"jobname",N,HOME'"                                    00036627
   "OPER 'D TCPIP,"jobname",N,GATE'"                                    00036727
   "OPER 'D TCPIP,"jobname",N,ROUTE'"                                   00036827
   Return                                                               00036925
                                                                        00037025
                                                                        00037125
/*%INCLUDE AO$ERROR */                                                  00038025
                                                                        00040000
