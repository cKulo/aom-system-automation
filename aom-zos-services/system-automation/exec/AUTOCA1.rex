/* Rexx */                                                              00010002
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020002
/*%Copyright All Rights Reserved.  */                                   00030002
/*%Copyright Version 01.16  2008.03.03   09:37:30.625794 */             00031015
                                                                        00040002
/*%INCLUDE AO$EXC */                                                    00050002
/*%INCLUDE AO$TRACE */                                                  00060002
/*%INCLUDE AO$ARG */                                                    00070002
                                                                        00080002
Parse Upper Var Arg arg1 arg2 arg3 .                                    00090002
                                                                        00100002
If arg2 = '.' Then arg2 = ''                                            00110002
activity = space(arg1 arg2)                                             00120002
                                                                        00130002
Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT', 'AOJNAME'                    00140012
                                                                        00150002
If AOTTYPE = 'WTO' Then Do                                              00160012
   If aojname = 'JES3' Then Exit                                        00170002
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00180002
                         Else Parse Var AOTEXT msgid .                  00190002
   Select                                                               00200002
      When msgid = 'IECTMS1' Then Call EnterVSN                         00210015
      When msgid = 'IECTMS9' Then Call TrapAddTMS014                    00211015
      When msgid = 'TMS014'  Then Call TrapDelTMS014                    00220004
      Otherwise                                                         00230002
      End                                                               00240002
   End                                                                  00250002
                                                                        00260002
If AOTTYPE = 'CMD',                                                     00270012
 ! AOTTYPE = 'TOD' Then Do                                              00280012
   Select                                                               00290002
      When activity = 'START' Then Do                                   00300002
         "TRAP DEL("Src.TrapId"*)"                                      00310008
                                                                        00320002
/*                                                                      00330002
    IECTMS9 0861,415380,**  WORK TAPE  **                               00340002
    IECTMS9 0861,415380,ZDDC15AB,SCRATCH ,2002/046  ,0001,              00350002
            ZDDC15AB.R0221629                                           00360002
*/                                                                      00370002
         "TRAP ADD("Src.TrapId"IECTMS9)",                               00380009
          "WTO('IECTMS9 * WORK TAPE *')",                               00390002
          "ACTION('EX "Src.Exec"')",                                    00400002
          "LOG ENABLE WAIT"                                             00410005
                                                                        00420002
/*                                                                      00421015
    05 IECTMS1 0961,      ,ENTER VSN                                    00422015
*/                                                                      00425015
         "TRAP ADD("Src.TrapId"IECTMS1)",                               00426015
          "WTO('## IECTMS1 *')",                                        00427015
          "ACTION('EX "Src.Exec"')",                                    00428015
          "LOG ENABLE WAIT"                                             00429015
                                                                        00429115
         End                                                            00430002
                                                                        00440002
      When activity = 'STOP' Then Do                                    00450002
         "TRAP DEL("Src.TrapId"*)"                                      00460008
         End                                                            00470002
                                                                        00480002
      When activity = 'SYNC' Then Do                                    00490002
         Call ReturnWorkTape2Scratch arg3                               00500002
         End                                                            00510002
                                                                        00520002
      Otherwise                                                         00530002
/*%INCLUDE AO$EVENT */                                                  00531014
      End                                                               00540002
   End                                                                  00550002
                                                                        00560002
Return                                                                  00570002
                                                                        00590002
TrapAddTMS014: Procedure Expose Src. aotext aosid aojname               00600002
                                                                        00610002
/*                                                                      00620002
    IECTMS9 0861,415380,**  WORK TAPE  **                               00630002
    IECTMS9 0861,415380,ZDDC15AB,SCRATCH ,2002/046  ,0001,              00640002
            ZDDC15AB.R0221629                                           00650002
*/                                                                      00660002
  If pos('**  WORK TAPE  **',aotext) = 0 Then Return                    00670002
  Parse Var aotext msg ',' volser ',**  WORK TAPE  **' .                00680002
  "TRAP ADD("Src.TrapId"TMS014VOL"volser")",                            00690009
   "WTO('TMS014 *,"volser",PUB*') JOBNAME("aojname")",                  00700002
   "ACTION('EX "Src.Exec"')",                                           00710002
   "LOG ENABLE"                                                         00720005
  Return                                                                00730002
                                                                        00750002
TrapDelTMS014: Procedure Expose Src. aotext aosid aojname               00760002
                                                                        00770002
   Parse Var aotext msg . ',' volser ',PUB,' .                          00780002
   "TRAP DELETE("Src.TrapId"TMS014VOL"volser") WTO"                     00790008
   Call ReturnWorkTape2Scratch volser                                   00800002
   Call EjectScratch volser                                             00801006
   Return                                                               00810002
                                                                        00830002
EnterVSN: Procedure Expose aotext aorepid aosid aojname                 00840015
/* *07 IECTMS1 0961,      ,ENTER VSN */                                 00840115
   Parse Var AOTEXT . msgid unit ',' .                                  00840215
                                                                        00840315
/*                                                                      00840415
   D U,,,961,1                                                          00840515
   IEE457I 09.16.09 UNIT STATUS 743                                     00840615
   UNIT TYPE STATUS        VOLSER     VOLSTATE                          00840715
   0961 349L O-NRD-M                      /REMOV                        00840815
*/                                                                      00840915
   RC = REDIRECT("Line.", "*")                                          00841015
   "OPER 'D U,,,"unit",1' RESP"                                         00841115
   Parse Var Line.4 u t s 26 volser 32 .                                00841315
   If u = unit Then "OPER 'R "aorepid","volser"'"                       00841415
   Return                                                               00842006
                                                                        00843006
EjectScratch: Procedure Expose aotext aosid aojname                     00843115
   Parse Arg volser                                                     00843215
   if volser >= 355000 & volser <=364999 then "OPER 'LI EJECT,"volser"'"00843315
   if volser >= 420000 & volser <=429999 then "OPER 'LI EJECT,"volser"'"00843415
   Return                                                               00843515
                                                                        00843715
ReturnWorkTape2Scratch: Procedure Expose aotext aosid aojname           00844006
/*                                                                      00850002
  After CA-1 demounts a work tape, CTSSYNC is called to                 00860002
  synchronize the VTS entry With the TMC entry; the tape's              00870002
  VTS database entry is being set to scratch                            00880002
*/                                                                      00890002
                                                                        00900002
   Signal Off ERROR                                                     00901011
                                                                        00902011
   Parse Arg volser                                                     00910002
                                                                        00920002
   Say '- Calling CTSSYNC to synchronize the VTS',                      00921005
       'with the TMC entry of' volser                                   00922005
   RC = ENQUEUE('DDNAME','SYSPRINT','STEP','EXCL','WAIT')               00930005
   If RC = 0 Then Do                                                    00940005
      "ALLOC DDNAME(SYSPRINT) DSN('&&SYSPRINT') UNIT(VIO)",             00950002
        "NEW SPACE(1,1) TRACKS"                                         00960013
      arc = RC                                                          00961005
      If arc > 0 Then Do                                                00970005
         Say '- SYSPRINT allocation Error, no report available,',       01150005
             'RC =' RC                                                  01160002
         End                                                            01170002
                                                                        01170105
      "AFCALL CTSSYNC PARMS('SYNC,"volser"')"                           01171005
      Say '- CTSSYNC processing complete, RC =' RC                      01172005
                                                                        01173005
      If arc = 0 Then Do                                                01174005
         Address MVS "EXECIO * DISKR SYSPRINT (FINIS)"                  01175005
                                                                        01176005
         Do queued()                                                    01177005
            Pull sysprint                                               01178005
            sysprint = substr(strip(sysprint,'T'),2)                    01179005
            If length(sysprint) > 1 Then,                               01179105
            If pos('VOLUME STATUS',sysprint) > 0 Then,                  01179205
               Say '-' sysprint                                         01179305
            End                                                         01179405
         End                                                            01179605
                                                                        01179705
      "FREE DDNAME(SYSPRINT)"                                           01179805
      RC = DEQUEUE('DDNAME','SYSPRINT','STEP')                          01179905
      End                                                               01180002
   Else Do                                                              01190002
      Say '- Unable to enqueue on DDNAME SYSPRINT,',                    01200002
          'RC =' RC                                                     01210002
      End                                                               01220002
                                                                        01220105
   Return                                                               01231002
                                                                        01240002
/*%INCLUDE AO$ERROR */                                                  01250002
                                                                        01260002
