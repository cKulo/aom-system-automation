/* Rexx */                                                              00000104
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00000316
/*%Copyright All Rights Reserved.  */                                   00000404
                                                                        00000504
/*%INCLUDE AO$EXC */                                                    00001016
/*%INCLUDE AO$TRACE */                                                  00001119
/*%INCLUDE AO$ARG */                                                    00002016
                                                                        00003004
call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT'                               00015300
                                                                        00015500
id = 0                                                                  00015620
autostop = '?'                                                          00015700
                                                                        00015800
do until autostop.status = 'ok'                                         00015900
   "WTOR 'Request AUTOSTOP for System" aosid "''Y'' or ''N'';",         00016006
         "Default = ''N'' after 30 secs'",                              00016100
         "MSGID(!AOM000A)",                                             00016205
         "ROUT(1)",                                                     00016300
         "DESC(2)",                                                     00016400
         "REPLY(AUTOSTOP)",                                             00017000
         "TIMEOUT(30,'N')"                                              00018000
                                                                        00019000
   call GLBVGET('AUTOSTOP')                                             00019200
   upper autostop                                                       00020000
   select                                                               00023000
      when autostop = 'Y' then do                                       00024000
         autostop.status = 'ok'                                         00025000
         end                                                            00027000
      when autostop = 'N' then do                                       00028000
         autostop.status = 'ok'                                         00028100
         end                                                            00028300
      otherwise                                                         00028400
         "WTO 'Invalid Reply'",                                         00028500
              "MSGID(!AOM000I)",                                        00028605
              "ROUT(1)"                                                 00028700
      end                                                               00028900
   end                                                                  00029000
                                                                        00029100
if autostop = 'Y' then do                                               00029200
   S = MVSVAR('SYMDEF','S')                                             00029303
   SYSN = MVSVAR('SYMDEF','SYSN')                                       00029403
   SYSNAME = MVSVAR('SYMDEF','SYSNAME')                                 00029510
   AFOPõ    = "AFOP"S                                                   00029618
   AFOPõM   = "AFOP"S"M"                                                00029718
   DFHSMõ   = "DFHSM"S                                                  00029818
   NSPYõ    = "NSPY"S                                                   00029918
   CMSõ     = "CMS"S                                                    00030018
   OMõCSA   = "OM"S"CSA"                                                00030118
   OMõETE   = "OM"S"ETE"                                                00030218
   OMõRCOL  = "OM"S"RCOL"                                               00030318
   OMõHDI   = "OM"S"HDI"                                                00030418
   OMõEPZM  = "OM"S"EPZM"                                               00030518
   OMõMVS   = "OM"S"MVS"                                                00030618
   OCõ      = "OC"S                                                     00030718
   OCõCI    = "OC"S"CI"                                                 00030818
   O2õ      = "O2"S                                                     00030918
   O2õCI    = "O2"S"CI"                                                 00031018
   ONõ      = "ON"S                                                     00031118
   OSõ      = "OS"S                                                     00031218
   NMõ      = "NM"SYSN                                                  00031318
                                                                        00031410
                              call Attach('JES3  STOP BATCH'SYSNAME)    00031521
   if active('LPDXWTR' ) then call Attach('LPDXWTR  STOP')              00031621
   if active('CSUBSYS' ) then call Attach('CSUBSYS  STOP')              00031721
   if active('CMS'     ) then call Attach('CMS      STOP')              00031822
   if active('OMCSA'   ) then call Attach('OMCSA    STOP')              00031922
   if active('OMETE'   ) then call Attach('OMETE    STOP')              00032022
   if active('OMRCOL'  ) then call Attach('OMRCOL   STOP')              00032122
   if active('OMHDI'   ) then call Attach('OMHDI    STOP')              00032222
   if active('OMEPZM'  ) then call Attach('OMEPZM   STOP')              00032322
   if active('OMMVS'   ) then call Attach('OMMVS    STOP')              00032422
   if active('OC'      ) then call Attach('OC       STOP')              00032522
   if active('OCCI'    ) then call Attach('OCCI     STOP')              00032622
   if active('O2'      ) then call Attach('O2       STOP')              00032722
   if active('ON'      ) then call Attach('ON       STOP')              00032822
   if active('OS'      ) then call Attach('OS       STOP')              00032922
   if active('OVW'     ) then call Attach('OVW      STOP')              00033022
   if active('O2CI'    ) then call Attach('O2CI     STOP')              00033123
   if active( CMSõ     ) then call Attach('CMSõ     STOP')              00033222
   if active( OMõCSA   ) then call Attach('OMõCSA   STOP')              00033322
   if active( OMõETE   ) then call Attach('OMõETE   STOP')              00033422
   if active( OMõRCOL  ) then call Attach('OMõRCOL  STOP')              00033522
   if active( OMõHDI   ) then call Attach('OMõHDI   STOP')              00033622
   if active( OMõEPZM  ) then call Attach('OMõEPZM  STOP')              00033722
   if active( OMõMVS   ) then call Attach('OMõMVS   STOP')              00033822
   if active( OCõ      ) then call Attach('OCõ      STOP')              00033922
   if active( OCõCI    ) then call Attach('OCõCI    STOP')              00034022
   if active( O2õ      ) then call Attach('O2õ      STOP')              00034122
   if active( O2õCI    ) then call Attach('O2õCI    STOP')              00034222
   if active('ONB'     ) then call Attach('ONB      STOP')              00034322
   if active('OSA'     ) then call Attach('OSA      STOP')              00034422
   if active('OVA'     ) then call Attach('OVA      STOP')              00034522
   if active('BCSSAESP') then call Attach('BCSS     STOP . AESP')       00034622
   if active('BCSSAES1') then call Attach('BCSS     STOP . AES1')       00034722
   if active('BCSSAES2') then call Attach('BCSS     STOP . AES2')       00034822
   if active('BCSSAES3') then call Attach('BCSS     STOP . AES3')       00034922
   if active('BCSSAES4') then call Attach('BCSS     STOP . AES4')       00035022
   if active('BCSSAES5') then call Attach('BCSS     STOP . AES5')       00035122
   if active('BMCP'    ) then call Attach('BMCP     STOP')              00035222
   if active('RCMS'    ) then call Attach('RCMS     STOP')              00035322
   if active('SASSRV1' ) then call Attach('SASSRV   STOP . 1')          00035422
   if active('SASSRV2' ) then call Attach('SASSRV   STOP . 2')          00035522
   if active('SASSRV3' ) then call Attach('SASSRV   STOP . 3')          00035622
   if active( NMõ      ) then call Attach('NMõ      STOP')              00035722
   if active('NM'      ) then call Attach('NM       STOP')              00035822
   if active('NMSSI'   ) then call Attach('NMSSI    STOP')              00035922
   if active('MVSNFS'  ) then call Attach('MVSNFS   STOP')              00036022
   if active('IMWEBSRV') then call Attach('IMWEBSRV STOP')              00036122
   if active('CADS'    ) then call Attach('CADS     STOP')              00036222
   if active('CA11'    ) then call Attach('CA11     STOP')              00036322
   if active('CA7ICOM' ) then call Attach('CA7ICOM  STOP')              00036422
   if active('CA7'     ) then call Attach('CA7      STOP')              00036522
   if active('APPC'    ) then call Attach('APPC     STOP')              00036622
   if active('ASCH'    ) then call Attach('ASCH     STOP')              00036722
   if active('DLF'     ) then call Attach('DLF      STOP')              00036822
   if active('TCPIP'   ) then call Attach('TCPIP    STOP')              00036922
   if active('FTPQH'   ) then call Attach('FTPQH    STOP')              00037022
   if active('OSASF'   ) then call Attach('OSASF    STOP')              00037122
   if active('DSNAMSTR') then call Attach('DSNA     STOP')              00037222
   if active('DSNBMSTR') then call Attach('DSNB     STOP')              00037322
   if active('DSNCMSTR') then call Attach('DSNC     STOP')              00037422
   if active('RACF'    ) then call Attach('RACF     STOP')              00037522
   if active('RMFGAT'  ) then call Attach('RMF      STOP III')          00037622
   if active('RMF'     ) then call Attach('RMF      STOP')              00037722
   if active('OAM'     ) then call Attach('OAM      STOP')              00037822
   if active('ROSCOE'  ) then call Attach('ROSCOE   STOP')              00037922
   if active('TSO'     ) then call Attach('TSO      STOP')              00038022
   if active('NMP'     ) then call Attach('NMP      STOP')              00038122
   if active( NSPYõ    ) then call Attach('NSPYõ    STOP')              00038222
   if active('NSPY'    ) then call Attach('NSPY     STOP')              00038322
   if active('ELD'     ) then call Attach('ELD      STOP')              00038422
   if active('LLA'     ) then call Attach('LLA      STOP')              00038522
   if active('VLF'     ) then call Attach('VLF      STOP')              00038622
   if active( DFHSMõ   ) then call Attach('DFHSMõ   STOP')              00038722
   if active('DFHSM'   ) then call Attach('DFHSM    STOP')              00038822
   if active('AFPOVI'  ) then call Attach('AFPOVI   STOP')              00038922
   if active('EJES'    ) then call Attach('EJES     STOP')              00039022
   if active('EJESCAS' ) then call Attach('EJESCAS  STOP')              00039122
/* if active('NET'     ) then call Attach('NET      STOP')   */         00039223
   if active('EPWFFST' ) then call Attach('EPWFFST  STOP')              00039322
   if active( AFOPõ    ) then call Attach('AFOPõ    STOP')              00039422
   if active('AFOP'    ) then call Attach('AFOP     STOP')              00039522
   end                                                                  00039722
                                                                        00039822
exit                                                                    00039922
                                                                        00040022
                                                                        00040122
Attach:                                                                 00040222
                                                                        00040322
   parse arg Resource Activity                                          00040422
                                                                        00040522
   "TRAP ADD("Src.TrapId''right(value('id',id+1),8,'0')")",             00040624
    "TOD(*)",                                                           00040722
    "ACTION('EX "Resource" ''"space(Activity)"''')"                     00040822
                                                                        00040922
   return                                                               00041022
                                                                        00046920
/*%INCLUDE AO$ERROR */                                                  00047016
                                                                        00050004
