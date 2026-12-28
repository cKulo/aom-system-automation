/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00011000
/*%Copyright All Rights Reserved.  */                                   00012000
                                                                        00013000
/*%INCLUDE AO$EXC */                                                    00014000
/*%INCLUDE AO$TRACE */                                                  00015000
/*%INCLUDE AO$ARG */                                                    00016000
                                                                        00017000
Parse Upper Var Arg arg1 arg2 .                                         00018001
                                                                        00019000
If arg2 = '.' Then arg2 = ''                                            00019101
activity = space(arg1 arg2)                                             00019201
                                                                        00019300
Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT', 'AOTRAP'                     00019409
/*                                                                      00019510
Call ShowRSVS "*", "PATTERN POOL(SYSTEM) LIMIT(0)"                      00019909
Call ShowRSVS "*", "PATTERN POOL(SYSPLEX) LIMIT(0)"                     00020009
*/                                                                      00020110
PoolName = 'SYSTEM'                                                     00020209
RC = SHARVGET(PoolName,"šAFY_TRAP."AOTRAP)                              00020309
TrapData = šAFY_TRAP.AOTRAP                                             00020409
Parse Var TrapData 1 dlm 2 RSsName,                                     00020509
                     (dlm) RSrName,                                     00020609
                     (dlm) RSact,                                       00020709
                     (dlm) RSqual,                                      00020809
                     (dlm) id,                                          00020909
                     (dlm) p                                            00021009
                                                                        00021109
RC = SHARVGET(PoolName,"šAFY_EV."id".")                                 00021209
                                                                        00021309
TRACE 'R'                                                               00021409
Event.TASK           = šAFY_EV.id.šTASK                                 00021511
Event.TRAP           = šAFY_EV.id.šTRAP                                 00021611
Event.TIME           = šAFY_EV.id.šTIME                                 00021711
Event.WARN           = šAFY_EV.id.šWARN                                 00021811
Event.FORCE          = šAFY_EV.id.šFORCE                                00021911
Event.RESULT         = šAFY_EV.id.šRESULT                               00022011
Event.SOURCE         = šAFY_EV.id.šSOURCE                               00022111
Event.EVENTID        = šAFY_EV.id.šEVENTID                              00022211
Event.PROCESS        = šAFY_EV.id.šPROCESS                              00022311
Event.ACTIVITY       = šAFY_EV.id.šACTIVITY                             00022411
Event.RESOURCE       = šAFY_EV.id.šRESOURCE                             00022511
Event.WARNTIME       = šAFY_EV.id.šWARNTIME                             00022611
Event.CANDELETE      = šAFY_EV.id.šCANDELETE                            00022711
Event.RETRYCOUNT     = šAFY_EV.id.šRETRYCOUNT                           00022811
Event.PROCESSTYPE    = šAFY_EV.id.šPROCESSTYPE                          00022911
Event.FAILACTIVITY   = šAFY_EV.id.šFAILACTIVITY                         00023011
Event.ACTIVITYPARMS  = šAFY_EV.id.šACTIVITYPARMS                        00023111
Event.PROCESSTIMEOUT = šAFY_EV.id.šPROCESSTIMEOUT                       00023211
                                                                        00023309
c1 = '!TABLE.!PROCESSTEXTFAIL'                                          00023409
c2 = translate(c1,'š','!')                                              00023509
Event.c1.0 = šAFY_EV.id.c2.0                                            00023609
Do i = 1 to Event.c1.0                                                  00023709
   Event.c1.1 = šAFY_EV.id.c2.1                                         00023809
   End                                                                  00023909
                                                                        00024009
c1 = '!TABLE.!PROCESSTEXTSUCCESS'                                       00024109
c2 = translate(c1,'š','!')                                              00024209
Event.c1.0 = šAFY_EV.id.c2.0                                            00024309
Do i = 1 to Event.c1.0                                                  00024409
   Event.c1.1 = šAFY_EV.id.c2.1                                         00024509
   End                                                                  00024609
TRACE 'O'                                                               00024709
                                                                        00024809
                                                                        00024909
Select                                                                  00025009
   When activity = 'START' Then Do                                      00025109
      "OPER 'S TEST'"                                                   00025209
      End                                                               00025309
   When activity = 'STOP' Then Do                                       00025409
      "OPER 'P "jobstep('TEST')"'"                                      00025509
      End                                                               00026002
   Otherwise                                                            00029601
/*%INCLUDE AO$EVENT */                                                  00029708
   End                                                                  00029801
Return                                                                  00029901
                                                                        00030000
                                                                        00030109
ShowRSVS: Procedure                                                     00030209
   parse arg v, o                                                       00030309
   rc = AFSHOW("SHOW RSVS ("v")" o)                                     00030409
   if rc = 0 then do                                                    00030509
      do i = 1 to AFSHOW.0                                              00030609
         parse var AFSHOW.i 'š' msgid . '=' data                        00030709
         select                                                         00030809
            when msgid = 'AOP0767' then do                              00030909
               line = '  'data                                          00031009
               if pos('NODATA',o) > 0 then say line                     00031109
               end                                                      00031209
            when msgid = 'AOP0768' then do                              00031309
               if length(line) > 64 then line = left(line,64)'+'        00031409
               line = overlay(data, line, 70)                           00031509
               say line                                                 00031609
               end                                                      00031709
            otherwise                                                   00031809
            say AFSHOW.i                                                00031909
            end                                                         00032009
         end                                                            00032109
      end                                                               00032209
   return                                                               00032309
/*%INCLUDE AO$ERROR */                                                  00032409
                                                                        00033000
