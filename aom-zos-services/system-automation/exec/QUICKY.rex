/* Rexx */                                                              00000100
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00000200
/*%Copyright All Rights Reserved.  */                                   00000300
                                                                        00000400
/*%INCLUDE AO$EXC */                                                    00000500
/*%INCLUDE AO$TRACE */                                                  00000600
/*%INCLUDE AO$ARG */                                                    00000700
                                                                        00000800
call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT'                               00000900
                                                                        00001000
autostop = '?'                                                          00002000
                                                                        00003000
do until autostop.status = 'ok'                                         00004000
   "WTOR 'Request QUICKY for System" aosid "''Y'' or ''N'';",           00005000
         "Default = ''N'' after 30 secs'",                              00006000
         "MSGID(!AOM000A)",                                             00007000
         "ROUT(1)",                                                     00008000
         "DESC(2)",                                                     00009000
         "REPLY(AUTOSTOP)",                                             00010000
         "TIMEOUT(30,'N')"                                              00011000
                                                                        00012000
   call GLBVGET('AUTOSTOP')                                             00013000
   upper autostop                                                       00014000
   select                                                               00015000
      when autostop = 'Y' then do                                       00016000
         autostop.status = 'ok'                                         00017000
         end                                                            00018000
      when autostop = 'N' then do                                       00019000
         autostop.status = 'ok'                                         00020000
         end                                                            00021000
      otherwise                                                         00022000
         "WTO 'Invalid Reply'",                                         00023000
              "MSGID(!AOM000I)",                                        00024000
              "ROUT(1)"                                                 00025000
      end                                                               00026000
   end                                                                  00027000
                                                                        00028000
if autostop = 'Y' then do                                               00029000
   S = MVSVAR('SYMDEF','S')                                             00029100
   SYSN = MVSVAR('SYMDEF','SYSN')                                       00029200
   SYSNAME = MVSVAR('SYMDEF','SYSNAME')                                 00029300
   DFHSMõ   = "DFHSM"S                                                  00029600
                                                                        00031200
   if active('CADS'    ) then call CADS     'STOP'                      00034500
   if active('CA11'    ) then call CA11     'STOP'                      00034600
   if active('DSNAMSTR') then call DSNA     'STOP'                      00035500
   if active('DSNBMSTR') then call DSNB     'STOP'                      00035600
   if active( DFHSMõ   ) then call DFHSMõ   'STOP'                      00036900
   if active('TCICS1'  ) then "OPER 'C TCICS1'"                         00037000
   if active('TCICS2'  ) then "OPER 'C TCICS2'"                         00037100
   if active('TCICS3'  ) then "OPER 'C TCICS3'"                         00037200
   if active('TCICS4'  ) then "OPER 'C TCICS4'"                         00037300
   if active('TCICS5'  ) then "OPER 'C TCICS5'"                         00037400
   if active('TCICS6'  ) then "OPER 'C TCICS6'"                         00037500
   if active('TCICS7'  ) then "OPER 'C TCICS7'"                         00037600
   if active('TCICS8'  ) then "OPER 'C TCICS8'"                         00037700
   if active('TCICS9'  ) then "OPER 'C TCICS9'"                         00037800
   if active('TCICS10' ) then "OPER 'C TCICS10'"                        00037900
   if active('PCICS1'  ) then "OPER 'C PCICS1'"                         00038000
   if active('PCICS1S' ) then "OPER 'C PCICS1S'"                        00038100
   if active('PCICS2'  ) then "OPER 'C PCICS2'"                         00038200
   if active('PCICS3'  ) then "OPER 'C PCICS3'"                         00038300
   if active('PCICS4'  ) then "OPER 'C PCICS4'"                         00038400
   if active('PCICS5'  ) then "OPER 'C PCICS5'"                         00038500
   if active('PCICS6'  ) then "OPER 'C PCICS6'"                         00038600
   if active('PCICS7'  ) then "OPER 'C PCICS7'"                         00038700
   if active('PCICS8'  ) then "OPER 'C PCICS8'"                         00038800
   if active('PCICS9'  ) then "OPER 'C PCICS9'"                         00038900
   if active('PCICS10' ) then "OPER 'C PCICS10'"                        00039000
   end                                                                  00039100
                                                                        00039200
exit                                                                    00039300
                                                                        00039400
/*%INCLUDE AO$ERROR */                                                  00039500
                                                                        00040000
