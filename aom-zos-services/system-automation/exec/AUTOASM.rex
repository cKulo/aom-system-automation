/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.27  2008.09.22   08:51:31.959076 */             00003126
                                                                        00004000
/*%INCLUDE AO$EXC */                                                    00006000
/*%INCLUDE AO$TRACE */                                                  00006101
/*%INCLUDE AO$ARG */                                                    00007000
                                                                        00008000
Parse Upper Var Arg arg1 arg2 .                                         00009014
                                                                        00009100
If arg2 = '.' Then arg2 = ''                                            00009214
activity = space(arg1 arg2)                                             00009314
                                                                        00009400
Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT'                               00009514
                                                                        00009700
If AOTTYPE = 'WTO' Then Do                                              00009814
   Parse Var AOTEXT msgid .                                             00009914
   Select                                                               00010014
      When msgid = 'IEA602I' Then Call IRA200E                          00011014
      When msgid = 'IRA200E' Then Call IRA200E                          00012014
      When msgid = 'IRA201E' Then Call IRA201E                          00020014
      When msgid = 'IRA202I' Then Call IRA202I                          00020114
      When msgid = 'IRA203I' Then Call IRA203I                          00020214
      When msgid = 'IRA204E' Then Call IRA204E                          00020314
      Otherwise                                                         00020814
      End                                                               00020914
   End                                                                  00021014
                                                                        00021100
If AOTTYPE = 'CMD',                                                     00021214
 ! AOTTYPE = 'TOD' Then Do                                              00021314
   Select                                                               00023014
      When activity = 'START' Then Do                                   00024014
         "TRAP DEL("Src.TrapId"*)"                                      00024112
                                                                        00024202
/*                                                                      00024302
   IEA602I Address SPACE CREATE FAILED.  A STORAGE SHORTAGE EXISTS      00024414
*/                                                                      00024702
         "TRAP ADD("Src.TrapId"IEA602I)",                               00024813
          "WTO('IEA602I *')",                                           00024911
          "ACTION('EX "Src.Exec"')",                                    00025002
          "LOG",                                                        00025102
          "ENABLE"                                                      00025202
/*                                                                      00025311
   IRA200E AUXILIARY STORAGE SHORTAGE                                   00025411
*/                                                                      00025511
         "TRAP ADD("Src.TrapId"IRA200E)",                               00025613
          "WTO('IRA200E *')",                                           00025711
          "ACTION('EX "Src.Exec"')",                                    00025811
          "LOG",                                                        00025911
          "ENABLE"                                                      00026011
/*                                                                      00026111
   IRA201E CRITICAL AUXILIARY STORAGE SHORTAGE                          00026211
*/                                                                      00026311
         "TRAP ADD("Src.TrapId"IRA201E)",                               00026413
          "WTO('IRA201E *')",                                           00026511
          "ACTION('EX "Src.Exec"')",                                    00026611
          "LOG",                                                        00026711
          "ENABLE"                                                      00026811
/*                                                                      00026911
   IRA202I AUXILIARY STORAGE SHORTAGE RELIEVED                          00027011
*/                                                                      00027111
         "TRAP ADD("Src.TrapId"IRA202I)",                               00027213
          "WTO('IRA202I *')",                                           00027311
          "ACTION('EX "Src.Exec"')",                                    00027411
          "LOG",                                                        00027511
          "ENABLE"                                                      00027611
/*                                                                      00027711
   IRA203I nn% AUXILIARY STORAGE ALLOCATED TO uuu                       00027811
*/                                                                      00028002
         "TRAP ADD("Src.TrapId"IRA203I)",                               00029013
          "WTO('IRA203I *')",                                           00030002
          "ACTION('EX "Src.Exec"')",                                    00030102
          "LOG",                                                        00030202
          "ENABLE"                                                      00030302
/*                                                                      00030402
   IRA204E nn% AUXILIARY STORAGE ALLOCATED TO uuu                       00030502
*/                                                                      00030602
         "TRAP ADD("Src.TrapId"IRA204E)",                               00030713
          "WTO('IRA204E *')",                                           00030802
          "ACTION('EX "Src.Exec"')",                                    00030902
          "LOG",                                                        00031002
          "ENABLE"                                                      00031102
                                                                        00031202
         End                                                            00031314
                                                                        00031402
      When activity = 'PAGEADD' Then Do                                 00031914
         Call IRA200E                                                   00032014
         End                                                            00032114
                                                                        00032202
      When activity = 'STOP' Then Do                                    00032314
         "TRAP DEL("Src.TrapId"*)"                                      00032412
         End                                                            00032514
                                                                        00032610
      Otherwise                                                         00032714
/*%INCLUDE AO$EVENT */                                                  00032818
      End                                                               00032914
   End                                                                  00033014
Exit                                                                    00033114
                                                                        00033202
                                                                        00033302
IRA200E:                                                                00040611
/*                                                                      00040711
   IRA200E AUXILIARY STORAGE SHORTAGE                                   00040811
                                                                        00040911
   Explanation:  The system detected a shortage of available slots in   00041011
   the auxiliary storage paging space.  This message is issued When     00041114
   70% of all available slots in the system are in use.                 00041211
*/                                                                      00041311
   Call GLBVGET 'AOTRAP', 'AOGDATE4', 'AOTIME', 'AOUSERID'              00041414
   Call PageDataSets                                                    00041514
   SYSNAME = mvsvar('SYMDEF','SYSNAME')                                 00041614
   Call ListcPage 'PAGE.**.VPAGE*.**' SYSNAME                           00041716
   If RESULT = '' Then ,                                                00041816
   Call ListcPage 'PAGE.**.VWORK*.**' SYSNAME                           00041916
/* If RESULT = '' Then ,                                                00042016
   Call ListcPage 'PAGE.**.VBTCH*.**' SYSNAME                           00042116
   If RESULT = '' Then ,                                                00042216
   Call ListcPage 'PAGE.**.VONLT*.**' SYSNAME                           00042316
   If RESULT = '' Then ,                                                00042416
   Call ListcPage 'PAGE.**.VONLP*.**' SYSNAME                           00042516
   If RESULT = '' Then ,                                                00042616
   Call ListcPage 'PAGE.**.VDB2T*.**' SYSNAME                           00042716
   If RESULT = '' Then ,                                                00042816
   Call ListcPage 'PAGE.**.VDB2P*.**' SYSNAME */                        00042916
   If RESULT = '' Then ,                                                00043016
   Call ListcPage 'PAGE.**' SYSNAME                                     00043116
   DsName = RESULT                                                      00043216
                                                                        00043316
   Address MVS "NEWSTACK"                                               00043416
   Queue 'Trapped by 'AOTRAP                                            00043514
   Queue 'at 'AOGDATE4'  'AOTIME' 'AOUSERID                             00043614
   Queue ' '                                                            00043714
   Queue AOTEXT                                                         00043814
   mlwto = GLBVGET('AOTXT#')                                            00043911
   If mlwto = 1 Then Do i = 2 to AOTXT#                                 00044014
      ret = GLBVGET('AOTXT'i)                                           00044111
      Queue value('AOTXT'i)                                             00044214
      End                                                               00044314
   Queue ' '                                                            00044414
   Call LISTPAGE                                                        00044514
                                                                        00044611
   If DsName = '' Then Do                                               00044714
      /* Issue Alarm */                                                 00044811
      Call aom$smtp '',,                                                00044914
                    'eMail(ONCALL-MVS) SMS(ONCALL-MVS)',,               00045023
                    'eMail(KUL)',,                                      00045121
                    '',,                                                00045225
                    'Auxiliary Storage Shortage on' AOSID',',           00045324
                    'no Dataset available for PAGEADD',,                00045424
                    'QUEUE'                                             00045524
      End                                                               00045624
                                                                        00045724
   Else Do                                                              00045824
      Queue ' '                                                         00045924
      RC = REDIRECT("line.", "*")                                       00046024
      "OPER 'PAGEADD PAGE="DsName"' RESP TIMEOUT(60)"                   00046124
      Do i = 1 to line.0                                                00046224
         Queue line.i                                                   00046324
         End                                                            00046424
                                                                        00046524
      Call aom$smtp '',,                                                00046624
                    'eMail(KUL,ONCALL-MVS)',,                           00046726
                    '',,                                                00046825
                    '',,                                                00046925
                    AOTEXT,,                                            00047024
                    'QUEUE'                                             00047124
      End                                                               00047224
                                                                        00047324
   Address MVS "DELSTACK"                                               00047424
   Return                                                               00047524
                                                                        00047624
                                                                        00047724
IRA201E:                                                                00047824
/*                                                                      00047924
   IRA201E CRITICAL AUXILIARY STORAGE SHORTAGE                          00048024
                                                                        00048124
   Explanation:  The system detected a critical shortage of available   00048224
   slots in the auxiliary storage paging space.  This message is        00048324
   issued When 85% of all available slots in the system are in use.     00048424
                                                                        00048524
*/                                                                      00048624
   Call IRA200E                                                         00048724
   Return                                                               00048824
                                                                        00048924
                                                                        00049024
IRA202I:                                                                00049124
/*                                                                      00049224
   IRA202I AUXILIARY STORAGE SHORTAGE RELIEVED                          00049324
                                                                        00049424
   Explanation:  There is no longer a shortage of auxiliary storage     00049524
   slots in the auxiliary storage paging space.                         00049624
                                                                        00049724
*/                                                                      00049824
   Return                                                               00049924
                                                                        00050024
                                                                        00050124
IRA203I:                                                                00050224
/*                                                                      00050324
   IRA203I nn% AUXILIARY STORAGE ALLOCATED TO uuu                       00050424
                                                                        00050524
   Explanation:  The system detected a shortage of auxiliary slots in   00050624
   the auxiliary storage paging space.                                  00050724
   In the message text:                                                 00050824
     uuu     The swappable Address space With the most rapidly          00050924
             increasing auxiliary storage requirements                  00051024
     nn      The percentage of auxiliary storage allocated to uuu       00051124
                                                                        00051224
*/                                                                      00051324
   Return                                                               00051424
                                                                        00051524
                                                                        00051624
IRA204E:                                                                00051724
/*                                                                      00051824
   IRA204E nn% AUXILIARY STORAGE ALLOCATED TO uuu                       00051924
                                                                        00052024
   Explanation:  The system detected a shortage of auxiliary slots in   00052124
   the auxiliary storage paging space.                                  00052224
   In the message text:                                                 00052324
   uuu       The swappable user With the most rapidly increasing        00052424
             auxiliary storage requirements, or one of the top five     00052524
             users who own the most aux slots.                          00052624
   nn        The percentage of auxiliary storage allocated to uuu.      00052724
                                                                        00052824
*/                                                                      00052924
   Return                                                               00053024
                                                                        00053124
                                                                        00053224
                                                                        00053324
                                                                        00053424
ListcPage: Procedure Expose Page.                                       00053524
                                                                        00053624
   Parse Arg Key KeyNeedle                                              00053724
                                                                        00053824
   ReasonArea = substr(' ',1,4)     /*   CLEAR MODULE/Return/REASON  */ 00053924
   CSIFILTK = substr(Key,1,44)      /*   MOVE FILTER KEY INTO LIST   */ 00054024
   CSICATNM = substr(' ',1,44)      /*   CLEAR CATALOG NAME          */ 00054124
   CSIRESNM = substr(' ',1,44)      /*   CLEAR RESUME NAME           */ 00054224
   CSIDTYPS = substr('C',1,16)      /*   CLEAR ENTRY TYPES           */ 00054324
   CSICLDI  = substr(' ',1,1)       /*   INDICATE DATA AND INDEX     */ 00054424
   CSIRESUM = substr(' ',1,1)       /*   CLEAR RESUME FLAG           */ 00054524
   CSIS1CAT = substr('Y',1,1)       /*   INDICATE SEARCH > 1 CATALOGS*/ 00054624
   CSIRESRV = substr(' ',1,1)       /*   CLEAR RESERVE CHARACTER     */ 00054724
                                                                        00054824
   CSINUMEN = '0000'X               /*   INIT NUMBER OF FIELDS       */ 00054924
                                                                        00055024
   CSIOPTS  = CSICLDI !! CSIRESUM !! CSIS1CAT !! CSIRESRV               00055124
   CsiFields = CSIFILTK !! CSICATNM !! CSIRESNM !! CSIDTYPS !! CSIOPTS  00055224
   CsiFields = CsiFields !! CSINUMEN                                    00055324
                                                                        00055424
   lWorkArea = 64*1024                                                  00055524
   WorkArea = right(d2c(lWorkArea),4,'00'X) !! copies('00'X,lWorkArea-4)00055624
                                                                        00055724
   CSIRESUM = 'Y'                                                       00055824
                                                                        00055924
   Do While CSIRESUM = 'Y'                                              00056024
      Address LINKPGM 'IGGCSI00  ReasonArea  CsiFields  WorkArea'       00056124
                                                                        00056224
      CSIRESUM = substr(CsiFields,150,1)                                00056324
      UsedLength = c2d(substr(WorkArea,9,4))                            00056424
      WorkArea = substr(WorkArea,1,UsedLength)                          00056524
      Pos1=15                            /* starting position */        00056624
                                                                        00056724
      Do While Pos1 < UsedLength                                        00056824
         CSICTYPE = substr(WorkArea,Pos1+1,1)                           00056924
         CSIETYPE = substr(WorkArea,Pos1+1,1)                           00057024
         Select                                                         00057124
            When CSICTYPE = '0' Then Do                                 00057224
               CatName = substr(WorkArea,Pos1+2,44)                     00057324
               Pos1 = Pos1 + 50                                         00057424
               End                                                      00057524
            When CSIETYPE = 'C' Then Do                                 00057624
               DsName = substr(WorkArea,Pos1+2,44)                      00057724
               Pos1 = Pos1 + 46 + c2d(substr(WorkArea,Pos1+46,2))       00057824
               If pos(KeyNeedle,Dsname) > 0 Then Do                     00057924
                  If PosStem(DsName,'Page.') = 0 Then Return DsName     00058024
                  End                                                   00058124
               End                                                      00058224
            Otherwise Do                                                00058324
               Pos1 = Pos1 + 46 + c2d(substr(WorkArea,Pos1+46,2))       00058424
               End                                                      00058524
            End                                                         00058624
         End                                                            00058724
      End                                                               00058824
   Return ""                                                            00058924
                                                                        00059024
                                                                        00059124
PageDataSets: Procedure Expose Page.                                    00059224
                                                                        00059324
   CVT      = c2d(storage(10,4))                                        00059424
   ASMVT    = c2d(storage(d2x(CVT + 704),4))                            00059524
   ASMPART  = c2d(storage(d2x(ASMVT + 8),4))                            00059624
   PARTSIZE = c2d(storage(d2x(ASMPART+4),4))  /* Tot number of entries*/00059724
   PARTDSNL = c2d(storage(d2x(ASMPART+24),4)) /* Point to 1st pg dsn  */00059824
   PARTENTS = ASMPART+80                      /* Point to 1st parte   */00059924
   iPage = 0                                                            00060024
                                                                        00060124
   Do i = 1 to PARTSIZE                                                 00060224
      If i > 1 Then Do                                                  00060324
         PARTENTS = PARTENTS + 96                                       00060424
         PARTDSNL = PARTDSNL + 44                                       00060524
         End                                                            00060624
      CHKINUSE = storage(d2x(PARTENTS+9),1)    /* in use flag */        00060724
      If bitand(CHKINUSE,'80'x) = '80'x Then Iterate /* not in use */   00060824
      PGDSN    = storage(d2x(PARTDSNL),44)     /* page data set name */ 00060924
      CHKTYPE  = storage(d2x(PARTENTS+8),1)    /* type flag */          00061024
      iPage = iPage + 1                                                 00061124
      Page.iPage = PGDSN                                                00061224
      End                                                               00061324
   Page.0 = iPage                                                       00061424
   Return                                                               00061524
                                                                        00061624
                                                                        00061724
PosStem:                                                                00061824
                                                                        00061924
   Parse Arg Needle, Stem                                               00062024
   Do iPosStem = 1 to value(Stem"0")                                    00062124
      If translate(value(Stem""iPosStem)) = translate(Needle) Then Do   00062224
         Return iPosStem                                                00062324
         End                                                            00062424
      End                                                               00062524
   Return 0                                                             00062624
                                                                        00062724
                                                                        00062824
/*%INCLUDE AO$ERROR */                                                  00063011
                                                                        00070011
