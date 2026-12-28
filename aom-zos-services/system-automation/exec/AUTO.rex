/* Rexx */                                                              00000100
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00000302
/*%Copyright All Rights Reserved.  */                                   00000400
                                                                        00000500
/*%INCLUDE AO$EXC */                                                    00000702
/*%INCLUDE AO$TRACE */                                                  00000804
/*%INCLUDE AO$ARG */                                                    00000902
                                                                        00001000
parse upper var arg arg1 arg2 ssnm .                                    00001100
                                                                        00001200
if arg2 = '.' then arg2 = ''                                            00001300
activity = space(arg1 arg2)                                             00001400
                                                                        00001500
select                                                                  00001600
   when activity = 'START' then do                                      00001700
      "OPER 'S "jobname"'"                                              00001800
      end                                                               00001900
                                                                        00002000
   when activity = 'STOP' then do                                       00002100
      "OPER 'P "jobstep(jobname)"'"                                     00002200
      end                                                               00002300
                                                                        00002400
   otherwise                                                            00002500
      call INFO "Exec" Src.Exec "does not support activity" activity    00002600
   end                                                                  00002700
return                                                                  00002800
call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT'                               00002900
                                                                        00003000
autostop = '?'                                                          00003100
                                                                        00003200
do until autostop.status = 'ok'                                         00004000
   "WTOR 'Request AUTOSTOP for System" aosid "''Y'' or ''N'';",         00005000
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
   AFOPx    = "AFOP"S                                                   00029300
   AFOPxM   = "AFOP"S"M"                                                00029400
   DFHSMx   = "DFHSM"S                                                  00029500
   NSPYx    = "NSPY"S                                                   00029600
   CMSx     = "CMS"S                                                    00029700
   OMxCSA   = "OM"S"CSA"                                                00029800
   OMxETE   = "OM"S"ETE"                                                00029900
   OMxRCOL  = "OM"S"RCOL"                                               00030000
   OMxHDI   = "OM"S"HDI"                                                00030100
   OMxEPZM  = "OM"S"EPZM"                                               00030200
   OMxMVS   = "OM"S"MVS"                                                00030300
   OCx      = "OC"S                                                     00030400
   OCxCI    = "OC"S"CI"                                                 00030500
   O2x      = "O2"S                                                     00030600
   O2xCI    = "O2"S"CI"                                                 00030700
   ONx      = "ON"S                                                     00030800
   OSx      = "OS"S                                                     00030900
   NMx      = "NM"SYSN                                                  00031000
                                                                        00031100
   if active('LPDXWTR' ) then call LPDXWTR  'STOP'                      00031200
   if active('CSUBSYS' ) then call CSUBSYS  'STOP'                      00031300
   if active( CMSx     ) then call CMSX     'STOP'                      00031400
   if active( OMxCSA   ) then call OMxCSA   'STOP'                      00031500
   if active( OMxETE   ) then call OMxETE   'STOP'                      00031600
   if active( OMxRCOL  ) then call OMxRCOL  'STOP'                      00031700
   if active( OMxHDI   ) then call OMxHDI   'STOP'                      00031800
   if active( OMxEPZM  ) then call OMxEPZM  'STOP'                      00031900
   if active( OMxMVS   ) then call OMxMVS   'STOP'                      00032000
   if active( OCx      ) then call OCx      'STOP'                      00032100
   if active( OCxCI    ) then call OCxCI    'STOP'                      00032200
   if active( O2x      ) then call O2x      'STOP'                      00032300
   if active( O2xCI    ) then call O2xCI    'STOP'                      00032400
   if active( ONx      ) then call ONx      'STOP'                      00032500
   if active( OSx      ) then call OSx      'STOP'                      00032600
   if active('BCSSAESP') then call BCSS     'STOP . AESP'               00032700
   if active('BCSSAES1') then call BCSS     'STOP . AES1'               00032800
   if active('BCSSAES2') then call BCSS     'STOP . AES2'               00032900
   if active('BCSSAES3') then call BCSS     'STOP . AES3'               00033000
   if active('BCSSAES4') then call BCSS     'STOP . AES4'               00033100
   if active('BCSSAES5') then call BCSS     'STOP . AES5'               00033200
   if active('BMCP'    ) then call BMCP     'STOP'                      00033300
   if active('RCMS'    ) then call RCMS     'STOP'                      00033400
   if active( NMx      ) then call NMx      'STOP'                      00033500
   if active('NMSSI'   ) then call NMSSI    'STOP'                      00033600
   if active('MVSNFS'  ) then call MVSNFS   'STOP'                      00033700
   if active('IMWEBSRV') then call IMWEBSRV 'STOP'                      00033800
   if active('CA11'    ) then call CA11     'STOP'                      00033900
   if active('CA7ICOM' ) then call CA7ICOM  'STOP'                      00034000
   if active('APPC'    ) then call APPC     'STOP'                      00034100
   if active('ASCH'    ) then call ASCH     'STOP'                      00034200
   if active('DLF'     ) then call DLF      'STOP'                      00034300
   if active('TCPIP'   ) then call TCPIP    'STOP'                      00034400
   if active('FTPQH'   ) then call FTPQH    'STOP'                      00034500
   if active('OSASF'   ) then call OSASF    'STOP'                      00034600
   if active('DSNAMSTR') then call DSNA     'STOP'                      00034700
   if active('DSNBMSTR') then call DSNB     'STOP'                      00034800
   if active('DSNCMSTR') then call DSNC     'STOP'                      00034900
   if active('EJES'    ) then call EJES     'STOP'                      00035000
   if active('EJESCAS' ) then call EJESCAS  'STOP'                      00035100
   if active('RACF'    ) then call RACF     'STOP'                      00035200
   if active('RMFGAT'  ) then call RMF      'STOP III'                  00035300
   if active('RMF'     ) then call RMF      'STOP'                      00035400
   if active('OAM'     ) then call OAM      'STOP'                      00035500
   if active('ROSCOE'  ) then call ROSCOE   'STOP'                      00035600
   if active('TSO'     ) then call TSO      'STOP'                      00035700
   if active('NMP'     ) then call NMP      'STOP'                      00035800
   if active( NSPYx    ) then call NSPYx    'STOP'                      00035900
   if active('NET'     ) then call NET      'STOP'                      00036000
   if active('ELD'     ) then call ELD      'STOP'                      00036100
   if active('LLA'     ) then call LLA      'STOP'                      00036200
   if active('VLF'     ) then call VLF      'STOP'                      00036300
   if active( DFHSMx   ) then call DFHSMX   'STOP'                      00036400
   if active('AFPOVI'  ) then call AFPOVI   'STOP'                      00036500
   if active('EPWFFST' ) then call EPWFFST  'STOP'                      00036600
   if active( AFOPx    ) then call AFOPX    'STOP'                      00036700
   if active( AFOPxM   ) then call AFOPXM   'STOP'                      00036800
   end                                                                  00036900
                                                                        00037000
exit                                                                    00037100
                                                                        00037200
/*%INCLUDE AO$ERROR */                                                  00037302
                                                                        00037400
