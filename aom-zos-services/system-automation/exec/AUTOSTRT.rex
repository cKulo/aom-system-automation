/* Rexx */                                                              00000101
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00000307
/*%Copyright All Rights Reserved.  */                                   00000401
                                                                        00000501
/*%INCLUDE AO$EXC */                                                    00000707
/*%INCLUDE AO$TRACE */                                                  00000810
/*%INCLUDE AO$ARG */                                                    00000907
                                                                        00001001
call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT'                               00001101
                                                                        00002001
S = MVSVAR('SYMDEF','S')                                                00029101
SYSN = MVSVAR('SYMDEF','SYSN')                                          00029201
AFOPõ    = "AFOP"S                                                      00029309
AFOPõM   = "AFOP"S"M"                                                   00029409
DFHSMõ   = "DFHSM"S                                                     00029509
NSPYõ    = "NSPY"S                                                      00029609
CMSõ     = "CMS"S                                                       00029709
OMõCSA   = "OM"S"CSA"                                                   00029809
OMõETE   = "OM"S"ETE"                                                   00029909
OMõRCOL  = "OM"S"RCOL"                                                  00030009
OMõHDI   = "OM"S"HDI"                                                   00030109
OMõEPZM  = "OM"S"EPZM"                                                  00030209
OMõMVS   = "OM"S"MVS"                                                   00030309
OCõ      = "OC"S                                                        00030409
OCõCI    = "OC"S"CI"                                                    00030509
O2õ      = "O2"S                                                        00030609
O2õCI    = "O2"S"CI"                                                    00030709
ONõ      = "ON"S                                                        00030809
OSõ      = "OS"S                                                        00030909
NMõ      = "NM"SYSN                                                     00031009
                                                                        00031101
select                                                                  00031201
   when aosid = "SY1" then do                                           00031301
      if ^active('CSUBSYS' ) then call CSUBSYS  'START'                 00031501
      if ^active( CMSõ     ) then call CMSõ     'START'                 00031609
      if ^active( OMõCSA   ) then call OMõCSA   'START'                 00031709
      if ^active( OMõETE   ) then call OMõETE   'START'                 00031809
      if ^active( OMõRCOL  ) then call OMõRCOL  'START'                 00031909
      if ^active( OMõHDI   ) then call OMõHDI   'START'                 00032009
      if ^active( OMõEPZM  ) then call OMõEPZM  'START'                 00032109
      if ^active( OMõMVS   ) then call OMõMVS   'START'                 00032209
      if ^active( OCõ      ) then call OCõ      'START'                 00032309
      if ^active( OCõCI    ) then call OCõCI    'START'                 00032409
      if ^active( O2õ      ) then call O2õ      'START'                 00032509
      if ^active( O2õCI    ) then call O2õCI    'START'                 00032609
      if ^active('OSA'     ) then call OSA      'START'                 00032804
      if ^active('BMCP'    ) then call BMCP     'START'                 00033501
      if ^active('RCMS'    ) then call RCMS     'START'                 00033601
      if ^active('BCSSAESP') then call BCSS     'START . AESP'          00033701
      if ^active( NMõ      ) then call NMõ      'START'                 00033809
      if ^active('NMSSI'   ) then call NMSSI    'START'                 00033901
      if ^active('CA11'    ) then call CA11     'START'                 00034201
      if ^active('CA7ICOM' ) then call CA7ICOM  'START'                 00034403
      if ^active('CADS'    ) then call CADS     'START'                 00034503
      if ^active('APPC'    ) then call APPC     'START'                 00034603
      if ^active('ASCH'    ) then call ASCH     'START'                 00034703
      if ^active('TCPIP'   ) then call TCPIP    'START'                 00034801
      if ^active('EJES'    ) then call EJES     'START'                 00035301
      if ^active('EJESCAS' ) then call EJESCAS  'START'                 00035401
      if ^active('RACF'    ) then call RACF     'START'                 00035501
      if ^active('RMFGAT'  ) then call RMF      'START III'             00035601
      if ^active('RMF'     ) then call RMF      'START'                 00035701
      if ^active('OAM'     ) then call OAM      'START'                 00035801
      if ^active('TSO'     ) then call TSO      'START'                 00036001
      if ^active( NSPYõ    ) then call NSPYõ    'START'                 00036209
      if ^active('ELD'     ) then call ELD      'START'                 00036401
      if ^active('LLA'     ) then call LLA      'START'                 00036501
      if ^active('VLF'     ) then call VLF      'START'                 00036601
      if ^active( DFHSMõ   ) then call DFHSMõ   'START'                 00036709
      if ^active('EPWFFST' ) then call EPWFFST  'START'                 00036901
      if ^active( AFOPõ    ) then call AFOPõ    'START'                 00037009
      if ^active('SASSRV1' ) then call SASSRV   'START . 1'             00037202
      if ^active('SASSRV2' ) then call SASSRV   'START . 2'             00037302
      if ^active('SASSRV3' ) then call SASSRV   'START . 3'             00037402
      end                                                               00037502
                                                                        00037602
   when aosid = "SY2" then do                                           00037702
      if ^active('LPDXWTR' ) then call LPDXWTR  'START'                 00037802
      if ^active('CSUBSYS' ) then call CSUBSYS  'START'                 00037902
      if ^active( CMSõ     ) then call CMSõ     'START'                 00038009
      if ^active( OMõCSA   ) then call OMõCSA   'START'                 00038109
      if ^active( OMõETE   ) then call OMõETE   'START'                 00038209
      if ^active( OMõRCOL  ) then call OMõRCOL  'START'                 00038309
      if ^active( OMõHDI   ) then call OMõHDI   'START'                 00038409
      if ^active( OMõEPZM  ) then call OMõEPZM  'START'                 00038509
      if ^active( OMõMVS   ) then call OMõMVS   'START'                 00038609
      if ^active( OCõ      ) then call OCõ      'START'                 00038709
      if ^active( OCõCI    ) then call OCõCI    'START'                 00038809
      if ^active( O2õ      ) then call O2õ      'START'                 00038909
      if ^active( O2õCI    ) then call O2õCI    'START'                 00039009
      if ^active( ONõ      ) then call ONõ      'START'                 00039109
      if ^active( OSõ      ) then call OSõ      'START'                 00039209
      if ^active('BMCP'    ) then call BMCP     'START'                 00039601
      if ^active('RCMS'    ) then call RCMS     'START'                 00039701
      if ^active('BCSSAESP') then call BCSS     'START . AESP'          00039801
      if ^active( NMõ      ) then call NMõ      'START'                 00039909
      if ^active('NMSSI'   ) then call NMSSI    'START'                 00040001
      if ^active('CA11'    ) then call CA11     'START'                 00040301
      if ^active('CA7ICOM' ) then call CA7ICOM  'START'                 00040401
      if ^active('APPC'    ) then call APPC     'START'                 00040501
      if ^active('ASCH'    ) then call ASCH     'START'                 00040601
      if ^active('DLF'     ) then call DLF      'START'                 00040701
      if ^active('TCPIP'   ) then call TCPIP    'START'                 00040801
      if ^active('FTPQH'   ) then call FTPQH    'START'                 00040901
      if ^active('EJES'    ) then call EJES     'START'                 00041401
      if ^active('EJESCAS' ) then call EJESCAS  'START'                 00041501
      if ^active('RACF'    ) then call RACF     'START'                 00041601
      if ^active('RMFGAT'  ) then call RMF      'START III'             00041701
      if ^active('RMF'     ) then call RMF      'START'                 00041801
      if ^active('OAM'     ) then call OAM      'START'                 00041901
      if ^active('ROSCOE'  ) then call ROSCOE   'START'                 00042001
      if ^active('TSO'     ) then call TSO      'START'                 00042101
      if ^active('NMP'     ) then call NMP      'START'                 00042201
      if ^active( NSPYõ    ) then call NSPYõ    'START'                 00042309
      if ^active('ELD'     ) then call ELD      'START'                 00042501
      if ^active('LLA'     ) then call LLA      'START'                 00042601
      if ^active('VLF'     ) then call VLF      'START'                 00042701
      if ^active( DFHSMõ   ) then call DFHSMõ   'START'                 00042809
      if ^active('AFPOVI'  ) then call AFPOVI   'START'                 00042901
      if ^active('EPWFFST' ) then call EPWFFST  'START'                 00043001
      if ^active( AFOPõ    ) then call AFOPõ    'START'                 00043109
      end                                                               00043301
                                                                        00043401
   when aosid = "SY3" then do                                           00043501
      if ^active('LPDXWTR' ) then call LPDXWTR  'START'                 00043601
      if ^active('CSUBSYS' ) then call CSUBSYS  'START'                 00043701
      if ^active( CMSõ     ) then call CMSõ     'START'                 00043809
      if ^active( OMõCSA   ) then call OMõCSA   'START'                 00043909
      if ^active( OMõETE   ) then call OMõETE   'START'                 00044009
      if ^active( OMõRCOL  ) then call OMõRCOL  'START'                 00044109
      if ^active( OMõHDI   ) then call OMõHDI   'START'                 00044209
      if ^active( OMõEPZM  ) then call OMõEPZM  'START'                 00044309
      if ^active( OMõMVS   ) then call OMõMVS   'START'                 00044409
      if ^active( OCõ      ) then call OCõ      'START'                 00044509
      if ^active( OCõCI    ) then call OCõCI    'START'                 00044609
      if ^active( O2õ      ) then call O2õ      'START'                 00044709
      if ^active( O2õCI    ) then call O2õCI    'START'                 00044809
      if ^active( ONõ      ) then call ONõ      'START'                 00044909
      if ^active( OSõ      ) then call OSõ      'START'                 00045009
      if ^active('BMCP'    ) then call BMCP     'START'                 00045701
      if ^active('RCMS'    ) then call RCMS     'START'                 00045801
      if ^active('BCSSAESP') then call BCSS     'START . AESP'          00045901
      if ^active( NMõ      ) then call NMõ      'START'                 00046009
      if ^active('NMSSI'   ) then call NMSSI    'START'                 00046101
      if ^active('CA11'    ) then call CA11     'START'                 00046401
      if ^active('CA7ICOM' ) then call CA7ICOM  'START'                 00046501
      if ^active('APPC'    ) then call APPC     'START'                 00046601
      if ^active('ASCH'    ) then call ASCH     'START'                 00046701
      if ^active('DLF'     ) then call DLF      'START'                 00046801
      if ^active('TCPIP'   ) then call TCPIP    'START'                 00046901
      if ^active('OSASF'   ) then call OSASF    'START'                 00047101
      if ^active('EJES'    ) then call EJES     'START'                 00047501
      if ^active('EJESCAS' ) then call EJESCAS  'START'                 00047601
      if ^active('RACF'    ) then call RACF     'START'                 00047701
      if ^active('RMFGAT'  ) then call RMF      'START III'             00047801
      if ^active('RMF'     ) then call RMF      'START'                 00047901
      if ^active('OAM'     ) then call OAM      'START'                 00048001
      if ^active('TSO'     ) then call TSO      'START'                 00048201
      if ^active('ELD'     ) then call ELD      'START'                 00048601
      if ^active('LLA'     ) then call LLA      'START'                 00048701
      if ^active('VLF'     ) then call VLF      'START'                 00048801
      if ^active( DFHSMõ   ) then call DFHSMõ   'START'                 00048909
      if ^active('EPWFFST' ) then call EPWFFST  'START'                 00049101
      if ^active( AFOPõ    ) then call AFOPõ    'START'                 00049209
      end                                                               00049401
                                                                        00049501
   otherwise                                                            00049601
   end                                                                  00049701
                                                                        00049801
exit                                                                    00049901
                                                                        00050001
/*%INCLUDE AO$ERROR */                                                  00051007
                                                                        00060001
