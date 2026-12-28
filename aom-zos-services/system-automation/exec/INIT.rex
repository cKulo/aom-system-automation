/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*                                                                      00003105
<help>                                                                  00003205
                                                                        00003305
   Use INIT to handle JES3 Initiators                                   00003405
                                                                        00003505
   Available activities                                                 00003610
                                                                        00003705
      START          Start JES3 initiators                              00003805
      STOP           Stop all JES3 initiators                           00003905
      STOP CANCEL    Stop all JES3 initiators and cancel all running    00004005
                     batch.                                             00004105
                                                                        00004405
</help>                                                                 00004705
*/                                                                      00005005
/*%INCLUDE AO$EXC */                                                    00005100
/*%INCLUDE AO$TRACE */                                                  00006000
/*%INCLUDE AO$ARG */                                                    00007000
                                                                        00008000
Parse Upper Var Arg arg1 arg2 .                                         00009000
                                                                        00009100
If arg2 = '.' Then arg2 = ''                                            00009200
activity = space(arg1 arg2)                                             00009300
                                                                        00009400
Call SYSVGET 'AOSYSID'                                                  00009503
Call GLBVGET 'AOJ3GLBL'                                                 00009603
Parse Value RXJES3CP(),                                                 00009703
       With AOJ3LCCP,                                                   00009802
            AOJ3GLCP                                                    00009902
                                                                        00010102
Select                                                                  00010302
/*%INCLUDE AO$HELP */                                                   00010405
   When activity = 'START' Then Do                                      00010602
      "OPER 'F WLM,RESOURCE=BATCH,ON'"                                  00010702
      "OPER '"AOJ3GLCP"F,G,"AOSYSID",SELECT,MODE,"AOSYSID"JSM1'"        00010803
      activity = 'EVENT START'                                          00010908
      End                                                               00011000
                                                                        00012000
   When activity = 'STOP' Then Do                                       00013000
      "OPER 'F WLM,RESOURCE=BATCH,OFF'"                                 00014000
      "OPER '"AOJ3GLCP"F,G,"AOSYSID",SELECT,MODE,OFF'"                  00015103
                                                                        00015208
      If CancelBatchJobs('PROMPT') = 0 Then activity = 'EVENT STOP'     00015308
                                                                        00019508
      End                                                               00020800
                                                                        00020900
   When activity = 'STOP CANCEL' Then Do                                00021005
      "OPER 'F WLM,RESOURCE=BATCH,OFF'"                                 00021105
      "OPER '"AOJ3GLCP"F,G,"AOSYSID",SELECT,MODE,OFF'"                  00021205
      Do 5                                                              00021306
         If CancelBatchJobs('NOPROMPT') = 0 Then Do                     00021408
            activity = 'EVENT STOP'                                     00021508
            Leave                                                       00021808
            End                                                         00021908
         End                                                            00022106
      End                                                               00022205
                                                                        00023505
   Otherwise                                                            00023600
/*%INCLUDE AO$EVENT */                                                  00023704
   End                                                                  00023800
                                                                        00023905
/*%INCLUDE AO$INFO */                                                   00024005
Return                                                                  00030000
                                                                        00030108
                                                                        00030208
CancelBatchJobs: Procedure expose AOSYSID                               00031008
                                                                        00032008
   Parse upper arg Prompt                                               00033008
                                                                        00034008
   If Prompt = 'NOPROMPT' Then PromptReply = 'Y'                        00034108
   JobsNotCanceled = 0                                                  00034208
                                                                        00034308
   ASCB = RxASCB('*', 'JOB')                                            00035008
   If length(ASCB) > 1 Then Do                                          00036008
      Parse Var ASCB NL 2 ASCB                                          00037008
      Do Until length(ASCB) = 0                                         00038008
         Parse Var ASCB dlm 2 JobName,                                  00039008
                       (dlm)  StepName,                                 00039108
                       (dlm)  ProcStep,                                 00039208
                       (dlm)  JobType,                                  00039308
                       (dlm)  Asid,                                     00039408
                       (dlm)  aASCB (dlm) . (NL) ASCB                   00039511
         If Prompt = 'PROMPT' Then Do                                   00039608
            Call PromptForJobCancel Jobname                             00039708
            PromptReply = RESULT                                        00039808
            If PromptReply = 'NONE' Then Do                             00040409
               PromptReply = 'N'                                        00040809
               Prompt = 'NOPROMPT'                                      00040909
               End                                                      00041009
            If PromptReply = 'ALL' Then Do                              00041109
               PromptReply = 'Y'                                        00041209
               Prompt = 'NOPROMPT'                                      00041309
               End                                                      00041409
            End                                                         00041509
                                                                        00041609
         If PromptReply = 'Y' Then Do                                   00041709
            "WAIT WTO('IEF404I *')",                                    00041809
                 "AFTER('OPER ''C "strip(Jobname)",A="Asid"''')",       00041909
                 "ASID("x2d(Asid)")",                                   00042009
                 "SYSID('"AOSYSID"')",                                  00042109
                 "SECONDS(20)"                                          00042209
            RC=GLBVGET('AOCASE')                                        00042309
            Select                                                      00042409
               When AOCASE=1 Then Do                                    00042509
                  Queue "Cancel completed for job" Jobname              00042609
                  End                                                   00042709
               When AOCASE=11 Then Do   /* time out */                  00042809
                  Queue "Cancel not completed for job" Jobname          00042909
                  JobsNotCanceled = JobsNotCanceled + 1                 00043009
                  End                                                   00043109
               Otherwise Nop                                            00043209
               End                                                      00043309
            End                                                         00043409
                                                                        00043509
         If PromptReply = 'N' Then Do                                   00043609
            JobsNotCanceled = JobsNotCanceled + 1                       00043809
            Queue "Operator denied cancel for job" Jobname              00043909
            End                                                         00044109
         End                                                            00044209
      End                                                               00044309
                                                                        00044409
   If JobsNotCanceled > 0 Then                                          00044509
      If length(RxASCB('*', 'JOB')) = 1 Then JobsNotCanceled = 0        00044609
                                                                        00044709
   Return JobsNotCanceled                                               00044809
                                                                        00044909
                                                                        00045009
PromptForJobCancel: Procedure                                           00045109
                                                                        00045209
   Parse upper arg Jobname .                                            00045309
                                                                        00045409
   WTOR.status = '?'                                                    00045509
   Seconds = 30                                                         00045609
   Do Until WTOR.status = 'ok'                                          00045708
      "WTOR 'Should Job" Jobname "be canceled ? ",                      00046008
            "Enter Y/N/ALL/NONE (Y after "Seconds" secs'",              00047008
            "ROUT(1)",                                                  00048008
            "DESC(2)",                                                  00049008
            "REPLY(REPLY)",                                             00049108
            "TIMEOUT("Seconds",'Y')"                                    00049208
                                                                        00049308
      Call GLBVGET 'REPLY'                                              00049408
      Upper REPLY                                                       00049508
                                                                        00049608
      REPLY = left(REPLY,4)                                             00049708
                                                                        00049808
      Select                                                            00050008
         When REPLY = 'Y'    Then WTOR.status = 'ok'                    00050108
         When REPLY = 'N'    Then WTOR.status = 'ok'                    00050408
         When REPLY = 'ALL'  Then WTOR.status = 'ok'                    00050708
         When REPLY = 'NONE' Then WTOR.status = 'ok'                    00051108
         Otherwise                                                      00051408
         "WTO 'Invalid Reply'",                                         00051508
              "MSGID(!AOM000I)",                                        00051608
              "ROUT(1)"                                                 00051708
         End                                                            00051808
      End                                                               00051908
   Return REPLY                                                         00052008
                                                                        00052108
                                                                        00052208
/*%INCLUDE AO$ERROR */                                                  00053008
                                                                        00060000
