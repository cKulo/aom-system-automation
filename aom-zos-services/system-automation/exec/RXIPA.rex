/* Rexx                                                                 00000101
/*%Copyright Copyright (c)  2004.  Christian Kulovits  */               00000201
/*%Copyright All Rights Reserved.  */                                   00000301
/*%Copyright Version 01.4  2008.02.25   13:56:28.053951 */              00000403
                                                                        00000501
  Retrieve initialization information from the IPA                      00000602
                                                                        00000702
  Sample Invocation:                                                    00000801
                                                                        00000901
    + IPA = RxIPA()                                                     00001802
      If length(IPA) > 0 Then Do                                        00001901
         Parse Var IPA NL 2 IPA                                         00002001
         Do i = 1 By 1 Until length(IPA) = 0                            00002101
            Parse Var IPA dlm 2 IPA.i.ParmName,                         00002201
                           '='  IPA.i.ParmValue                         00002301
                          (dlm) IPA.i.ParmSource (NL) IPA               00002401
            End                                                         00002501
         End                                                            00002601
                                                                        00002701
    + SMF = RxIPA(SMF)                                                  00002802
                                                                        00002903
Sample Output:                                                          00003003
                                                                        00003103
EX RXIPA                                                                00003203
Initialization information from the IPA:                                00003303
IPLPARM    = 212601A1                                                   00004003
LOADDSN    = SYS0.IPLPARM                                               00004103
HWNAME     = CPCA                                                       00004203
LPARNAME   = PRODA2                                                     00004303
VMUSERID   =                                                            00004403
LOAD       = 01                                                         00004503
ARCHLVL    = 2                                                          00004603
IEASYM     = (00,L)                                                     00004703
IODF       = ** HCD      ZOSA     00 Y                                  00004803
NUCLEUS    = 1                                                          00004903
NUCLST     = 00,N                                                       00005003
PARMLIB    = SYS.OS.PARMLIB.ZOS170                                      00005103
PARMLIB    = SYS.OS.PARMLIB                                             00005203
PARMLIB    = SYS1.IBM.PARMLIB                                           00005303
PARMLIB    = SYS.OS.UNICODE.IMAGES                                      00005403
PARMLIB    = SYS1.PARMLIB                                               00005503
SYSCAT     = MCAT01123CCATALOG.ICFM.VMCAT01          CATALOG            00005603
SYSPARM    = (BX,L)                                                     00005803
SYSPLEX    = OSPLEX   X                                                 00005903
ALLOC      = 00                                      IEASYS00           00006003
APG        = 07                                      IEASYS00           00006103
CLOCK      = E2                                      IEASYS00           00006203
CMB        = (UNITR,COMM,GRAPH,CHRDR)                IEASYS00           00006303
CMD        = (B0)                                    IEASYS00           00006403
CON        = 00                                      IEASYS00           00006503
COUPLE     = XX                                      IEASYS00           00006603
CSA        = (2200,120M)                             IEASYS00           00006703
CSCBLOC    = ABOVE                                   Default            00006803
DEVSUP     = 10                                      IEASYS00           00006903
DIAG       = 01                                      IEASYSBX           00007003
DUMP       = (DASD,20-22)                            IEASYSBX           00007103
FIX        = 00                                      IEASYS00           00007203
GRS        = STAR                                    IEASYS00           00007303
GRSCNF     = 00                                      IEASYS00           00007403
GRSRNL     = 00                                      IEASYS00           00007503
IOS        = 00                                      IEASYS00           00007603
IPS        = 00                                      Default            00007703
LNK        = 00                                      Default            00007803
LNKAUTH    = LNKLST                                  IEASYS00           00007903
LOGCLS     = L                                       IEASYS00           00008003
LOGLMT     = 999999                                  IEASYS00           00008103
LOGREC     = SYS1.SY2.LOGREC                         IEASYS00           00008203
LPA        = (00,01)                                 IEASYS00           00008303
MAXCAD     = 64                                      IEASYS00           00008403
MAXUSER    = 350                                     IEASYS00           00008503
MLPA       = 00                                      IEASYS00           00008603
MSTRJCL    = 00                                      IEASYS00           00008703
NSYSLX     = 165                                     Default            00008803
OMVS       = (00,XX)                                 IEASYSBX           00008903
OPI        = YES                                     Default            00009003
OPT        = 00                                      IEASYS00           00009103
PAGE       = (PAGE.SY2.PLPA,PAGE.SY2.COMMON,         IEASYSBX           00009203
              PAGE.SY2.VOS390B.LOCAL)                                   00009303
PAGTOTL    = (20)                                    IEASYSBX           00009403
PAK        = 00                                      IEASYS00           00009503
PLEXCFG    = MULTISYSTEM                             IEASYS00           00009603
PROD       = 00                                      IEASYS00           00009703
PROG       = (A0,A1,A7,L0,LB,L1,LL,X0)               IEASYSBX           00009803
RDE        = NO                                      Default            00009903
REAL       = 0                                       IEASYS00           00010003
RER        = NO                                      Default            00010103
RSU        = 0                                       IEASYS00           00010203
RSVNONR    = 50                                      IEASYS00           00010303
RSVSTRT    = 50                                      IEASYS00           00010403
SCH        = 00                                      IEASYS00           00010503
SMF        = 00                                      IEASYS00           00010603
SMS        = 00                                      IEASYS00           00010703
SQA        = (8,9M)                                  IEASYS00           00010803
SSN        = 00                                      IEASYS00           00010903
SVC        = 00                                      IEASYS00           00011003
SYSNAME    = SY2                                     IEASYSBX           00011103
SYSP       = BX                                      Operator           00011203
VAL        = 00                                      IEASYS00           00011303
VIODSN     = SYS1.SY2.STGINDEX                       IEASYS00           00011403
VRREGN     = 0                                       IEASYS00           00011503
                                                                        00026103
*/                                                                      00026203
                                                                        00026303
Parse Source . Mode .                                                   00026403
If Mode = 'COMMAND' ! Mode = 'SUBROUTINE' Then Do                       00026503
   /* Parse Upper Arg Parm StackOption */                               00026603
   Parm = translate(arg(1))                                             00026703
   StackOption = translate(arg(2))                                      00026803
   End                                                                  00026903
Else Parse Upper Arg Parm, StackOption                                  00027003
                                                                        00027103
Select                                                                  00027203
   When Mode = 'FUNCTION' Then StackOption = 'FUNCTION'                 00027303
   When StackOption = 'FIFO' Then Nop                                   00027403
   When StackOption = 'LIFO' Then Nop                                   00027503
   When StackOption = 'NONE' Then Nop                                   00027603
   When StackOption = 'FUNCTION' Then Nop                               00027703
   Otherwise                                                            00027803
   StackOption = 'NONE'                                                 00027903
   End                                                                  00028003
                                                                        00028103
NL = '15'x                                                              00028203
FuncResp = NL                                                           00029003
                                                                        00030001
Numeric digits 10                         /* allow for fullword addr */ 00040001
CVT      = c2d(storage(10,4))                /* point to CVT         */ 00042001
PRODNAME = storage(d2x(CVT - 40),7)          /* point to MVS Version */ 00043001
If substr(PRODNAME,3,1) > 3 Then                                        00044001
  ECVT     = c2d(storage(d2x(CVT + 140),4))  /* point to CVTECVT     */ 00045001
FMIDNUM  = storage(d2x(CVT - 32),7)          /* point to fmid        */ 00046001
If substr(FMIDNUM,4,4) >= 6602 Then Do                                  00050101
   ECVTIPA  = c2d(storage(d2x(ECVT + 392),4)) /* point to IPA         */00050201
   IPASCAT  = storage(d2x(ECVTIPA + 224),63)  /* SYSCAT  card image   */00050301
   End                                                                  00050401
If substr(FMIDNUM,4,4) >  6609 Then ,                                   00050501
  IPAARCHL = storage(d2x(ECVTIPA + 2143),1)  /* ARCHLVL (1 or 2)     */ 00050601
                                                                        00050801
If StackOption = 'NONE' Then Do                                         00072301
   Say 'Initialization information from the IPA:'                       00072401
   End                                                                  00072801
                                                                        00072901
If substr(FMIDNUM,4,4) >= 6602 Then Do                                  00073001
   IPALPARM = storage(d2x(ECVTIPA + 16),8)   /* point to LOAD PARM   */ 00073101
   IPALPDSN = storage(d2x(ECVTIPA + 48),44)  /* load parm dsn name   */ 00073201
   IPAHWNAM = storage(d2x(ECVTIPA + 24),8)   /* point to HWNAME      */ 00073301
   IPALPNAM = storage(d2x(ECVTIPA + 32),8)   /* point to LPARNAME    */ 00073501
   IPAVMNAM = storage(d2x(ECVTIPA + 40),8)   /* point to VMUSERID    */ 00073701
   /**************************/                                         00073801
   /* PARMS in LOADxx        */                                         00073901
   /**************************/                                         00074001
   IPANUCID = storage(d2x(ECVTIPA + 23),1)   /* NUCLEUS ID           */ 00074101
   IPAIODF  = storage(d2x(ECVTIPA + 96),63)  /* IODF    card image   */ 00074201
   IPASPARM = storage(d2x(ECVTIPA + 160),63) /* SYSPARM card image   */ 00074301
   /*IPASCAT= storage(d2x(ECVTIPA + 224),63)*//* SYSCAT  card image   */00074401
   IPASYM   = storage(d2x(ECVTIPA + 288),63) /* IEASYM  card image   */ 00074501
   IPAPLEX  = storage(d2x(ECVTIPA + 352),63) /* SYSPLEX card image   */ 00074601
   IPAPLNUM = storage(d2x(ECVTIPA + 2148),2) /* number of parmlibs   */ 00074701
   IPAPLNUM = c2x(IPAPLNUM)                  /* convert to EBCDIC    */ 00074801
                                                                        00074901
   pOff = 0                                                             00075001
   Do p = 1 To IPAPLNUM                                                 00075101
      IPAPLIB.p = storage(d2x(ECVTIPA+416+pOff),63)/* PARMLIB cards   */00075201
      IPAPLFLG.p = storage(d2x(ECVTIPA+479+pOff),1) /* flag bits      */00075301
      If bitand(IPAPLFLG.p,'20'x) = '20'x Then ,  /* volser from cat? */00075401
         IPAPLIB.p = overlay('      ',IPAPLIB.p,46)/* no, clear it   */ 00075501
      pOff = pOff + 64                                                  00075601
      End                                                               00075701
                                                                        00075801
   IPANLID  = storage(d2x(ECVTIPA + 2144),2) /* NUCLSTxx member used */ 00075901
   IPANUCW  = storage(d2x(ECVTIPA + 2146),1) /* load wait state char */ 00076001
   Call Stack 'IPLPARM', IPALPARM                                       00076101
   Call Stack 'LOADDSN', strip(IPALPDSN)                                00076202
   Call Stack 'HWNAME', strip(IPAHWNAM)                                 00076302
   Call Stack 'LPARNAME', strip(IPALPNAM)                               00076402
   Call Stack 'VMUSERID', strip(IPAVMNAM)                               00076502
   Call Stack 'LOAD', substr(IPALPARM,5,2)                              00076601
                                                                        00076701
   If substr(FMIDNUM,4,4) >  6609 Then ,                                00076801
      Call Stack 'ARCHLVL', IPAARCHL                                    00076901
   If IPASYM   <> '' Then Call Stack 'IEASYM', strip(IPASYM)            00077002
   If IPAIODF  <> '' Then Call Stack 'IODF', strip(IPAIODF)             00077102
   If IPANUCID <> '' Then Call Stack 'NUCLEUS', IPANUCID                00077201
   If IPANLID  <> '' Then Call Stack 'NUCLST', IPANLID','IPANUCW        00077301
   Do p = 1 to IPAPLNUM                                                 00077401
      Call Stack 'PARMLIB', strip(IPAPLIB.p)                            00077502
      End                                                               00077601
   If IPASCAT  <> '' Then Call Stack 'SYSCAT', strip(IPASCAT)           00077702
   If IPASPARM <> '' Then Call Stack 'SYSPARM', strip(IPASPARM)         00077802
   If IPAPLEX  <> '' Then Call Stack 'SYSPLEX', strip(IPAPLEX)          00077902
                                                                        00078001
   /**************************/                                         00078101
   /* PARMS in IEASYSxx      */                                         00078201
   /**************************/                                         00078301
   Call BuildIPAPDEs             /* Build table for init parms       */ 00078401
                                                                        00078501
   Do i = 1 to IPAPDE.0                                                 00078601
      Call ExtractSysparm IPAPDE.i    /* extract parms from the IPA */  00078701
      End                                                               00078801
   End                                                                  00078901
                                                                        00079001
If Mode = "FUNCTION" Then Return FuncResp                               00200001
                                                                        00210001
Return 0                                                                00220001
                                                                        00221001
                                                                        00222001
Stack:                                                                  00230001
                                                                        00231001
   Parse Arg ParmName, ParmValue, ParmSource                            00240001
                                                                        00241001
   If Parm = '' Then Do                                                 00242001
      Select                                                            00242101
         When StackOption = 'FIFO' Then                                 00242201
            Queue '>'ParmName'>'ParmValue'>'ParmSource                  00242401
         When StackOption = 'LIFO' Then                                 00242601
            Push '>'ParmName'>'ParmValue'>'ParmSource                   00242801
         When StackOption = 'FUNCTION' Then                             00243001
            FuncResp = FuncResp !!,                                     00243202
                       '>'ParmName'>'ParmValue'>'ParmSource !! NL       00243302
         Otherwise                                                      00243401
         Line = left(ParmName,10) '=' ParmValue                         00243501
         Line = overlay(ParmSource, Line, 68)                           00243601
         Say Line                                                       00243701
         End                                                            00243801
      End                                                               00243901
                                                                        00244001
   Else If Parm == ParmName Then Do                                     00245001
      Select                                                            00250001
         When StackOption = 'FIFO' Then Queue ParmValue                 00260001
         When StackOption = 'LIFO' Then Push ParmValue                  00272001
         When StackOption = 'FUNCTION' Then FuncResp = ParmValue        00275001
         Otherwise                                                      00278001
         Line = left(ParmName,10) '=' ParmValue                         00279001
         Line = overlay(ParmSource, Line, 68)                           00279201
         Say Line                                                       00279301
         End                                                            00279401
      End                                                               00279501
                                                                        00279601
   Return                                                               00279701
                                                                        00279801
                                                                        00279901
ExtractSysparm:      /* Extract IEASYSxx values from the IPA         */ 00950001
                                                                        00951001
   Arg ParmName                                                         00960001
                                                                        00961001
   ParmName = strip(ParmName,T)              /* remove trailing blnks*/ 00970001
                                                                        00971001
   IPAOFF = ((I-1) * 8)                      /* offset to next entry */ 00980001
   IPASTOR = d2x(ECVTIPA + 2152 + IPAOFF)    /* point to PDE addr    */ 00990001
   IPAPDE  = c2x(storage((IPASTOR),8))       /* point to PDE         */ 01000001
                                                                        01001001
   If IPAPDE = 0 Then Return /* parm not specified and has no default */01010001
                                                                        01011001
   IPAADDR = substr(IPAPDE,1,8)              /* PARM Address         */ 01030001
   IPALEN  = x2d(substr(IPAPDE,9,4))         /* PARM length          */ 01040001
   IPAPRM  = storage((IPAADDR),IPALEN)       /* PARM                 */ 01050001
   IPASRC  = substr(IPAPDE,13,4)             /* PARM Source          */ 01060001
                                                                        01060101
   ParmValue = IPAPRM                                                   01062001
   If x2d(IPASRC) = 65535 Then ParmSource = 'Operator'                  01070001
   Else If x2d(IPASRC) = 0 Then ParmSource = 'Default'                  01080001
   Else ParmSource = 'IEASYS' !! x2c(IPASRC)                            01100001
                                                                        01101001
   Call Stack ParmName, ParmValue, ParmSource                           01110001
                                                                        01130001
   Return                                                               01420001
                                                                        01430000
                                                                        01431001
BuildIPAPDEs:        /* Build table for lookup for IPA values        */ 01440001
                                                                        01441001
   i = 1                                                                01450001
   IPAPDE.i = 'ALLOC   ' ; i = i + 1                                    01460001
   IPAPDE.i = 'APF     ' ; i = i + 1                                    01470001
   IPAPDE.i = 'APG     ' ; i = i + 1                                    01480001
   IPAPDE.i = 'BLDL    ' ; i = i + 1                                    01490001
   IPAPDE.i = 'BLDLF   ' ; i = i + 1                                    01500001
   IPAPDE.i = 'CLOCK   ' ; i = i + 1                                    01510001
   IPAPDE.i = 'CLPA    ' ; i = i + 1                                    01520001
   IPAPDE.i = 'CMB     ' ; i = i + 1                                    01530001
   IPAPDE.i = 'CMD     ' ; i = i + 1                                    01540001
   IPAPDE.i = 'CON     ' ; i = i + 1                                    01550001
   IPAPDE.i = 'CONT    ' ; i = i + 1                                    01560001
   IPAPDE.i = 'COUPLE  ' ; i = i + 1                                    01570001
   IPAPDE.i = 'CPQE    ' ; i = i + 1                                    01580001
   IPAPDE.i = 'CSA     ' ; i = i + 1                                    01590001
   IPAPDE.i = 'CSCBLOC ' ; i = i + 1                                    01600001
   IPAPDE.i = 'CVIO    ' ; i = i + 1                                    01610001
   IPAPDE.i = 'DEVSUP  ' ; i = i + 1                                    01620001
   IPAPDE.i = 'DIAG    ' ; i = i + 1                                    01630001
   IPAPDE.i = 'DUMP    ' ; i = i + 1                                    01640001
   IPAPDE.i = 'DUPLEX  ' ; i = i + 1                                    01650001
   IPAPDE.i = 'Exit    ' ; i = i + 1                                    01660001
   IPAPDE.i = 'FIX     ' ; i = i + 1                                    01670001
   IPAPDE.i = 'GRS     ' ; i = i + 1                                    01680001
   IPAPDE.i = 'GRSCNF  ' ; i = i + 1                                    01690001
   IPAPDE.i = 'GRSRNL  ' ; i = i + 1                                    01700001
   IPAPDE.i = 'ICS     ' ; i = i + 1                                    01710001
   IPAPDE.i = 'IOS     ' ; i = i + 1                                    01720001
   IPAPDE.i = 'IPS     ' ; i = i + 1                                    01730001
   IPAPDE.i = 'LNK     ' ; i = i + 1                                    01740001
   IPAPDE.i = 'LNKAUTH ' ; i = i + 1                                    01750001
   IPAPDE.i = 'LOGCLS  ' ; i = i + 1                                    01760001
   IPAPDE.i = 'LOGLMT  ' ; i = i + 1                                    01770001
   IPAPDE.i = 'LOGREC  ' ; i = i + 1                                    01780001
   IPAPDE.i = 'LPA     ' ; i = i + 1                                    01790001
   IPAPDE.i = 'MAXCAD  ' ; i = i + 1                                    01800001
   IPAPDE.i = 'MAXUSER ' ; i = i + 1                                    01810001
   IPAPDE.i = 'MLPA    ' ; i = i + 1                                    01820001
   IPAPDE.i = 'MSTRJCL ' ; i = i + 1                                    01830001
   IPAPDE.i = 'NONVIO  ' ; i = i + 1                                    01840001
   IPAPDE.i = 'NSYSLX  ' ; i = i + 1                                    01850001
   IPAPDE.i = 'NUCMAP  ' ; i = i + 1                                    01860001
   If substr(FMIDNUM,4,4) >= 6603 Then Do                               01870001
      IPAPDE.i = 'OMVS    ' ; i = i + 1                                 01880001
      End                                                               01890001
   Else Do                                                              01900001
      IPAPDE.i = 'RESERVED' ; i = i + 1                                 01910001
      End                                                               01920001
   IPAPDE.i = 'OPI     ' ; i = i + 1                                    01930001
   IPAPDE.i = 'OPT     ' ; i = i + 1                                    01940001
   IPAPDE.i = 'PAGE-OPR' ; i = i + 1                                    01950001
   IPAPDE.i = 'PAGE    ' ; i = i + 1                                    01960001
   IPAPDE.i = 'PAGNUM  ' ; i = i + 1                                    01970001
   IPAPDE.i = 'PAGTOTL ' ; i = i + 1                                    01980001
   IPAPDE.i = 'PAK     ' ; i = i + 1                                    01990001
   IPAPDE.i = 'PLEXCFG ' ; i = i + 1                                    02000001
   IPAPDE.i = 'PROD    ' ; i = i + 1                                    02010001
   IPAPDE.i = 'PROG    ' ; i = i + 1                                    02020001
   IPAPDE.i = 'PURGE   ' ; i = i + 1                                    02030001
   IPAPDE.i = 'RDE     ' ; i = i + 1                                    02040001
   IPAPDE.i = 'REAL    ' ; i = i + 1                                    02050001
   IPAPDE.i = 'RER     ' ; i = i + 1                                    02060001
   IPAPDE.i = 'RSU     ' ; i = i + 1                                    02070001
   IPAPDE.i = 'RSVNONR ' ; i = i + 1                                    02080001
   IPAPDE.i = 'RSVSTRT ' ; i = i + 1                                    02090001
   IPAPDE.i = 'SCH     ' ; i = i + 1                                    02100001
   IPAPDE.i = 'SMF     ' ; i = i + 1                                    02110001
   IPAPDE.i = 'SMS     ' ; i = i + 1                                    02120001
   IPAPDE.i = 'SQA     ' ; i = i + 1                                    02130001
   IPAPDE.i = 'SSN     ' ; i = i + 1                                    02140001
   IPAPDE.i = 'SVC     ' ; i = i + 1                                    02150001
   IPAPDE.i = 'SWAP    ' ; i = i + 1                                    02160001
   IPAPDE.i = 'SYSNAME ' ; i = i + 1                                    02170001
   IPAPDE.i = 'SYSP    ' ; i = i + 1                                    02180001
   IPAPDE.i = 'VAL     ' ; i = i + 1                                    02190001
   IPAPDE.i = 'VIODSN  ' ; i = i + 1                                    02200001
   IPAPDE.i = 'VRREGN  ' ; i = i + 1                                    02210001
   If substr(FMIDNUM,4,4) >= 6604 Then Do                               02220001
      IPAPDE.i = 'RTLS    ' ; i = i + 1                                 02230001
      End                                                               02240001
   IPAPDE.0 = i-1                                                       02250001
   Return                                                               02260001
                                                                        02270000
