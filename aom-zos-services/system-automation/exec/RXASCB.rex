/* Rexx */                                                              00010024
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020024
/*%Copyright All Rights Reserved.  */                                   00030024
/*%Copyright Version 01.32  2008.03.11   09:10:41.820542 */             00031031
/*                                                                      00032024
                                                                        00033024
   RXASCB:                                                              00034024
                                                                        00035024
   Retrieves information about ASCBs in the system.                     00036024
   Specify discrete or generic AsidName (DSNMSTR, DSN*),                00037024
   or ? for current ASID.                                               00038024
                                                                        00039024
   Input:                                                               00040024
     arg1: AsidName or Jobname.Identifier                               00050024
     arg2: AsidType (optional)                                          00060024
     arg3: StckOption (optional)                                        00070024
                                                                        00080024
   Output:                                                              00090024
     For each ASCB which matching criteria the Fields                   00100024
         Name, Stepname, Procstep, Type, ASID, Addr(ASCB),              00110024
         InitName, InitStep, InitPstp,                                  00120024
         Comp, Jobname, JobId, Userid                                   00121024
     are returned.                                                      00122024
                                                                        00123024
     WARNING:   For AsidType ATx, BPX, and JOB the fields Stepname      00124024
                and Procstep cannot be provided (LSQA) and are left     00125024
                blank.                                                  00126024
*/                                                                      00127024
                                                                        00127125
/*%INCLUDE AO$EXC */                                                    00127225
/*%INCLUDE AO$TRACE */                                                  00127325
                                                                        00128024
Parse Source . Mode . . . . HostEnv .                                   00129024
Select                                                                  00130024
   When Mode = 'COMMAND' & HostEnv /= 'AFHOST' Then                     00140024
      Parse Upper Arg AsidName AsidType StackOption                     00150024
   When Mode = 'COMMAND' ! Mode = 'SUBROUTINE' Then Do                  00160024
      AsidName = translate(arg(1))                                      00170024
      AsidType = translate(arg(2))                                      00180024
      StackOption = translate(arg(3))                                   00190024
      End                                                               00200024
   Otherwise                                                            00210024
   Parse Upper Arg AsidName, AsidType, StackOption                      00220024
   End                                                                  00230024
                                                                        00230124
Parse Var AsidName JobName '.' Identifier                               00230224
If pos('.',AsidName) = 0 Then If Identifier = '' Then Identifier = '*'  00230324
AsidName = JobName                                                      00230424
                                                                        00230524
                                                                        00230624
Select                                                                  00230724
   When AsidType = '*' Then Nop                                         00230824
   When AsidType = 'STC' Then Nop                                       00230924
   When AsidType = 'TSU' Then Nop                                       00231024
   When AsidType = 'JOB' Then Nop                                       00232024
   When AsidType = 'BPX' Then Nop                                       00233024
   Otherwise                                                            00234024
   AsidType = '*'                                                       00235024
   End                                                                  00236024
                                                                        00237024
Select                                                                  00238024
   When Mode = 'FUNCTION' Then StackOption = 'FUNCTION'                 00239024
   When StackOption = 'FIFO' Then Nop                                   00240024
   When StackOption = 'LIFO' Then Nop                                   00250024
   When StackOption = 'NONE' Then Nop                                   00260024
   When StackOption = 'FUNCTION' Then Nop                               00270024
   Otherwise                                                            00280024
   StackOption = 'NONE'                                                 00290024
   End                                                                  00300024
                                                                        00310024
NL = '15'x                                                              00320024
FuncResp = NL                                                           00330024
                                                                        00340024
Numeric digits 10                         /* allow for fullword addr */ 00350024
CVT      = c2d(storage(10,4))                                           00360024
                                                                        00370024
If StackOption = 'NONE' Then ,                                          00380024
   Say 'Name     Stepname Procstep Type ASID Addr(ASCB)',               00390024
       'InitName InitStep InitPstp Comp Jobname  JobId    Userid'       00400024
                                                                        00410024
AsidName = left(AsidName,8)                                             00420024
Identifier = left(Identifier,8)                                         00430024
                                                                        00440024
If AsidName = '?' Then Do                                               00450024
   lAsidName = 0                                                        00460024
   lAsidType = 0                                                        00470024
   lIdentifier = 0                                                      00471031
   TCBWORDS = c2d(storage(d2x(CVT),4))          /* ADDR TCB WORDS     */00480024
   ASCB     = c2d(storage(d2x(TCBWORDS+12),4))  /* CURRENT ASCB     */  00490024
   Call BuildLine ASCB                                                  00500024
   End                                                                  00510024
Else Do                                                                 00520024
   If pos('*',AsidName) > 0 Then Do                                     00530024
      parse var AsidName AsidName '*' .                                 00540024
      lAsidName = length(AsidName)                                      00550024
      End                                                               00560024
   Else lAsidName = 8                                                   00570024
                                                                        00580024
   If pos('*',Identifier) > 0 Then Do                                   00590024
      parse var Identifier Identifier '*' .                             00600024
      lIdentifier = length(Identifier)                                  00610024
      End                                                               00620024
   Else lIdentifier = 8                                                 00630024
                                                                        00640024
   If AsidType = '*' Then lAsidType = 0                                 00650024
                     Else lAsidType = length(AsidType)                  00660024
                                                                        00670024
   ASVT     = c2d(storage(d2x(CVT+556),4))     /* ADDR ASVT          */ 00680024
   ASVTMAXU = c2d(storage(d2x(ASVT+516),4))    /* ADDR ASCBCNT       */ 00690024
   Do i = 1 to ASVTMAXU                                                 00700024
      ASVTENTY = storage(d2x(ASVT+524+i*4),4)  /* ADDR ASCB FROM ASVT*/ 00710024
      If bitand(ASVTENTY,'80'x) = '80'x Then Iterate /* not in use   */ 00720024
      ASCB = c2d(ASVTENTY)                     /* ADDR ASCB FROM ASVT*/ 00730024
      If storage(d2x(ASCB),4) /= 'ASCB'        /* IS IT ALLOCATED?   */ 00740024
         Then Iterate                          /* NO, Leave FOR NEXT */ 00750024
      Call BuildLine ASCB                                               00760024
      End                                                               00770024
   End                                                                  00780024
                                                                        00790024
If Mode = "FUNCTION" Then Return FuncResp                               00800024
Return 0                                                                00810024
                                                                        00820024
BuildLine:                                                              00830024
   Parse arg ASCB                                                       00840024
   CSCB  = c2d(storage(d2x(ASCB+x2d(38)),4))   /* LOAD CSCB Address  */ 00850024
   If CSCB /= 0 Then Do                                                 00860024
      CHKEY = storage(d2x(CSCB+8),8)           /* GET PROC NAME      */ 00870024
      CHCLS = storage(d2x(CSCB+16),8)          /* GET STEP NAME      */ 00880024
      CHPROCSN = storage(d2x(CSCB+32),8)       /* GET STEP NAME      */ 00890024
      CHPROCSN = translate(CHPROCSN,' ','00'x)                          00900024
      CHSTEP = storage(d2x(CSCB+64),8)         /* GET STEP NAME      */ 00910024
      End                                                               00920024
   Else Do                                                              00930024
      CHKEY = left('',8)                                                00940024
      CHCLS = left('',8)                                                00950024
      CHPROCSN = left('',8)                                             00960024
      CHSTEP = left('',8)                                               00970024
      End                                                               00980024
                                                                        00990024
   JOBNAME  = left('?',8)                                               01000024
   STEPNAME = left('?',8)                                               01010024
   PROCSTEP = left('?',8)                                               01020024
   INITNAME = left('?',8)                                               01030024
   INITSTEP = left('?',8)                                               01040024
   INITPSTP = left('?',8)                                               01050024
                                                                        01060024
   ASCBJBNI = c2d(storage(d2x(ASCB+172),4))                             01070024
   ASCBJBNS = c2d(storage(d2x(ASCB+176),4))                             01080024
                                                                        01090024
/* ASCBFLG3 = c2x(storage(d2x(ASCB+53),1))*/                            01100024
                                                                        01110024
   Select                                                               01120024
      When ASCBJBNI /= 0 Then Do               /* JOB                */ 01130024
         JOBNAME = storage(d2x(ASCBJBNI),8)                             01140024
         STEPNAME = left('',8)                                          01150024
         PROCSTEP = left('',8)                                          01160024
         INITNAME = CHCLS                                               01170024
         INITSTEP = CHKEY                                               01180024
         INITPSTP = CHPROCSN                                            01190024
         Select                                                         01200024
            When INITNAME = 'ASCHINT' then TYPE = 'ATX'                 01210024
            When INITNAME = 'BPXAS'   then TYPE = 'BPX'                 01220024
            When INITNAME = 'INIT'    then TYPE = 'JOB'                 01230024
            Otherwise                                                   01240024
            TYPE = left('?',3)                                          01250024
            End                                                         01260024
         End                                                            01270024
                                                                        01280024
      When ASCBJBNS /= 0 Then Do               /* START, MOUNT, LOGON */01290024
         JOBNAME = storage(d2x(ASCBJBNS),8)                             01300024
         TSB = c2d(storage(d2x(ASCB+60),4))    /* LOAD TSB Address */   01310024
         If TSB /= 0 Then Do                                            01320024
            TYPE = 'TSU'                                                01330024
            STEPNAME = CHCLS                                            01340024
            End                                                         01350024
         Else Do                                                        01360024
            TYPE = 'STC'                                                01370024
            STEPNAME = CHKEY                                            01380024
            End                                                         01390024
         PROCSTEP = CHPROCSN                                            01400024
         INITNAME = left('',8)                                          01410024
         INITSTEP = left('',8)                                          01420024
         INITPSTP = left('',8)                                          01430024
         End                                                            01440024
                                                                        01450024
      When ASCBJBNI = 0,                                                01460024
         & ASCBJBNS = 0 Then Do               /* *LOGON*            */  01470024
         TYPE = 'TSU'                                                   01480024
         JOBNAME  = left('*LOGON*',8)                                   01490024
         STEPNAME = left('',8)                                          01500024
         PROCSTEP = left('',8)                                          01510024
         INITNAME = left('',8)                                          01520024
         INITSTEP = left('',8)                                          01530024
         INITPSTP = left('',8)                                          01540024
         End                                                            01550024
      Otherwise                                                         01560024
      End                                                               01570024
                                                                        01580024
   If lAsidName > 0 Then Do                                             01590024
      If AsidName /= substr(JOBNAME,1,lAsidName) Then Return            01600024
      End                                                               01610024
                                                                        01620024
   If lIdentifier > 0 Then Do                                           01630024
      If Identifier /= substr(STEPNAME,1,lIdentifier) Then Return       01640024
      End                                                               01650024
                                                                        01660024
   If lAsidType > 0 Then If pos(TYPE,AsidType) = 0 Then Return          01670024
                                                                        01680024
   ASID  = storage(d2x(ASCB+x2d(24)),2)        /* LOAD ASID IN HEX   */ 01690024
   ASID  = c2x(ASID)                           /* CONVERT TO CHAR.   */ 01700024
   ASXB  = c2d(storage(d2x(ASCB+108),4))       /* LOAD ASXB Address  */ 01710024
   ACEE  = c2d(storage(d2x(ASXB+200),4))       /* LOAD ACEE ADDR */     01720024
                                                                        01730024
   ASSB = c2d(storage(d2x(ASCB+336),4))                                 01740024
   JSABCOMP = ''                                                        01750024
   JSABJBNM = ''                                                        01760024
   JSABJBID = ''                                                        01770024
   JSABUSID = ''                                                        01780024
   JSAB = c2d(storage(d2x(ASSB+168),4))                                 01781024
   If JSAB /= 0 Then Do                                                 01782024
      JSABFLG1  = c2d(storage(d2x(JSAB+13),1))                          01783024
      Do While JSABFLG1 > 127                                           01784024
         JSABID   = storage(d2x(JSAB),4)                                01785024
         If JSABID = 'JSAB' Then Do                                     01786024
            JSAB  = c2d(storage(d2x(JSAB+4),4))                         01787024
            If JSAB = 0 Then Leave                                      01788024
            JSABFLG1  = c2d(storage(d2x(JSAB+13),1))                    01789024
            End                                                         01789124
         End                                                            01789224
      If JSAB /= 0 Then Do                                              01789324
         JSABCOMP  = storage(d2x(jsab+16),4)                            01789424
         JSABJBNM  = storage(d2x(jsab+28),8)                            01789524
         JSABJBID  = storage(d2x(jsab+20),8)                            01789624
         JSABUSID  = storage(d2x(jsab+44),8)                            01789724
         End                                                            01789824
      End                                                               01789924
                                                                        01790024
   LINE  = '>'JOBNAME'>'STEPNAME'>'PROCSTEP'>'TYPE !! ,                 01800024
           '>'ASID'>'d2x(ASCB,8) !! ,                                   01810024
           '>'INITNAME'>'INITSTEP'>'INITPSTP !! ,                       01820024
           '>'JSABCOMP'>'JSABJBNM'>'JSABJBID'>'JSABUSID'>'              01821024
                                                                        01822024
   Select                                                               01823024
      When StackOption = 'FIFO' Then Do                                 01824024
         Queue Line                                                     01825024
         End                                                            01826024
      When StackOption = 'LIFO' Then Do                                 01827024
         Push Line                                                      01828024
         End                                                            01829024
      When StackOption = 'FUNCTION' Then Do                             01830024
         FuncResp = FuncResp !! Line !! NL                              01840024
         End                                                            01850024
      When StackOption = 'NONE' Then Do                                 01860024
         LINE  = JOBNAME,                                               01870024
                 STEPNAME,                                              01880024
                 PROCSTEP,                                              01890024
                 TYPE !! ' ',                                           01900024
                 ASID,                                                  01910024
                 d2x(ASCB,8) !! '  ',                                   01920024
                 INITNAME,                                              01930024
                 INITSTEP,                                              01940024
                 INITPSTP,                                              01950024
                 JSABCOMP,                                              01960024
                 JSABJBNM,                                              01970024
                 JSABJBID,                                              01980024
                 JSABUSID                                               01990024
         Say Line                                                       02000024
         End                                                            02010024
      Otherwise                                                         02020024
      End                                                               02030024
   Return                                                               02040024
                                                                        02050026
/*%INCLUDE AO$ERROR */                                                  02060026
                                                                        02070026
