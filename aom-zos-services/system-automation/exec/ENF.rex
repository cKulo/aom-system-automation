/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.4  2007.11.22   09:41:46.512671 */              00031003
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
call SYSVGET 'AOSYSID'                                                  00131002
jobname = "ENF"                                                         00140000
                                                                        00150000
Select                                                                  00160000
   When activity = 'START' Then Do                                      00170000
      "OPER 'S "jobname"'"                                              00180000
      End                                                               00190000
                                                                        00200000
   When activity = 'START AUTOCMDS' Then Do                             00201003
      "OPER 'S "jobname",,,AUTOCMDS'"                                   00202003
      End                                                               00203003
                                                                        00204003
   When activity = 'START EXTROFF' Then Do                              00205003
      "OPER 'S "jobname",,,EXTROFF'"                                    00206003
      End                                                               00207003
                                                                        00208003
   When activity = 'START REINIT' Then Do                               00209003
      "OPER 'S "jobname",,,REINIT'"                                     00209103
      End                                                               00209203
                                                                        00209303
   When activity = 'STOP' Then Do                                       00210000
/*                                                                      00220001
 P ENF                                                                  00220101
*CAS9225A - Verify CA-ENF shutdown request                              00220201
*CAS9226A - WARNING: Applications which use CA-ENF will be impacted     00220301
*88 CAS9227A - Reply "Y" to continue with termination:                  00220401
*/                                                                      00220501
      "WAIT WTO('## CAS9227A - Reply *')",                              00221001
           "AFTER('OPER ''P "jobstep(jobname)"''')",                    00222001
           "SYSID('"aosysid"')",                                        00223001
           "SECONDS(20)"                                                00224001
      rc=GLBVGET('AOCASE')                                              00225001
      select                                                            00226001
         when AOCASE=1 then do                                          00227001
            replyid = repid(jobname)                                    00228001
            if replyid <> '' then "OPER 'R "replyid",Y'"                00229001
               return 0                                                 00229101
            end                                                         00229201
         when AOCASE=11 then do   /* time out */                        00229301
            call INFO "Exec" Src.Exec ": WAIT WTO has timed out"        00229401
            end                                                         00229501
         otherwise nop                                                  00229601
         end                                                            00229701
      End                                                               00230000
                                                                        00240000
   Otherwise                                                            00250000
/*%INCLUDE AO$EVENT */                                                  00260000
   End                                                                  00270000
Return                                                                  00280000
                                                                        00290000
/*%INCLUDE AO$ERROR */                                                  00300000
                                                                        00310000
