/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.24  2007.12.13   14:53:08.466049 */             00003123
/*                                                                      00004000
                                                                        00004100
   EXEC used to manage WLM Resources                                    00004200
                                                                        00004300
                                                                        00004600
   Description:                                                         00004700
                                                                        00004800
*/                                                                      00004900
/*%INCLUDE AO$EXC */                                                    00005000
/*%INCLUDE AO$TRACE */                                                  00006000
/*%INCLUDE AO$ARG */                                                    00007000
                                                                        00008000
Parse Upper Var Arg arg1 arg2 .                                         00009011
                                                                        00009100
If arg2 = '.' Then arg2 = ''                                            00009211
activity = space(arg1 arg2)                                             00009311
                                                                        00009400
Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOREPID', 'AOJNAME'                  00009522
Call SYSVGET 'AOSYSID'                                                  00009611
                                                                        00009711
If AOTTYPE = 'WTO' Then Do                                              00009818
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid mid2 .           00009922
                         Else Parse Var AOTEXT msgid mid2 .             00010022
   If match(AOJNAME,'CADS*') Then msgid = mid2                          00010223
   Select                                                               00011011
      When msgid = 'DSN9022I' Then Call DB2StartCompleted               00012011
      When msgid = 'DSNY002I' Then Call DB2Stopping                     00013011
      When msgid = 'IWM039I'  Then Call ChangedWLMResourceState         00014011
      When msgid = 'IWM001I'  Then Call ActivateWLMPolicy               00015011
      When msgid = 'ARC0008I' Then Call DFSMShsmStarted                 00016020
      When msgid = 'ARC0016I' Then Call DFSMShsmStopping                00017020
      When msgid = 'DC013005' Then Call CADSStarting AOJNAME            00018023
      When msgid = 'DC980011' Then Call CADSStopping AOJNAME            00019023
      Otherwise                                                         00020411
      End                                                               00020511
   End                                                                  00020611
                                                                        00020700
If AOTTYPE = 'CMD',                                                     00020818
 ! AOTTYPE = 'TOD' Then Do                                              00020918
   Select                                                               00021011
      When activity = 'INIT' Then Do                                    00022011
         CPCNAME = MVSVAR('SYMDEF','CPCNAME')                           00022111
         SYSNAME = MVSVAR('SYMDEF','SYSNAME')                           00022311
                                                                        00022411
         Call SetWLMResourceState CPCNAME 'ON'                          00022511
         Call SetWLMResourceState SYSNAME 'ON'                          00022611
         Call SetWLMResourceState 'BATCH' 'ON'                          00022711
         Call SetWLMResourceState 'DFHSM',                              00023020
            word('OFF ON', active('DFHSM')+1)                           00023120
         Call SetWLMResourceState 'CADS',                               00023222
            word('OFF ON', active('CADS')+1)                            00023322
         Call SetWLMResourceState 'CADSI1',                             00023423
            word('OFF ON', active('CADSI1')+1)                          00023523
         Call SetWLMResourceState 'CADSI2',                             00023623
            word('OFF ON', active('CADSI2')+1)                          00023723
         Call SetWLMResourceState 'DSNA',                               00023823
            word('OFF ON', active('DSNAMSTR')+1)                        00023923
         Call SetWLMResourceState 'DSNB',                               00024023
            word('OFF ON', active('DSNBMSTR')+1)                        00024123
         Call SetWLMResourceState 'DSNC',                               00024223
            word('OFF ON', active('DSNCMSTR')+1)                        00024323
         Call SetWLMResourceState 'DSND',                               00024423
            word('OFF ON', active('DSNDMSTR')+1)                        00024523
         Call SetWLMResourceState 'DB1T',                               00024623
            word('OFF ON', active('DB1TMSTR')+1)                        00024723
         Call SetWLMResourceState 'DB2T',                               00024823
            word('OFF ON', active('DB2TMSTR')+1)                        00024923
         Call SetWLMResourceState 'DSNT',                               00025023
            word('OFF ON', max(active('DB1TMSTR'),active('DB2TMSTR'))+1)00025123
         Call SetWLMResourceState 'R3P1',                               00025223
            word('OFF ON', active('R3P1MSTR')+1)                        00025323
         Call SetWLMResourceState 'R3T1',                               00025423
            word('OFF ON', active('R3T1MSTR')+1)                        00025523
         Call SetWLMResourceState 'R3X1',                               00025623
            word('OFF ON', active('R3X1MSTR')+1)                        00025723
         Call SetWLMResourceState 'R3Y1',                               00025823
            word('OFF ON', active('R3Y1MSTR')+1)                        00025923
                                                                        00026023
         Select                                                         00026123
            When AOSYSID = "SY1" Then Do                                00026223
               Call SetWLMResourceState 'PRODUCTION' 'ON'               00026323
               Call SetWLMResourceState 'DEVELOPMENT' 'ON'              00026423
               End                                                      00026523
            When AOSYSID = "SY2" Then Do                                00026623
               Call SetWLMResourceState 'P1' 'ON'                       00026723
               Call SetWLMResourceState 'P2' 'ON'                       00026823
               Call SetWLMResourceState 'P3' 'ON'                       00026923
               Call SetWLMResourceState 'P4' 'ON'                       00027023
               Call SetWLMResourceState 'P5' 'ON'                       00027123
               Call SetWLMResourceState 'P8' 'ON'                       00027223
               Call SetWLMResourceState 'P9' 'ON'                       00027323
               Call SetWLMResourceState 'P10' 'ON'                      00027423
               Call SetWLMResourceState 'P11' 'ON'                      00027523
               Call SetWLMResourceState 'PRODUCTION' 'ON'               00027623
               Call SetWLMResourceState 'DEVELOPMENT' 'ON'              00027723
               End                                                      00027823
            When AOSYSID = "SY3" Then Do                                00027923
               Call SetWLMResourceState 'TEST' 'ON'                     00028023
               End                                                      00028123
            When AOSYSID = "SY4" Then Do                                00028223
               End                                                      00028323
            When AOSYSID = "SY5" Then Do                                00028423
               End                                                      00028523
            Otherwise                                                   00028623
            End                                                         00028723
                                                                        00028823
         End                                                            00028923
                                                                        00029023
      When activity = 'START' Then Do                                   00029123
         "TRAP DEL("Src.TrapId"*)"                                      00029223
                                                                        00029323
/*                                                                      00029423
    DSN9022I -DSNB DSNYASCP 'START DB2' NORMAL COMPLETION               00029523
*/                                                                      00029623
         "TRAP ADD("Src.TrapId"DSN9022I)",                              00029723
          "WTO('DSN9022I * ''START DB2'' *')",                          00029823
          "ACTION('EX "Src.Exec"')",                                    00029923
          "LOG",                                                        00030023
          "ENABLE"                                                      00030123
                                                                        00031000
/*                                                                      00031100
    DSNY002I -DSNC SUBSYSTEM STOPPING                                   00031200
*/                                                                      00031300
         "TRAP ADD("Src.TrapId"DSNY002I)",                              00031416
          "WTO('DSNY002I *')",                                          00031500
          "ACTION('EX "Src.Exec"')",                                    00031600
          "LOG",                                                        00031700
          "ENABLE"                                                      00031800
                                                                        00031906
/*                                                                      00032006
    IWM001I WORKLOAD MANAGEMENT POLICY STANDARD NOW IN EFFECT           00032107
*/                                                                      00032206
         "TRAP ADD("Src.TrapId"IWM001I)",                               00032316
          "WTO('IWM001I *')",                                           00032407
          "ACTION('EX "Src.Exec"')",                                    00032506
          "LOG",                                                        00032606
          "ENABLE"                                                      00032706
                                                                        00032806
/*                                                                      00032907
    IWM039I RESOURCE DSNA_MAINT IS NOW IN THE OFF STATE                 00033007
*/                                                                      00033107
         "TRAP ADD("Src.TrapId"IWM039I)",                               00033216
          "WTO('IWM039I *')",                                           00033307
          "ACTION('EX "Src.Exec"')",                                    00033407
          "LOG",                                                        00033507
          "ENABLE"                                                      00033607
                                                                        00033707
/*                                                                      00033820
    ARC0008I DFSMSHSM INITIALIZATION SUCCESSFUL                         00033920
*/                                                                      00034320
         "TRAP ADD("Src.TrapId"ARC0008I)",                              00034421
          "WTO('ARC0008I *')",                                          00034521
          "ACTION('EX "Src.Exec"')",                                    00034620
          "LOG",                                                        00034720
          "ENABLE"                                                      00034820
                                                                        00034920
/*                                                                      00035020
    ARC0016I DFSMSHSM SHUTDOWN HAS BEEN REQUESTED                       00035220
*/                                                                      00035420
         "TRAP ADD("Src.TrapId"ARC0016I)",                              00035521
          "WTO('ARC0016I *')",                                          00035621
          "ACTION('EX "Src.Exec"')",                                    00035720
          "LOG",                                                        00035820
          "ENABLE"                                                      00035920
                                                                        00036020
/*                                                                      00037022
    DS51 DC013005 V1 to IDMS-CV/DC INITIALIZATION COMPLETE              00037122
*/                                                                      00037222
         "TRAP ADD("Src.TrapId"DC013005)",                              00037322
          "WTO('* DC013005 *')",                                        00037422
          "JOBNAME(CADS*) JOBTYPE(STC)",                                00037523
          "ACTION('EX "Src.Exec"')",                                    00037622
          "LOG",                                                        00037722
          "ENABLE"                                                      00037822
                                                                        00037922
/*                                                                      00038022
    DS51 DC980011 V1 STOPCADS - CA-DISPATCH SHUTDOWN TASK INITIATED     00038122
*/                                                                      00038222
         "TRAP ADD("Src.TrapId"DC980011)",                              00038322
          "WTO('* DC980011 *')",                                        00038422
          "JOBNAME(CADS*) JOBTYPE(STC)",                                00038523
          "ACTION('EX "Src.Exec"')",                                    00038622
          "LOG",                                                        00038722
          "ENABLE"                                                      00038822
                                                                        00038922
         Call GetWLMResources                                           00039022
                                                                        00039122
         End                                                            00039222
                                                                        00039322
      When activity = 'STOP' Then Do                                    00039422
         "TRAP DEL("Src.TrapId"*)"                                      00039522
         End                                                            00039622
                                                                        00039722
      Otherwise                                                         00039822
      End                                                               00039922
   End                                                                  00040022
                                                                        00040122
Return                                                                  00040222
                                                                        00040322
                                                                        00040422
ActivateWLMPolicy: Procedure Expose AOSYSID                             00040522
                                                                        00040622
   Call GetWLMResources                                                 00040722
   Return                                                               00040822
                                                                        00040922
                                                                        00041022
GetWLMResources: Procedure Expose AOSYSID                               00041122
                                                                        00041222
   RC = SHARVDEL("SYSTEM","AOM.WLM.")                                   00041322
                                                                        00041422
   RC = REDIRECT("line.", "*")                                          00041522
   "OPER 'D WLM,RESOURCE=*,SYSTEM="AOSYSID"' RESP"                      00041622
/*                                                                      00041722
   D WLM,RESOURCE=*,SYSTEM=SY1                                          00041822
   IWM038I  10.05.17  WLM DISPLAY 803                                   00041922
     RESOURCE:     DSNA                                                 00042022
      DESCRIPTION: DB2 Subsystem                                        00042122
      SYSTEM   STATE                                                    00042222
      SY1      RESET                                                    00042322
                                                                        00042422
     RESOURCE:     DSNA_MAINT                                           00042522
      DESCRIPTION: DB2 in Maintenance Mode                              00042622
      SYSTEM   STATE                                                    00042722
      SY1      RESET                                                    00042822
*/                                                                      00042922
   i = 0                                                                00043022
   Do l = 3 to line.0 by 5                                              00043122
      d = l+1                                                           00043222
      s = l+3                                                           00043322
      Parse Var line.l 'RESOURCE:     ' resname .                       00043422
      Parse Var line.d  'DESCRIPTION: ' resdesc                         00043522
      Parse Var line.s resys restate                                    00043622
      i = i+1                                                           00043722
      AOM.WLM.Resource.resname.Index = i                                00043822
      AOM.WLM.Resource.i.Name = resname                                 00043922
      AOM.WLM.Resource.i.Description = resdesc                          00044022
      AOM.WLM.Resource.i.resys.State = restate                          00044122
      End                                                               00044222
   AOM.WLM.Resource.0 = i                                               00044322
   RC = SHARVPUT("SYSTEM","AOM.WLM.")                                   00044422
                                                                        00044522
   Return                                                               00044622
                                                                        00044722
                                                                        00044822
ChangedWLMResourceState: Procedure Expose AOSYSID AOTEXT                00044922
                                                                        00045022
/*                                                                      00045122
   IWM039I RESOURCE ...... IS NOW IN THE OFF STATE                      00045222
*/                                                                      00045322
   Parse Var AOTEXT . 'RESOURCE ' resname ' IS NOW IN THE ' restate .   00045422
                                                                        00045522
   RC = SHARVGET("SYSTEM","AOM.WLM.")                                   00045622
                                                                        00045722
   i = AOM.WLM.Resource.resname.Index                                   00045822
   AOM.WLM.Resource.i.AOSYSID.State = restate                           00045922
                                                                        00046022
   RC = SHARVPUT("SYSTEM", "AOM.WLM.Resource."i"."AOSYSID".State")      00046122
                                                                        00046222
   Return                                                               00046322
                                                                        00046422
                                                                        00046522
SetWLMResourceState: Procedure                                          00046622
                                                                        00046722
                                                                        00046822
   Parse Upper Arg ResourceName ResourceState                           00046922
                                                                        00047022
   "OPER 'F WLM.WLM,RESOURCE="ResourceName","ResourceState"'"           00047122
                                                                        00047222
   Return                                                               00047322
                                                                        00047422
                                                                        00047522
DB2StartCompleted: Procedure                                            00047622
                                                                        00047722
/*                                                                      00047822
     DSN9022I -DSNB DSNYASCP 'START DB2' NORMAL COMPLETION              00047922
*/                                                                      00048022
                                                                        00048122
   Call GLBVGET 'AOTEXT'                                                00048222
   Parse Var AOTEXT . '-' SSID .                                        00048322
                                                                        00048422
   Call SetWLMResourceState SSID 'ON'                                   00048522
   Return                                                               00048622
                                                                        00048722
                                                                        00048822
DB2Stopping: Procedure                                                  00048922
                                                                        00049022
/*                                                                      00049122
    DSNY002I -DSNC SUBSYSTEM STOPPING                                   00049222
*/                                                                      00049322
                                                                        00049422
   Call GLBVGET 'AOTEXT'                                                00049522
   Parse Var AOTEXT . '-' SSID .                                        00049622
                                                                        00049722
   Call SetWLMResourceState SSID 'OFF'                                  00049822
   Return                                                               00049922
                                                                        00050022
                                                                        00050122
DFSMShsmStarted: Procedure                                              00050222
                                                                        00051020
   Call SetWLMResourceState 'DFHSM' 'ON'                                00051820
   Return                                                               00051920
                                                                        00052020
                                                                        00052120
DFSMShsmStopping: Procedure                                             00052220
                                                                        00052320
   Call SetWLMResourceState 'DFHSM' 'OFF'                               00052420
   Return                                                               00052520
                                                                        00052620
                                                                        00052720
CADSStarting: Procedure                                                 00052822
                                                                        00052922
   Call SetWLMResourceState arg(1) 'ON'                                 00053023
   Return                                                               00053122
                                                                        00053222
                                                                        00053322
CADSStopping: Procedure                                                 00053422
                                                                        00053522
   Call SetWLMResourceState arg(1) 'OFF'                                00053623
   Return                                                               00053722
                                                                        00053822
                                                                        00053922
/*%INCLUDE AO$ERROR */                                                  00054022
                                                                        00055022
