/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 2006.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.7  2006.12.05   11:52:34.218405 */              00003106
/*                                                                      00003200
<help>                                                                  00003300
                                                                        00003400
   Use "AO/Purger from System Automation" to maintain jobs in           00003503
   the JES3 spool data set. Jobs can be requeued or purged              00003603
   as defined in on or more control decks.                              00003703
                                                                        00003900
   Attention: This EXEC runs only with JES3 !!                          00004003
                                                                        00004103
                                                                        00004603
   Valid Parameter                                                      00004703
                                                                        00004803
      LOGO       Display copyright information                          00004903
      NOLOGO     Suppress copyright information                         00005003
      DEBUG      Write REXX trace information                           00005103
      NODEBUG    Do not write any REXX trace information                00005203
      SHOWMDB    Display Message Descriptor Blocks from GETMSG          00005303
      NOSHOWMDB  Do not display Message Descriptor Blocks from GETMSG   00005403
      SIMULATE   Do not issue any command but inquiry commands          00005503
      NOSIMULATE Issue all required commands                            00005603
                                                                        00005703
      Defaults: LOGO, NODEBUG, NOSHOWMDB, NOSIMULATE                    00005803
                                                                        00005903
                                                                        00006003
   Control Deck                                                         00006103
                                                                        00006203
      The control deck has 3 types of Commands, which must be defined   00006303
      in a this order:                                                  00006403
       + The Inquiry Command                                            00006503
       + One or more Job Commands                                       00006603
       + The Age Command                                                00006703
                                                                        00006803
      To include a comment, start a line with *. Blank lines are        00006903
      ignored.                                                          00007003
                                                                        00007103
                                                                        00007203
   The Inquiry Command                                                  00007303
      Use the JES Inquiry Command to display jobs or started            00007403
      tasks residing in the JES SPOOL. These jobs will be processed     00007503
      as specified in the Job Commands.                                 00007603
                                                                        00007703
   The Job Command                                                      00007803
      Use the Job Command to specify the job name, the age, and the     00007903
      command to be issued against all jobs matching the job name or    00008003
      job name mask.                                                    00008103
                                                                        00008203
      To mask a job name use an asterisk after the fix part of the      00008303
      job name. The job name must start in column 1.                    00008403
                                                                        00008503
      Specify the age in the JES3 format of nnD,nnH where the n is      00008603
      one or more digits, leading zeroes may be ommited. The age        00008703
      must start in column 10.                                          00008803
                                                                        00008903
      The command must start in column 18 and must be enclosed in       00009003
      single quotation marks. The word JobNum is replaced by the        00009103
      job number of the current job. It must be placed outside of the   00009203
      single quotation marks, e.g.:                                     00009303
            '*F,J='JobNum',C'                                           00009403
                                                                        00009503
      If the job name is blank but the age and/or the command is not,   00009603
      this line is used as a default value for Job Commands without     00009703
      age and/or command specification.                                 00009803
                                                                        00009903
   The Age Command                                                      00010003
      The Age Command must be the last line in the control deck.        00010103
      It must start at column 18 and be enclosed in single quotation    00010203
      marks.                                                            00010403
                                                                        00010503
                                                                        00010603
   Job Control Statements                                               00010703
                                                                        00010803
    //PURGE... DD  Defines the control deck, which contains the         00010903
                   control statements.  The data set normally           00011003
                   resides in the input stream; however, it can be      00011103
                   defined as a sequential data set or as a member      00011203
                   of a partitioned data set or PDSE.                   00011303
                                                                        00011403
   Sample Job                                                           00011503
                                                                        00011603
      //AOPURGE  JOB ,'Kulovits',...                                    00011703
      //STC      EXEC PGM=IKJEFT01,DYNAMNBR=300,REGION=8M,              00011803
      //         PARM='%PURGER SIMULATE'                                00011903
      //SYSPROC  DD DISP=SHR,DSN=AOM.LIB.CEXEC                          00012003
      //         DD DISP=SHR,DSN=AOM.LIB.IEXEC                          00012103
      //         DD DISP=SHR,DSN=AOM.LIB.EXEC                           00012203
      //PURGESTC DD *,DLM=õõ                                            00012303
                     '*I,U,Q=HOLD,N=2,CL=S,J=?,AGE=?'                   00012403
      * STC's to be deleted when specified age is reached               00012503
               0D,0H '*F,J='JobNum',C'                                  00012603
      BPXAS                                                             00012703
      COPYDUMP 1D,0H                                                    00012803
      D                                                                 00012903
      * STC's to be archieved by CA/Dispatch                            00013003
               3D,0H '*F,U,Q=HOLD,J='JobNum',NQ=WTR,NCL=X'              00013103
      AFPOVI*  4D,0H                                                    00013203
      TSO*                                                              00013303
                                                                        00013403
      * Purge all STC's from JES queue older than 5 days                00013503
                     '*F,U,Q=HOLD,CL=S,AGE=5D,CANCEL,N=ALL'             00013603
      õõ                                                                00013703
      //PURGEJOB DD *,DLM=õõ                                            00013803
                     '*I,U,Q=HOLD,N=2,CL=T,J=?,AGE=?'                   00013903
      * JOB's to be deleted immediately                                 00014003
               0D,0H '*F,J='JobNum',C'                                  00014103
      B48835A*                                                          00014203
      * JOB's to be archieved by CA/Dispatch after 3 days               00014303
               3D,0H '*F,U,Q=HOLD,J='JobNum',NQ=WTR,NCL=X'              00014403
      N1*                                                               00014503
      * Purge all JOB's from JES queue T older than 20 days             00014603
                     '*F,U,Q=HOLD,CL=T,AGE=20D,CANCEL,N=ALL'            00014703
      õõ                                                                00014803
      //SYSTSIN  DD DUMMY                                               00014903
      //SYSTSPRT DD SYSOUT=*                                            00015003
      //                                                                00015103
                                                                        00015203
                                                                        00015303
</help>                                                                 00015403
*/                                                                      00015503
                                                                        00015603
/*%INCLUDE AO$EXC */                                                    00015703
                                                                        00015803
LOGO = 'Y'                                                              00015903
SIMULATE = 'N'                                                          00016003
DEBUG = 'O'                                                             00016103
SHOWMDB = 'N'                                                           00016303
                                                                        00016403
Parse Upper Arg option                                                  00016503
                                                                        00016603
Do i = 1 to words(option)                                               00016703
   word = word(option,i)                                                00016803
   Select                                                               00016903
      When abbrev('LOGO', word, 1 ) Then LOGO = 'Y'                     00017003
      When abbrev('NOLOGO', word, 3 ) Then LOGO = 'N'                   00017103
      When abbrev('SIMULATE', word, 2 ) Then SIMULATE = 'Y'             00017203
      When abbrev('NOSIMULATE', word, 4 ) Then SIMULATE = 'N'           00017303
      When abbrev('DEBUG', word, 1 ) Then DEBUG = 'I'                   00017403
      When abbrev('NODEBUG', word, 3 ) Then DEBUG = 'O'                 00017503
      When abbrev('SHOWMDB', word, 2 ) Then SHOWMDB = 'Y'               00017603
      When abbrev('NOSHOWMDB', word, 3 ) Then SHOWMDB = 'N'             00017703
      Otherwise                                                         00017803
      Say 'Invalid Option, found' word                                  00017903
      Return 8                                                          00018003
      End                                                               00018103
   End                                                                  00018203
                                                                        00018303
If LOGO = 'Y' Then Do                                                   00018403
   Say 'AO/Purger from System Automation  ' GetExecVersion()            00018503
   Say 'Copyright (c) Christian Kulovits, 2006'                         00018603
   Say                                                                  00018703
   End                                                                  00018803
                                                                        00018903
rc = trace(Debug)                                                       00019003
                                                                        00019103
                                                                        00019203
token = "PURGER"                                                        00020103
                                                                        00020203
TIOT = RxTIOT("PURGE*")                                                 00020303
If length(TIOT) > 0 Then Do                                             00020403
   Parse Var TIOT NL 2 TIOT                                             00020503
   Do While length(TIOT) > 0                                            00020603
      Parse Var TIOT dlm 2 TIOT.DdName,                                 00021001
                    (dlm)  TIOT.DsName,                                 00030001
                    (dlm)  TIOT.VolSer (NL) TIOT                        00040001
      If TIOT.DdName >< "" Then Do                                      00050001
         "EXECIO * DISKR" TIOT.DdName "(STEM PurgeCtl.)"                00060001
         If RC > 0 Then Exit(RC)                                        00070001
         Say                                                            00080002
         Say                                                            00080102
         Say "Processing started for control deck" TIOT.DdName          00081002
         If ParseCtl() = 0 Then Call Purge InqCmd                       00101002
         Say "  Processing ended for control deck" TIOT.DdName          00104203
         End                                                            00104401
      End                                                               00104501
   End                                                                  00104601
Say "AO/Purger is terminating now ..."                                  00104702
Return                                                                  00104801
                                                                        00104901
Purge:                                                                  00105001
   Parse Arg InqCmd                                                     00105101
                                                                        00105201
   "CONSPROF SOLDISPLAY(NO)",                                           00105306
            "UNSOLDISPLAY(NO)",                                         00105406
            "SOLNUM(1000)",                                             00105506
            "UNSOLNUM(1000)"                                            00105606
   /*                                                                   00105806
   unsnum = sysvar("UNSNUM")                                            00105906
   solnum = sysvar("SOLNUM")                                            00106006
   Say "CONSPROF SOLNUM("solnum") UNSOLNUM("unsnum")"                   00106106
   */                                                                   00106206
                                                                        00106306
   "CONSOLE ACTIVATE NAME(PURGER) CART("token")"                        00106401
   "CONSOLE SYSCMD(D T)"                                                00106501
   gc = getmsg('MSG.', 'SOL',,, 10)                                     00106600
   cnid = msg.mdbccnid                                                  00107000
   If SHOWMDB = 'Y' Then Say "CONSOLE ID="cnid                          00108002
                                                                        00109000
   Say "  "InqCmd                                                       00110003
   "CONSOLE SYSCMD("InqCmd")"                                           00120000
   cnid.ctr = 200                                                       00130000
                                                                        00140000
   Do Until (gc = 1 ! gc > 4)                                           00150000
      gc = getmsg('MSG.', 'SOL',,, 1)                                   00160000
      If gc = 0 Then Do                                                 00170000
         If SHOWMDB = 'Y' Then Call showmdb                             00180001
         If msg.mdbccnid = cnid Then ,                                  00190000
         Do i = 1 to msg.0                                              00200000
            msg.id = word(msg.i,1)                                      00210000
            Select                                                      00220000
               When msg.id = 'IAT8131' Then Do                          00230000
                  If index(msg.i, 'AGE=(') > 0 Then Do                  00240000
                     Parse Value msg.i With ,                           00250000
                        'IAT8131' 'JOB ' JobName ,                      00260000
                        ' (JOB' JobNum '),',                            00270000
                        'AGE=(' JobAge '),'                             00280000
                     Call PurgeIt JobName JobNum dh2h(JobAge)           00290000
                     End                                                00300000
                  End                                                   00310000
               When msg.id = 'IAT8121' Then Do                          00320006
                     Say "  No output for selected options"             00320106
                     gc = 1                                             00320206
                  End                                                   00321006
               When msg.id = 'IAT8119' Then Do                          00322006
                  If substr(msg.i,2,28) =,                              00330000
                     "IAT8119 NUMBER OF JOBS FOUND" Then Do             00340000
                     Say "  Processing completed for current inquiry"   00350003
                     gc = 1                                             00360000
                     End                                                00370000
                  End                                                   00380000
               Otherwise                                                00390000
               End /* Select */                                         00400000
            End /* If msg.mdbccnid = cnid Then */                       00410000
         Else Do                                                        00420000
            cnid.ctr = cnid.ctr-1                                       00430000
            If cnid.ctr = 0 Then Do                                     00440000
               gc = 1                                                   00450000
               Say ">>>  AO/Purger terminated, cnid.ctr exhausted"      00460002
               End                                                      00470000
            End                                                         00480000
                                                                        00490000
         End /* If gc = 0 */                                            00500000
                                                                        00510000
      If gc > 4 Then Do                                                 00520000
         Say '>>>  Bad Return code from GETMSG, RC='gc                  00530000
         End /* If gc > 4 */                                            00540000
      End                                                               00550000
                                                                        00560000
   Do queued()                                                          00570000
      Pull cmd                                                          00580000
      If simulate ^= 'Y' Then "CONSOLE SYSCMD("cmd")"                   00590000
                         Else Say "  >>>  CONSOLE SYSCMD("cmd")"        00600003
      End                                                               00610000
                                                                        00620000
   If AgeCmd ^= "" Then Do                                              00630002
      Say "  >>> " AgeCmd                                               00650003
      If simulate ^= 'Y' Then "CONSOLE SYSCMD("AgeCmd")"                00660002
      End                                                               00670000
   "CONSOLE DEACTIVATE"                                                 00680000
   Return                                                               00690000
                                                                        00700000
PurgeIt:                                                                00710000
   Arg JobName JobNum JobAge                                            00720000
   Do i = 1 to Jobs                                                     00730000
      If substr(JobName,1,length(Job.n.i),' ') = Job.n.i ,              00740000
      Then Do                                                           00750000
         If Job.a.i <= JobAge Then Do                                   00760000
            Interpret 'cmd =' Job.c.i                                   00770000
/*          If simulate ^= 'Y' Then "CONSOLE SYSCMD("cmd")" */          00780000
            Queue cmd                                                   00790000
            Say "  >>> " cmd                                            00800003
            End                                                         00810000
         Else Say "  >>> " left(JobName,8),                             00820005
                  "(JOB"JobNum") not processed, age not exceeded"       00820104
         Return                                                         00840000
         End                                                            00850000
      End                                                               00860000
   Say "  >>>  No match in control deck found for job "JobName          00870003
   Return                                                               00880000
                                                                        00900000
                                                                        00901003
ParseCtl:                                                               00910000
                                                                        00920000
   Job.n. = ""                                                          00930000
   Job.a. = ""                                                          00940000
   Job.c. = ""                                                          00950000
   Jobs = 0                                                             00960000
   AgeCmd = ""                                                          00970002
   InqCmd = ''                                                          00980000
   ParseRC = 0                                                          00980102
                                                                        00990000
   i = 0                                                                00991000
   Do p = 1 to PurgeCtl.0                                               00992000
      If substr(PurgeCtl.p,1,1) = '*' !,                                00993000
         space(PurgeCtl.p,0) = '' Then Nop                              00994000
      Else Do                                                           00995000
         Parse Upper Var PurgeCtl.p 1 name 10 age 18 cmd 72 .           00996003
         If ^vfyname(name) Then Do                                      00997000
            Say PurgeCtl.p                                              00998000
            Say '>>> invalid name Value'                                00999000
            ParseRC = 8                                                 00999102
            End                                                         01000000
         If ^vfyage(age) Then Do                                        01010000
            Say PurgeCtl.p                                              01020000
            Say '>>> invalid age Value'                                 01030000
            ParseRC = 8                                                 01031002
            End                                                         01040000
         If ^vfycmd(cmd) Then Do                                        01050000
            Say PurgeCtl.p                                              01060000
            Say '>>> invalid cmd string'                                01070000
            ParseRC = 8                                                 01071002
            End                                                         01080000
                                                                        01090000
         If InqCmd = '' Then Do                                         01100003
            If name = '' & age = '' Then Do                             01101003
               Interpret 'InqCmd =' cmd                                 01110003
               Iterate                                                  01120003
               End                                                      01130003
            Else Do                                                     01130103
               Say '>>> Inquiry Command not specified or invalid'       01130203
               ParseRC = 8                                              01130303
               Leave                                                    01130403
               End                                                      01130503
            End                                                         01131003
                                                                        01140000
         If name = '' Then Do                                           01150000
            If p = PurgeCtl.0 Then Interpret 'AgeCmd =' Cmd             01160002
            Else Do                                                     01170000
               If age ^= '' Then dfltage = dh2h(age)                    01180000
               If cmd ^= '' Then dfltcmd = cmd                          01190000
               End                                                      01200000
            End                                                         01210000
         Else Do                                                        01220000
            i = i + 1                                                   01230000
            generic = index(name,'*')                                   01240000
            If generic > 0 Then Job.n.i = substr(name,1,generic-1)      01250000
                           Else Job.n.i = left(name,8,' ')              01260000
                                                                        01270000
            If age = '' Then Do                                         01280000
               If dfltage = 'DFLTAGE' Then Do                           01290000
                  Say PurgeCtl.p                                        01310000
                  Say '>>> age not specified, no default Value supplied'01320000
                  ParseRC = 8                                           01321002
                  End                                                   01330000
               Job.a.i = dfltage                                        01340000
               End                                                      01350000
            Else Do                                                     01360000
               Job.a.i = dh2h(age)                                      01370000
               If dfltage = 'DFLTAGE' Then dfltage = dh2h(age)          01380000
               End                                                      01390000
                                                                        01400000
            If cmd = '' Then Do                                         01410000
               If dfltcmd = 'DFLTCMD' Then Do                           01420000
                  Say PurgeCtl.p                                        01440000
                  Say '>>> cmd not specified, no default Value supplied'01450000
                  ParseRC = 8                                           01451002
                  End                                                   01460000
               Job.c.i = dfltcmd                                        01470000
               End                                                      01480000
            Else Job.c.i = cmd                                          01490000
            End                                                         01500000
         End                                                            01510000
      End                                                               01520000
   Jobs = i                                                             01530000
   Say "  Parse of control deck completed with rc="ParseRC              01530103
   If ParseRC > 0 Then Do                                               01530202
      Say "  Control deck has syntax errors"                            01530303
      End                                                               01530402
   Else Do                                                              01530502
      Say                                                               01530702
      Say "  Inquiry command:" InqCmd                                   01530803
      Say "      Age command:" AgeCmd                                   01530903
      Say                                                               01531002
      Do i = 1 to Jobs                                                  01531102
         Say "  "left("JOB="Job.n.i",",14),                             01532003
                 left("AGE="Job.a.i",",9)"CMD="Job.c.i                  01533002
         End                                                            01534002
      Say                                                               01534102
      End                                                               01535002
   Return ParseRC                                                       01540002
                                                                        01550000
vfyname:                                                                01560000
   Return '1'                                                           01570000
                                                                        01580000
vfyage:                                                                 01590000
   Return '1'                                                           01600000
                                                                        01610000
vfycmd:                                                                 01620000
   Return '1'                                                           01630000
                                                                        01640000
                                                                        01650000
Syntax:                                                                 01660000
   Say 'Syntax Error in PurgeCtl input deck'                            01670000
                                                                        01680000
   If Job.c.i = "" Then Job.c.i = Job.c.dflt                            01690000
   Job.c.dflt = Job.c.i                                                 01700000
   If Job.n.i = "" Then Job.c.age = Job.c.i                             01710000
   If Job.a.i = "" Then Job.a.i = Job.a.dflt                            01720000
   Job.a.dflt = Job.a.i                                                 01730000
   Job.a.h.i = dh2h(Job.a.i)                                            01740000
   msg = value(Job.c.i)                                                 01750000
   Return                                                               01760000
                                                                        01780000
dh2h: Procedure                                                         01790000
   Arg dh                                                               01800000
   Parse Value dh With d 'D' ',' h 'H'                                  01810000
   If d = '' Then d = 0                                                 01820000
   If h = '' Then h = 0                                                 01830000
   Return d*24 + h                                                      01840000
                                                                        01870000
showmdb:                                                                01880000
   Say copies("-",131)                                                  01890000
   Say   "MDBgmid : "msg.mdbgmid  ,                                     01900000
       "  MDBgsyid: "msg.mdbgsyid  ,                                    01910000
       "  MDBgseq : "msg.mdbgseq  ,                                     01920000
       "  MDBgdstp: "msg.mdbgdstp  ,                                    01930000
       "  MDBgtimh: "msg.mdbgtimh""msg.mdbgtimt                         01940000
   Say   "MDBgosnm: "msg.mdbgosnm  ,                                    01950000
       "  MDBgjbnm: "msg.mdbgjbnm                                       01960000
   Say   "MDBcprod: "msg.mdbcprod  ,                                    01970000
       "  MDBcasid: "msg.mdbcasid  ,                                    01971000
       "  MDBctokn: "msg.mdbctokn  ,                                    01972000
       "  MDBcsyid: "msg.mdbcsyid  ,                                    01973000
       "  MDBcojid: "msg.mdbcojid                                       01974000
   Say   "MDBckey : "msg.mdbckey   ,                                    01975000
       "  MDBcauto: "msg.mdbcauto  ,                                    01976000
       "  MDBccart: "msg.mdbccart  ,                                    01977000
       "  MDBccnid: "msg.mdbccnid                                       01978000
   Do i = 1 to msg.0                                                    01979000
      Say  "         "msg.i                                             01980000
      End                                                               01990000
   Return                                                               02000000
                                                                        02030000
GetExecVersion:                                                         02031001
                                                                        02032001
   v = 'Version n/a'                                                    02033001
   Do i = 1 To min(10,sourceline())                                     02034001
      Line = sourceline(i)                                              02035001
      If wordpos('/*%Copyright Version ', Line) > 0 Then Do             02036001
         Parse Var Line . v1 v2 v3 v4 .                                 02037001
         v = v1 v2 v3 v4                                                02038001
         Leave                                                          02039001
         End                                                            02039101
      End                                                               02039201
   Return v                                                             02039301
                                                                        02039401
                                                                        02039501
/*%INCLUDE AO$ERROR */                                                  02040000
