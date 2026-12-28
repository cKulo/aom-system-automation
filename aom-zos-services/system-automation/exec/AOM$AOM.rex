/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.32  2008.02.29   15:58:48.242822 */             00003131
/*                                                                      00004000
                                                                        00004100
   This EXEC performs Initialization and Housekeeping for AOMx          00004200
   specific functions.                                                  00004300
                                                                        00004400
*/                                                                      00004500
                                                                        00004600
/*%INCLUDE AO$EXC */                                                    00004700
/*%INCLUDE AO$TRACE */                                                  00004800
/*%INCLUDE AO$ARG */                                                    00004900
                                                                        00005000
Parse Upper Var Arg arg1 arg2 .                                         00006015
                                                                        00007000
If arg2 = '.' Then arg2 = ''                                            00008015
activity = space(arg1 arg2)                                             00009015
                                                                        00009100
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00009215
Call SYSVGET 'AOSYSID', 'AOTASK'                                        00009323
                                                                        00009400
If AOTTYPE = 'WTO' Then Do                                              00009521
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00009615
                         Else Parse Var AOTEXT msgid .                  00009715
   Select                                                               00009815
      When msgid = 'IST020I' Then Call VtamIsNowAvailable               00009915
      When msgid = 'ATB007I' Then Call AppcIsNowAvailable               00010015
      Otherwise                                                         00010215
      End                                                               00010315
   End                                                                  00010415
                                                                        00010509
If AOTTYPE = 'CMD',                                                     00010621
 ! AOTTYPE = 'TOD' Then Do                                              00010721
   Select                                                               00010815
      When activity = 'START' Then Do                                   00010915
         "TRAP DEL("Src.TrapId"*)"                                      00011019
                                                                        00011109
         Call SetNET                                                    00011215
         Call SetAPPC                                                   00011315
         Call SetTCPIP                                                  00011415
                                                                        00017213
         "TRAP ADD("Src.TrapId"CMDFLUSH)",                              00017424
          "CMD('AOM FLUSH *')",                                         00017524
          "ACTION('AF FREE(RKOGLOGM)')",                                00017624
          "SUPPRESS AOTRAP LOG",                                        00017724
          "ENABLE"                                                      00017824
                                                                        00017924
         "TRAP ADD("Src.TrapId"AOP0652)",                               00018020
          "WTO('?.AOP0652 DASD MESSAGE LOG RECORDING ENDED ON - *LOG')",00018113
          "ACTION('OPER ''S AOMLOG,LOG=&&LOG,JOBNAME=&AOTASK.LG''')",   00018213
          "AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID)",                     00018323
          "LOG",                                                        00018413
          "ENABLE"                                                      00018513
                                                                        00018622
         "TRAP ADD("Src.TrapId"AOP0120)",                               00018722
          "WTO('?.AOP0120 UNABLE TO FIND HELP FOR *RES')",              00018822
          "ACTION('OPER ''AOM EX &&RES ''''?'''' ''')",                 00018922
          "AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID)",                     00019023
          "LOG",                                                        00019122
          "ENABLE"                                                      00019222
         End                                                            00019322
                                                                        00019422
      When activity = 'START *' Then Do                                 00019522
         Call SetNET                                                    00019622
         Call SetAPPC                                                   00019722
         Call SetTCPIP                                                  00019822
         End                                                            00019922
                                                                        00020022
      When activity = 'START NET' Then Do                               00020122
         Call SetNET                                                    00020222
         End                                                            00020322
                                                                        00020422
      When activity = 'START APPC' Then Do                              00020522
         Call SetAPPC                                                   00020622
         End                                                            00020722
                                                                        00020822
      When activity = 'START TCPIP' Then Do                             00020922
         Call SetTCPIP                                                  00021022
         End                                                            00021122
                                                                        00021222
      When activity = 'STOP' Then Do                                    00021322
         "TRAP DEL("Src.TrapId"*)"                                      00021422
         End                                                            00021522
      Otherwise                                                         00021622
      End                                                               00021722
   End                                                                  00021822
                                                                        00021922
Return                                                                  00022015
                                                                        00022115
                                                                        00022215
SetNET:                                                                 00022315
   If active('NET') Then Do                                             00022415
      AOM.VTAM.AOSYSID.Status = 'STARTED'                               00022515
      RC =SHARVPUT("SYSTEM","AOM.VTAM.")                                00022615
/*    Call AOM$AA 'START'     Start Alert Adapter for OMC Gateway */    00022730
      End                                                               00023515
   Else Do                                                              00023615
      AOM.VTAM.AOSYSID.Status = 'STOPPED'                               00023715
      RC =SHARVPUT("SYSTEM","AOM.VTAM.")                                00023815
/*    "TRAP ADD("Src.TrapId"IST020I)",                                  00023920
       "WTO('IST020I VTAM INITIALIZATION COMPLETE *')",                 00024015
       "ACTION('EX "Src.Exec"')",                                       00024115
       "LOG",                                                           00024215
       "ENABLE" */                                                      00024315
      End                                                               00024415
   Return                                                               00024515
                                                                        00024615
                                                                        00024715
SetAPPC:                                                                00024815
   If active('APPC') Then Do                                            00024915
      AOM.APPC.AOSYSID.Status = 'STARTED'                               00025015
      RC =SHARVPUT("SYSTEM","AOM.APPC.")                                00025115
   /* Call AOM$LINK 'START' */                                          00025715
      End                                                               00026115
   Else Do                                                              00026215
      AOM.APPC.AOSYSID.Status = 'STOPPED'                               00026315
      RC =SHARVPUT("SYSTEM","AOM.APPC.")                                00026415
/*    "TRAP ADD("Src.TrapId"ATB007I)",                                  00026520
       "WTO('ATB007I APPC IS ACTIVE*')",                                00026615
       "ACTION('EX "Src.Exec"')",                                       00026715
       "LOG",                                                           00026815
       "ENABLE" */                                                      00026915
      End                                                               00027015
   Return                                                               00027115
                                                                        00027215
                                                                        00027315
SetTCPIP:                                                               00027415
                                                                        00027515
   If active('TCPIP') Then Do                                           00027615
      AOM.TCPIP.AOSYSID.Status = 'STARTED'                              00027715
      RC =SHARVPUT("SYSTEM","AOM.TCPIP.")                               00027815
      Call AOM$TCP 'START'  /* Start TCPIP Server */                    00028418
      Call AOM$AOB 'START'  /* Start AOM Batch Services */              00028625
      Call AOM$AOI 'START'  /* Start Automated Operations Interactive */00028726
      Call AOM$RS  'START'  /* Start AOM Remote Services */             00028826
      Call AOM$PBK 'REFRESH'  /* Refresh Phonebook entries */           00028927
                                                                        00029029
/*    "OPER 'V NET,ACT,ID=ANYNET,SCOPE=ALL'"*/                          00029131
      End                                                               00029227
   Else Do                                                              00029327
      AOM.TCPIP.AOSYSID.Status = 'STOPPED'                              00029427
      RC =SHARVPUT("SYSTEM","AOM.TCPIP.")                               00029527
      End                                                               00029627
   Return                                                               00029727
                                                                        00029827
                                                                        00030015
/*%INCLUDE AO$ERROR */                                                  00050000
                                                                        00060000
