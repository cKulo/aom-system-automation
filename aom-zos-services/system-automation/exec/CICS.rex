/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
/*%Copyright Version 01.46  2008.11.04   10:14:31.484524 */             00031045
/*                                                                      00040019
<help>                                                                  00041019
                                                                        00042019
CICS                                                                    00042123
                                                                        00042223
Introduction                                                            00042323
                                                                        00042423
   CICS (Customer Information Control System) is a general-purpose      00042523
   data-communication software system that provides:                    00042623
                                                                        00042723
   +  Control of concurrently running applications serving              00042823
      many online users.                                                00042923
   +  The functions required by your application programs               00043023
      for communicating with remote and local terminals and             00043123
      subsystems.                                                       00043223
   +  Control of files and databases, with the various IBM data         00043423
      access methods and database products that are available (the      00043523
      CICS General Information contains a list of IBM programs          00043623
      that you can use with CICS)                                       00043723
   +  The ability to communicate with other CICS systems and            00043923
      database systems, either in the same computer or in               00044023
      connected computer systems.                                       00044123
                                                                        00044223
Activities and Qualifiers                                               00044323
                                                                        00044423
   AOM EX CICS 'activity qualifier cicsid'                              00044519
                                                                        00044619
   Required Parameter:                                                  00044719
                                                                        00044819
      activity     requested activity                                   00044919
      qualifier    enter a dot(.) if no qualifier is needed             00045019
      cicsid       CICS Id (e.g. T2, or CICST2, or TCICS2)              00045123
                                                                        00045219
   START                                                                00047023
   START    [ COLD | BACKOUT | SUCCESS | FAILURE ]                      00047132
   CHECK                                                                00048023
   F        .                                                           00049045
   STOP                                                                 00049523
   STOP     [ IMMEDIATE | CANCEL | SUCCESS | FAILURE ]                  00049623
                                                                        00049719
                                                                        00049823
 mfg Kulovits/ITSOC                                                     00049936
                                                                        00050023
</help>                                                                 00050123
                                                                        00050224
D XCF,GROUP,DFHIR000,ALL                                                00050324
IXC333I  08.30.39  DISPLAY XCF 454                                      00050424
   INFORMATION FOR GROUP DFHIR000                                       00050524
   MEMBER NAME:        SYSTEM:     JOB ID:    STATUS:                   00050624
   CICSE5              SY1         ECICS5     ACTIVE                    00050724
   CICSE9              SY1         ECICS9     ACTIVE                    00050824
   CICSP1              SY2         PCICS1     ACTIVE                    00050924
   CICSP10             SY2         PCICS10    ACTIVE                    00051024
   CICSP11             SY2         PCICS11    ACTIVE                    00051124
   CICSP2              SY2         PCICS2     ACTIVE                    00051224
   CICSP3              SY2         PCICS3     ACTIVE                    00051324
   CICSP4              SY2         PCICS4     ACTIVE                    00051424
   CICSP5              SY2         PCICS5     ACTIVE                    00051524
   CICSP9              SY2         PCICS9     ACTIVE                    00051624
   CICST1              SY1         TCICS1     ACTIVE                    00051724
   CICST10             SY1         TCICS10    ACTIVE                    00051824
   CICST2              SY1         TCICS2     ACTIVE                    00051924
   CICST3              SY1         TCICS3     ACTIVE                    00052024
   CICST5              SY1         TCICS5     ACTIVE                    00052124
   CICST9              SY1         TCICS9     ACTIVE                    00052224
                                                                        00052324
TODO:                                                                   00052440
                                                                        00052540
  õ73 DFHSI1538D CICST4 Install GRPLIST Errors. Is startup to be        00052640
                 continued - Enter GO or CANCEL.                        00052740
     +DFHSI1572 CICST4 Unable to OPEN VTAM ACB - RC=00000008, ACB       00052840
      Code=56.                                                          00052940
                                                                        00053040
*/                                                                      00053140
/*%INCLUDE AO$EXC */                                                    00054001
/*%INCLUDE AO$TRACE */                                                  00060001
/*%INCLUDE AO$ARG */                                                    00070001
                                                                        00080001
Parse Upper Var Arg arg1 arg2 arg3 arg4                                 00081002
                                                                        00082000
If arg2 = '.' Then arg2 = ''                                            00083002
activity = space(arg1 arg2)                                             00084002
                                                                        00085000
If arg3 = '' Then Do                                                    00085117
   Queue '++' Src.Exec 'Missing CICS System Name'                       00085219
   Return                                                               00085317
   End                                                                  00085417
                                                                        00085517
/*                                                                      00086223
   Remove the string "CICS" from the supplied CICS APPLID               00086323
   e.g.     TCICS2 --> T2                                               00086423
            CICST2 --> T2                                               00086523
*/                                                                      00086623
Src.Resource = arg3                                                     00086731
                                                                        00086831
i = pos('CICS',arg3)                                                    00086923
If i > 0 Then CICSId = delstr(arg3,i,4)                                 00087023
         Else CICSId = arg3                                             00087123
                                                                        00087223
RC = SHARVGET("SYSTEM",value("AOM.CICS."CICSId"."))                     00087323
                                                                        00088023
ModifyId = jobstep(AOM.CICS.CICSId.JobName)                             00090020
ApplId = jobstep(AOM.CICS.CICSId.ApplId)                                00091039
                                                                        00100007
Call SYSVGET 'AOSYSID'                                                  00170002
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        00180009
                                                                        00182001
If aottype = 'WTO' Then Do                                              00183002
                                                                        00184001
   /* Wait max 30 seconds for exclusive REXX Exec enqueue */            00185001
   RC = enqueue('AFOPER',Src.Exec!!CICSId,'STEP','EXCL','WAIT',30)      00186011
   If RC = 100 Then Do                                                  00186111
      Queue '++' Src.Exec 'Enqueue timout expired, exec terminating'    00186219
      Exit                                                              00187011
      End                                                               00188011
                                                                        00188111
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00189002
                         Else Parse Var AOTEXT msgid .                  00190002
   If left(msgid,1) = '+' Then msgid = substr(msgid,2)                  00191002
   Select                                                               00200002
/*    When msgid = 'DFH....' Then Call */                               00210011
      When msgid = 'DFHSI1536D' Then Call NotifyDefinitionError         00220002
      When msgid = 'DFHSI1580D' Then Call PLTProgramAbended             00221041
      When msgid = 'DFHSI1572'  Then Call ActivateAppl                  00230025
      When msgid = 'DFHSI1579D' Then Call ProgramNotFound               00230125
      When msgid = 'DFHTM1781'  Then Call SetVtam 'IMMCLOSE'            00230225
      When msgid = 'DFHZC2352'  Then Call StopAPPC62                    00230337
      When msgid = 'OC0806:'    Then Call MonitorNotActive              00240013
      Otherwise                                                         00310002
      End                                                               00320002
   End                                                                  00330002
                                                                        00340001
If aottype = 'CMD',                                                     00350002
 ! aottype = 'TOD' Then Do                                              00360002
                                                                        00361001
   Select                                                               00370002
/*%INCLUDE AO$HELP */                                                   00380019
      When activity = 'START',                                          00390332
         ! activity = 'START COLD' Then Do                              00390432
         "TRAP DEL("Src.TrapId!!CICSId"*)"                              00390613
         AOM.CICS.CICSId.AOSYSID.Status = 'STARTING'                    00390719
         RC = SHARVPUT("SYSTEM","AOM.CICS."CICSId".")                   00390819
/*                                                                      00742901
   õ31 DFHSI1536D CICST4 GRPLIST AUATERM  does not exist.               00743001
       Enter alternative name, GO or CANCEL.                            00743101
*/                                                                      00743201
         "TRAP ADD("Src.TrapId!!CICSId"DFHSI1536D)",                    00743317
          "WTO('## DFHSI1536D *')",                                     00743401
          "ACTION('EX "Src.Exec" ''. . "CICSId"''')",                   00743501
          "JOBTYPE("AOM.CICS.CICSId.JobType")",                         00743701
          "JOBNAME("AOM.CICS.CICSId.JobName")",                         00743920
          "LOG",                                                        00744001
          "ENABLE"                                                      00744101
                                                                        00744201
/*                                                                      00744301
   õ32 DFHSI1579D CICST4 Module DFHSIPLT - PLT program LPD9120          00744401
       not found. Reply GO or CANCEL.                                   00744501
*/                                                                      00744601
         "TRAP ADD("Src.TrapId!!CICSId"DFHSI1579D)",                    00744717
          "WTO('## DFHSI1579D *')",                                     00744801
          "ACTION('EX "Src.Exec" ''. . "CICSId"''')",                   00744901
          "JOBTYPE("AOM.CICS.CICSId.JobType")",                         00745001
          "JOBNAME("AOM.CICS.CICSId.JobName")",                         00745120
          "LOG",                                                        00745301
          "ENABLE"                                                      00745401
                                                                        00745501
/*                                                                      00745642
   õ36 DFHSI1580D CICST5 PLT program D20B00 has abended, code HTTP.     00745742
   Reply GO or CANCEL.                                                  00745842
*/                                                                      00745942
         "TRAP ADD("Src.TrapId!!CICSId"DFHSI1580D)",                    00746042
          "WTO('## DFHSI1580D *')",                                     00746142
          "ACTION('EX "Src.Exec" ''. . "CICSId"''')",                   00746242
          "JOBTYPE("AOM.CICS.CICSId.JobType")",                         00746342
          "JOBNAME("AOM.CICS.CICSId.JobName")",                         00746442
          "LOG",                                                        00746542
          "ENABLE"                                                      00746642
                                                                        00746742
/*                                                                      00746842
   +DFHSI1592 CICST4 CICS applid not (yet) active to VTAM.              00746942
   +DFHSI1572 CICST4 Unable to OPEN VTAM ACB - RC=00000008, ACB Code=5A.00747042
*/                                                                      00747142
         "TRAP ADD("Src.TrapId!!CICSId"DFHSI1572)",                     00747242
          "WTO('+DFHSI1572 *')",                                        00747342
          "ACTION('EX "Src.Exec" ''. . "CICSId"''')",                   00747442
          "JOBTYPE("AOM.CICS.CICSId.JobType")",                         00747542
          "JOBNAME("AOM.CICS.CICSId.JobName")",                         00747642
          "LOG",                                                        00747742
          "ENABLE"                                                      00747842
                                                                        00747942
/*                                                                      00748042
   õ33 OC0806: XMCR OCCIREQ SPECIFIED IN STARTUP JCL BUT                00748142
       RKC2XM00 NOT ACTIVE. REPLY ABEND, IGNORE OR RETRY                00748242
*/                                                                      00748342
         "TRAP ADD("Src.TrapId!!CICSId"OC0806)",                        00748442
          "WTO('## OC0806: *')",                                        00748542
          "ACTION('EX "Src.Exec" ''. . "CICSId"''')",                   00748642
          "JOBTYPE("AOM.CICS.CICSId.JobType")",                         00748742
          "JOBNAME("AOM.CICS.CICSId.JobName")",                         00748842
          "LOG",                                                        00748942
          "ENABLE"                                                      00749042
                                                                        00749142
/*                                                                      00749242
õ95 DFHJC4583 CICST4   SYSTEM LOG SECONDARY DATA SET (DFHJ01B) READY TO 00749342
BE COPIED. REPLY 'Y01B' WHEN COPIED.                                    00749442
                                                                        00749542
õ96 DFHJC4583 CICST4   SYSTEM LOG EMERGENCY DATA SET (DFHJ01X) READY TO 00749642
BE COPIED. REPLY 'Y01X' WHEN COPIED.                                    00749742
                                                                        00749842
+DFHSI1519I CICST4 The interregion communication session was            00749942
successfully started.                                                   00750042
*/                                                                      00760042
         If activity = 'START COLD' Then Start = 'COLD'                 00810032
                                    Else Start = 'AUTO'                 00810132
         "OPER 'S "AOM.CICS.CICSId.JobName",START="START"'"             00810232
         End                                                            00810332
                                                                        00810432
      When activity = 'START BACKOUT' Then Do                           00810532
         RC = SHARVGET("SYSTEM","AOM.CICS."CICSId".")                   00811019
         If AOM.CICS.CICSId.AOSYSID.Status = 'STOPPING' Then Do         00812019
            "WAIT WTO('+DFHFC5742I * File backout complete.*',",        00812219
                     "'+DFHFC0101I * File Control init* has ended.*',", 00812319
                     "'+DFHSI1517 * Control is being given to CICS.')", 00812419
                 "JOBNAME("AOM.CICS.CICSId.JobName")",                  00812520
                 "JOBTYPE("AOM.CICS.CICSId.JobType")",                  00812619
                 "SECONDS(300)",                                        00812719
                 "AFTER('OPER ''S "AOM.CICS.CICSId.JobName"''')"        00812820
            RC=GLBVGET('AOCASE')                                        00812919
            Select                                                      00813019
               When AOCASE = 11 Then Do                                 00813119
                  Msg = 'CICS System' CICSId ' START BACKOUT timed out' 00813220
                  RC = aom$sms('ONCALL-MVS' Msg)                        00813329
                  End                                                   00813420
               Otherwise Do                                             00813619
                  "TRAP ADD("Src.TrapId!!CICSId"DFHTM1781)",            00813720
                   "WTO('+DFHTM1781*')",                                00813820
                   "ACTION('EX "Src.Exec" ''. . "CICSId"''')",          00813920
                   "JOBTYPE("AOM.CICS.CICSId.JobType")",                00814020
                   "JOBNAME("AOM.CICS.CICSId.JobName")",                00814120
                   "LOG",                                               00814320
                   "ENABLE"                                             00814420
                                                                        00814520
                  RC = REDIRECT("line.", "*")                           00814620
                  "OPER 'F "ModifyId",CEMT PERFORM SHUTDOWN' RESP"      00814720
                  Do j = 1 to line.0 by 1                               00814820
                     Queue line.j                                       00814920
                     End                                                00815020
                  End                                                   00815119
               End                                                      00815219
            End                                                         00815319
         Else Do                                                        00815420
            Queue '++ CICS System' CICSId ' START BACKOUT ignored !!'   00816020
            End                                                         00817020
         End                                                            01150002
                                                                        01170001
      When activity = 'START SUCCESS' Then Do                           01170118
         "TRAP DEL("Src.TrapId!!CICSId"*)"                              01170218
         AOM.CICS.CICSId.AOSYSID.Status = 'STARTED'                     01170319
         RC = SHARVPUT("SYSTEM","AOM.CICS."CICSId".")                   01170419
         End                                                            01170518
                                                                        01170620
      When activity = 'START FAILURE' Then Do                           01170720
         AOM.CICS.CICSId.AOSYSID.Status = 'FAILED'                      01170820
         RC = SHARVPUT("SYSTEM","AOM.CICS."CICSId".")                   01170920
         End                                                            01171020
                                                                        01171118
      When activity = 'F' Then Do                                       01177007
         "OPER 'F "ModifyId","arg4"' RESP"                              01178034
         End                                                            01179007
                                                                        01179107
      When activity = 'STOP' Then Do                                    01180002
         "TRAP DEL("Src.TrapId!!CICSId"*)"                              01230013
         AOM.CICS.CICSId.AOSYSID.Status = 'STOPPING'                    01240019
         RC = SHARVPUT("SYSTEM","AOM.CICS."CICSId".")                   01250019
                                                                        01260001
/*                                                                      01261002
   +DFHTM1781 CICST4 CICS shutdown cannot complete because some         01270002
              non-system user tasks have not terminated.                01280002
         "TRAP ADD("Src.TrapId!!CICSId"DFHTM1781)",                     01310013
          "WTO('+DFHTM1781*')",                                         01320013
          "ACTION('EX "Src.Exec" ''. . "CICSId"''')",                   01330013
          "JOBTYPE("AOM.CICS.CICSId.JobType")",                         01340013
          "JOBNAME("AOM.CICS.CICSId.JobName")",                         01340120
          "LOG",                                                        01340313
          "ENABLE"                                                      01340413
*/                                                                      01340526
/*                                                                      01340637
+DFHZC2352 CICST5                                                       01340737
 05/09/14 00:07:17 CICST5 UC00 BTEUC00 Intersystem parallel connection  01340837
 still active after TC shutdown threshold expired. ((1) Module          01340937
 DFHZSHU).                                                              01341037
*/                                                                      01341137
         "TRAP ADD("Src.TrapId!!CICSId"DFHZC2352)",                     01341237
          "WTO('+DFHZC2352 *')",                                        01341337
          "ACTION('EX "Src.Exec" ''. . "CICSId"''')",                   01341437
          "JOBTYPE("AOM.CICS.CICSId.JobType")",                         01341537
          "JOBNAME("AOM.CICS.CICSId.JobName")",                         01341637
          "LOG",                                                        01341737
          "ENABLE"                                                      01341837
                                                                        01341913
         RC = REDIRECT("line.", "*")                                    01342013
         "OPER 'F "ModifyId",CEMT PERFORM SHUTDOWN' RESP"               01342134
/*       "OPER 'F "ModifyId",CEMT PERFORM SHUTDOWN' RESP"               01342233
         Do j = 1 to line.0 by 1                                        01343002
            Queue line.j                                                01343233
            End*/                                                       01347033
         End                                                            01350002
                                                                        01360001
      When activity = 'STOP IMMEDIATE' Then Do                          01370002
         "TRAP DEL("Src.TrapId!!CICSId"*)"                              01380013
         AOM.CICS.CICSId.AOSYSID.Status = 'STOPPING'                    01381019
         RC = SHARVPUT("SYSTEM","AOM.CICS."CICSId".")                   01382019
                                                                        01390001
         "OPER 'F "ModifyId",CEMT I TAS' RESP"                          01400034
         "OPER 'F "ModifyId",CEMT PERFORM SHUTDOWN IMMEDIATE' RESP"     01400134
         End                                                            01401002
                                                                        01402001
      When activity = 'STOP CANCEL' Then Do                             01403002
         "TRAP DEL("Src.TrapId!!CICSId"*)"                              01404013
         AOM.CICS.CICSId.AOSYSID.Status = 'STOPPING'                    01404119
         RC = SHARVPUT("SYSTEM","AOM.CICS."CICSId".")                   01404219
                                                                        01405001
         "OPER 'C "jobstep(ModifyId)"'"                                 01405135
         End                                                            01408002
                                                                        01409001
      When activity = 'STOP SUCCESS' Then Do                            01410002
         "TRAP DEL("Src.TrapId!!CICSId"*)"                              01420013
         AOM.CICS.CICSId.AOSYSID.Status = 'STOPPED'                     01421019
         RC = SHARVPUT("SYSTEM","AOM.CICS."CICSId".")                   01422019
         End                                                            01430002
                                                                        01440001
      When activity = 'STOP FAILURE' Then Do                            01440120
         AOM.CICS.CICSId.AOSYSID.Status = 'FAILED'                      01440320
         RC = SHARVPUT("SYSTEM","AOM.CICS."CICSId".")                   01440420
         End                                                            01440520
                                                                        01440620
      When activity = 'CHECK' Then Do                                   01441019
         AOM.CICS.CICSId.AOSYSID.Status = word('STOPPED STARTED',,      01442019
            active(AOM.CICS.CICSId.JobName)+1)                          01442120
         RC = SHARVPUT("SYSTEM","AOM.CICS."CICSId".")                   01444019
         Queue 'CICS System' CICSId 'is' AOM.CICS.CICSId.AOSYSID.Status 01444120
         End                                                            01445019
                                                                        01446019
      Otherwise                                                         01450002
/*%INCLUDE AO$EVENT */                                                  01460010
      End                                                               01470002
   End                                                                  01480002
/*%INCLUDE AO$INFO */                                                   01481019
Return                                                                  01490002
                                                                        01500001
                                                                        01510001
NotifyDefinitionError: Procedure Expose AOREPID CICSId                  01520002
                                                                        01521001
   Call RingTheBell CICSId': RDO Definition Error'                      01529625
   Call ZREPLY AOREPID, 'GO', 15                                        01529702
   Return                                                               01550002
                                                                        01560001
                                                                        01560101
ProgramNotFound: Procedure Expose AOREPID CICSId                        01560202
                                                                        01560301
   Call RingTheBell CICSId': PLT Program not found'                     01560525
   Call ZREPLY AOREPID, 'GO', 15                                        01560602
   Return                                                               01560702
                                                                        01560801
                                                                        01560901
PLTProgramAbended: Procedure Expose AOREPID CICSId                      01561041
/*                                                                      01561141
   õ51 DFHSI1580D CICST5 PLT program D20B00 has abended, code 9050.     01561241
   Reply GO or CANCEL.                                                  01561341
*/                                                                      01561541
                                                                        01561741
   Call RingTheBell CICSId': PLT Program abended'                       01561841
   Call ZREPLY AOREPID, 'GO', 15                                        01561941
   Return                                                               01562041
                                                                        01562141
                                                                        01562241
MonitorNotActive: Procedure Expose AOREPID CICSId                       01562341
                                                                        01562441
   Call RingTheBell CICSId': Omegamon/CICS not active'                  01562541
   Call ZREPLY AOREPID, 'IGNORE', 15                                    01562641
   Return                                                               01562741
                                                                        01562841
                                                                        01562941
ActivateAppl: Procedure Expose AOTEXT CICSId ModifyId                   01563041
                                                                        01563141
/*                                                                      01563241
   +DFHSI1572 CICST4 Unable to OPEN VTAM ACB - RC=00000008, ACB Code=5A.01563341
   +DFHSI1572 CICST4 Unable to OPEN VTAM ACB - RC=00000008, ACB Code=56.01563441
*/                                                                      01563541
   Parse var AOTEXT . "ACB Code=" acbc "." .                            01563641
                                                                        01563741
   If acbc = '5A' Then Do                                               01563841
      "WAIT WTO('IST093I CICS"CICSid" ACTIVE*',",                       01563941
               "'IST061I VARY ACT FOR CICS"CICSid" FAILED*')",          01564041
           "AFTER('OPER ''V NET,ACT,ID=CICS"CICSId"''')",               01564141
           "SECONDS(60)"                                                01564241
                                                                        01564341
      RC = GLBVGET('AOCASE', 'AOWTTEXT')                                01564441
      Queue AOWTTEXT                                                    01564541
                                                                        01564641
      If AOCASE = 2 Then Do                                             01564741
                                                                        01564827
         "WAIT WTO('IST093I APPL"CICSid" ACTIVE*',",                    01564927
                  "'IST061I VARY ACT FOR APPL"CICSid" FAILED*')",       01565027
              "AFTER('OPER ''V NET,ACT,ID=APPL"CICSId"''')",            01565127
              "SECONDS(60)"                                             01565227
                                                                        01565327
         RC = GLBVGET('AOCASE', 'AOWTTEXT')                             01565427
         Queue AOWTTEXT                                                 01565527
                                                                        01565627
         If AOCASE > 1 Then Return                                      01565727
         End                                                            01566027
                                                                        01566127
      Call SetVtam 'OPEN'                                               01566227
      End                                                               01566327
   Else Do                                                              01566427
      Call RingTheBell CICSId AOTEXT                                    01566527
      End                                                               01566627
   Return                                                               01566726
                                                                        01566826
                                                                        01566926
StopAPPC62: Procedure Expose AOTEXT CICSId                              01567037
                                                                        01567137
/*                                                                      01567237
   +DFHZC2352 CICST5 05/09/14 00:07:17 CICST5 UC00 BTEUC00 Intersystem  01567337
    parallel connection still active after TC shutdown threshold        01567437
    expired.  ((1) Module DFHZSHU).                                     01567537
*/                                                                      01567837
   Parse var AOTEXT . . . . . . NodeId .                                01567937
                                                                        01568037
   "OPER 'V NET,TERM,SLU="NodeId",PLU="ApplId"'"                        01568439
                                                                        01568637
   Return                                                               01570837
                                                                        01570937
                                                                        01571037
SetVtam: Procedure Expose AOREPID CICSId ModifyId                       01571137
                                                                        01571237
   Parse arg Mode                                                       01571337
   "OPER 'F "ModifyId",CEMT SET VTAM "Mode"' RESP"                      01571437
   Return                                                               01571537
                                                                        01571637
                                                                        01571737
RingTheBell: Procedure                                                  01571837
                                                                        01571937
   Parse Arg Subject                                                    01572037
                                                                        01572137
   Call GLBVGET 'AOTEXT', 'AOTRAP', 'AOGDATE4', 'AOTIME', 'AOUSERID'    01572237
                                                                        01572337
   Address MVS "NEWSTACK"                                               01572437
   Queue 'Trapped by 'AOTRAP                                            01572537
   Queue 'at 'AOGDATE4'  'AOTIME' 'AOUSERID                             01572637
   Queue ' '                                                            01572737
   Queue AOTEXT                                                         01572837
   mlwto = GLBVGET('AOTXT#')                                            01572937
   If mlwto = 1 Then Do i = 2 to AOTXT#                                 01573037
      ret = GLBVGET('AOTXT'i)                                           01573137
      Queue value('AOTXT'i)                                             01573237
      End                                                               01573337
   Queue ' '                                                            01573437
                                                                        01573537
   Call aom$smtp '',,                                                   01573637
                 'eMail(ONCALL-MVS)',,                                  01573738
                 'eMail(KUL)',,                                         01573837
                 '',,                                                   01573944
                  Subject,,                                             01574043
                 'QUEUE'                                                01574143
   Address MVS "DELSTACK"                                               01574243
   Return                                                               01574343
                                                                        01574443
                                                                        01575037
/*%INCLUDE AO$ERROR */                                                  03286401
                                                                        03286501
