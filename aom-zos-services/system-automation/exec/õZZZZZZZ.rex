GetSystemCommandPrefix: Procedure                                       03261000
                                                                        03261100
   Numeric digits 10                      /* allow for fullword addr */ 03261400
   CVT      = c2d(storage(10,4))                                        03261500
   JESCT    = c2d(storage(d2x(CVT+296),4))     /* A(JESCT) */           03261600
   SSCT     = c2d(storage(d2x(JESCT+24),4))    /* A(SSCT) */            03261700
   Do While SSCT > 0                                                    03261800
      SSCTSNAM = storage(d2x(SSCT+8),4)           /* Subsystem Name */  03261900
      If SSCTSNAM = 'JES3' Then Do                                      03262000
         SSCTSSVT = c2d(storage(d2x(SSCT+16),4))                        03262100
         SVTSYSTS = c2d(storage(d2x(SSCTSSVT+996),4))                   03262200
         If SVTSYSTS > 0 Then Do                                        03262300
            SystemPrefix = strip(storage(d2x(SVTSYSTS+1),8))            03262400
            Return SystemPrefix                                         03262600
            End                                                         03262700
         Else Return '8'                                                03262800
         End                                                            03262900
      SSCT = c2d(storage(SSCT+4),4)                                     03263000
      End                                                               03263100
   Return '8'                                                           03263300
                                                                        03263400
                                                                        03263500
GetSysplexCommandPrefix: Procedure                                      03263600
                                                                        03263800
   Numeric digits 10                      /* allow for fullword addr */ 03263900
   CVT      = c2d(storage(10,4))                                        03264000
   JESCT    = c2d(storage(d2x(CVT+296),4))     /* A(JESCT) */           03264100
   SSCT     = c2d(storage(d2x(JESCT+24),4))    /* A(SSCT) */            03264200
   Do While SSCT > 0                                                    03264300
      SSCTSNAM = storage(d2x(SSCT+8),4)           /* Subsystem Name */  03264400
      If SSCTSNAM = 'JES3' Then Do                                      03264500
         SSCTSSVT = c2d(storage(d2x(SSCT+16),4))                        03264600
         SVTPLEXS = c2d(storage(d2x(SSCTSSVT+1000),4))                  03264800
         If SVTPLEXS > 0 Then Do                                        03265200
            SysplexPrefix = strip(storage(d2x(SVTPLEXS+1),8))           03265300
            Return SysplexPrefix                                        03265500
            End                                                         03265600
         Else Return '*'                                                03265700
         End                                                            03265800
      SSCT = c2d(storage(SSCT+4),4)                                     03266000
      End                                                               03266100
   Return '*'                                                           03266200
/* REXX */                                                              03266301
/*                                       */                             03266401
/* AUTHOR: Mark Zelden                   */                             03266501
/*                                       */                             03266601
/* Trace ?r */                                                          03266701
/*********************************************************************/ 03266801
/* DISPLAY SYSTEM INFORMATION ON TERMINAL                            */ 03266901
/*********************************************************************/ 03267001
/* EXECUTION SYNTAX:                                                 */ 03268001
/*                                                                   */ 03269001
/* TSO %IPLINFO <option>                                             */ 03270001
/*                                                                   */ 03280001
/* VALID OPTIONS ARE 'ALL' (default), 'IPL', 'VERSION', 'STOR',      */ 03290001
/*                    'CPU', 'IPA', 'SYMBOLS', 'VMAP', 'PAGE', and   */ 03300001
/*                    'SUB'.                                         */ 03310001
/*                                                                   */ 03320001
/* Examples:                                                         */ 03330001
/*  TSO %IPLINFO         (Display all information)                   */ 03340001
/*  TSO %IPLINFO VMAP    (Display a Virtual Storage Map)             */ 03350001
/*  TSO %IPLINFO SYMBOLS (Display Static System Symbols)             */ 03360001
/*  TSO %IPLINFO SUB     (Display Subsystem Information)             */ 03370001
/*                                                                   */ 03380001
/* Sample Unix System Services WEB Server execution via links:       */ 03390001
/*  <a href="/cgi-bin/iplinfo">MVS Information</a>                   */ 03400001
/*  <a href="/cgi-bin/iplinfo?vmap">Virtual Storage Map</a>          */ 03410001
/*  <a href="/cgi-bin/iplinfo?symbols">Static System Symbols</a>     */ 03420001
/*  <a href="/cgi-bin/iplinfo?sub">Subsystem Information</a>         */ 03430001
/*                                                                   */ 03440001
/*********************************************************************/ 03450001
LASTUPD = '01/11/2002'                       /* date of last update  */ 03460001
/*********************************************************************/ 03470001
Arg OPTION                                                              03480001
Parse source . . . . . . . ENV . .                                      03490001
If ENV <> 'OMVS' then                        /* are we under unix ?  */ 03500001
  If Sysvar(SYSISPF)='ACTIVE' then do        /* no, is ISPF active?  */ 03510001
    Address ISREDIT "MACRO (OPTION)"    /* YES - allow use as macro  */ 03520001
    OPTION = Translate(OPTION)   /* ensure upper case for edit macro */ 03530001
    Address ISPEXEC "VGET ZENVIR"            /* ispf version         */ 03540001
    SYSISPF = 'ACTIVE'                       /* set SYSISPF = ACTIVE */ 03550001
  End                                                                   03560001
If OPTION <> 'IPL'     & OPTION <> 'VERSION' & OPTION <> 'STOR'    &,   03570001
   OPTION <> 'CPU'     & OPTION <> 'IPA'     & OPTION <> 'SYMBOLS' &,   03580001
   OPTION <> 'VMAP'    & OPTION <> 'PAGE'    & OPTION <> 'SUB' ,        03590001
   then OPTION = 'ALL'                                                  03600001
Numeric digits 10                           /* dflt of 9 not enough  */ 03610001
Call HEADING                                /* Heading sub-routine   */ 03620001
Call COMMON            /* control blocks needed by multiple routines */ 03630001
If OPTION = 'ALL' then do                                               03640001
  Call IPL                                  /* IPL information       */ 03650001
  Call VERSION                              /* Version information   */ 03660001
  Call STOR                                 /* Storage information   */ 03670001
  Call CPU                                  /* CPU information       */ 03680001
  Call IPA                                  /* Initialization info.  */ 03690001
  Call SYMBOLS                              /* Symbols information   */ 03700001
  Call VMAP                                 /* Virt. Storage Map     */ 03710001
  Call PAGE                                 /* Page DSN information  */ 03720001
  Call SUB                                  /* Subsystem information */ 03730001
End                                                                     03740001
Else interpret call OPTION                                              03750001
/*********************************************************************/ 03760001
/* Done looking at all control blocks                                */ 03770001
/*********************************************************************/ 03780001
Queue ''  /* null queue to end stack   */                               03790001
/*********************************************************************/ 03800001
/* If ISPF is active, browse output - otherwise write to the terminal*/ 03810001
/*********************************************************************/ 03820001
If SYSISPF = 'ACTIVE' then call BROWSE_ISPF  /* ISPF active?         */ 03830001
Else do queued()                             /* ISPF is not active   */ 03840001
  Parse pull line                            /* pull queued lines    */ 03850001
  Say line                                   /* say lines            */ 03860001
End /* else do  */                                                      03870001
Exit 0                                       /* End IPLINFO - RC 0   */ 03880001
/*********************************************************************/ 03890001
/*  End of main IPLINFO code                                         */ 03900001
/*********************************************************************/ 03910001
/*  Start of sub-routines                                            */ 03920001
/*********************************************************************/ 03930001
HEADING:             /* Heading sub-routine                          */ 03940001
If ENV = 'OMVS' then do                    /* Are we under OMVS?     */ 03950001
  Do CKWEB = __ENVIRONMENT.0 to 1 by -1    /* check env. vars        */ 03960001
     If pos('HTTP_',__ENVIRONMENT.CKWEB) <> 0 then do  /* web server */ 03970001
       Say 'Content-type: text/html'                                    03980001
       Say ''                                                           03990001
       Say '<title>Mark''s MVS Utilities - IPLINFO</title>'             04000001
       Say '<meta name="author" content="Mark Zelden -' ,               04010001
           'mzeldenõflash.net">'                                        04020001
       Say '<meta name="description" content="' !! ,                    04030001
           'IPLINFO -' OPTION 'option.' ,                               04040001
           'Last updated on' LASTUPD !!'. Written by' ,                 04050001
           'Mark Zelden. Mark''s MVS Utilities -' ,                     04060001
           'http://home.flash.net/-mzelden/mvsutil.html">'              04070001
       Say '<meta http-equiv="pragma" content="no-cache">'              04080001
       Say '<body BGCOLOR="#000000" TEXT="#00FFFF">'                    04090001
       Say '<pre>'                                                      04100001
       Leave                               /* exit loop              */ 04110001
     End /* if pos */                                                   04120001
  End /* do CKWEB */                                                    04130001
End                                                                     04140001
Call RDATE TODAY                           /* call RDATE sub-routine */ 04150001
DAY      = Word(RESULT,3)                  /* weekday from RDATE     */ 04160001
DATE     = Substr(RESULT,1,10)             /* date as MM/DD/YYYY     */ 04170001
JUL      = Substr(RESULT,7,8)              /* date as YYYY.DDD       */ 04180001
CURNNNNN = Substr(RESULT,16,5)             /* date as NNNNN          */ 04190001
Queue '********************************************************' !! ,   04200001
      '***********************'                                         04210001
Queue '************************  SYSTEM INFORMATION  **********' !! ,   04220001
      '***********************'                                         04230001
Queue '********************************************************' !! ,   04240001
      '***********************'                                         04250001
Queue ' '                                                               04260001
Queue 'Today is 'DAY DATE '('JUL'). The local time is 'TIME()'.'        04270001
return                                                                  04280001
                                                                        04290001
COMMON:              /* Control blocks needed by multiple routines   */ 04300001
CVT      = C2d(Storage(10,4))                /* point to CVT         */ 04310001
PRODNAME = Storage(D2x(CVT - 40),7)          /* point to mvs version */ 04320001
If Substr(PRODNAME,3,1) > 3 then                                        04330001
  ECVT     = C2d(Storage(D2x(CVT + 140),4))  /* point to CVTECVT     */ 04340001
FMIDNUM  = Storage(D2x(CVT - 32),7)          /* point to fmid        */ 04350001
JESCT    = C2d(Storage(D2x(CVT + 296),4))    /* point to JESCT       */ 04360001
JESPJESN = Storage(D2x(JESCT + 28),4)        /* name of primary JES  */ 04370001
CSD      = C2d(Storage(D2x(CVT + 660),4))    /* point to CSD         */ 04380001
SMCA     = Storage(D2x(CVT + 196),4)         /* point to SMCA        */ 04390001
SMCA     = Bitand(SMCA,'7FFFFFFF'x)          /* zero high order bit  */ 04400001
SMCA     = C2d(SMCA)                         /* convert to decimal   */ 04410001
MODEL    = C2d(Storage(D2x(CVT - 6),2))      /* point to cpu model   */ 04420001
/*********************************************************************/ 04430001
/*  The CPU model is stored in packed decimal format with no sign,   */ 04440001
/*  so to make the model printable, it needs to be converted back    */ 04450001
/*  to hex.                                                          */ 04460001
/*********************************************************************/ 04470001
MODEL    = D2x(MODEL)                        /* convert back to hex  */ 04480001
If Substr(FMIDNUM,4,4) >= 6602 then do                                  04490001
  ECVTIPA  = C2d(Storage(D2x(ECVT + 392),4)) /* point to IPA         */ 04500001
  IPASCAT  = Storage(D2x(ECVTIPA + 224),63)  /* SYSCAT  card image   */ 04510001
End                                                                     04520001
If Substr(FMIDNUM,4,4) >  6609 then ,                                   04530001
  IPAARCHL = Storage(D2x(ECVTIPA + 2143),1)  /* ARCHLVL (1 or 2)     */ 04540001
Return                                                                  04550001
                                                                        04560001
IPL:                 /* IPL information sub-routine                  */ 04570001
Queue ' '                                                               04580001
/*********************************************************************/ 04590001
/*  The IPL date is stored in packed decimal format - so to make     */ 04600001
/*  the date printable, it needs to be converted back to hex and     */ 04610001
/*  the packed sign needs to be removed.                             */ 04620001
/*********************************************************************/ 04630001
IPLTIME  = C2d(Storage(D2x(SMCA + 336),4))   /* IPL Time - binary    */ 04640001
IPLDATE  = C2d(Storage(D2x(SMCA + 340),4))   /* IPL Date - 0CYYDDDF  */ 04650001
If IPLDATE  >= 16777231 then do              /*          is C = 1 ?  */ 04660001
  IPLDATE  = D2x(IPLDATE)                    /* convert back to hex  */ 04670001
  IPLDATE  = Substr(IPLDATE,2,5)             /* keep YYDDD           */ 04680001
  IPLDATE  = '20'IPLDATE                     /* use 21st century date*/ 04690001
End                                                                     04700001
Else do                                                                 04710001
  IPLDATE  = D2x(IPLDATE)                    /* convert back to hex  */ 04720001
  IPLDATE  = Left(IPLDATE,5)                 /* keep YYDDD           */ 04730001
  IPLDATE  = '19'IPLDATE                     /* use 20th century date*/ 04740001
End                                                                     04750001
IPLYYYY  = Substr(IPLDATE,1,4)               /* YYYY portion of date */ 04760001
IPLDDD   = Substr(IPLDATE,5,3)               /* DDD  portion of date */ 04770001
Call RDATE IPLYYYY IPLDDD                    /* call RDATE subroutine*/ 04780001
IPLDAY   = Word(RESULT,3)                    /* weekday from RDATE   */ 04790001
IPLDATE  = Substr(RESULT,1,10)               /* date as MM/DD/YYYY   */ 04800001
IPLJUL   = Substr(RESULT,7,8)                /* date as YYYY.DDD     */ 04810001
IPLNNNNN = Substr(RESULT,16,5)               /* date as NNNNN        */ 04820001
IPLHH    = Right(IPLTIME%100%3600,2,'0')     /* IPL hour             */ 04830001
IPLMM    = Right(IPLTIME%100//3600%60,2,'0') /* IPL minute           */ 04840001
IPLSS    = Right(IPLTIME%100//60,2,'0')      /* IPL seconds          */ 04850001
IPLTIME  = IPLHH':'IPLMM':'IPLSS             /* time in HH:MM:SS     */ 04860001
/*                                                                   */ 04870001
ASMVT    = C2d(Storage(D2x(CVT + 704),4))    /* point to ASMVT       */ 04880001
CLPABYTE = Storage(D2x(ASMVT + 1),1)         /* point to CLPA byte   */ 04890001
CHKCLPA  = Bitand(CLPABYTE,'8'x)             /* check for B'1000'    */ 04900001
CHKCLPA  = C2d(CHKCLPA)                      /* convert to decimal   */ 04910001
If CHKCLPA < 8 then IPLCLPA = 'with CLPA'    /* bit off - CLPA       */ 04920001
  Else IPLCLPA = 'without CLPA'              /* bit on  - no CLPA    */ 04930001
RESUCB   = C2d(Storage(D2x(JESCT + 4),4))    /* point to SYSRES UCB  */ 04940001
IPLVOL   = Storage(D2x(RESUCB + 28),6)       /* point to IPL volume  */ 04950001
If Substr(PRODNAME,3,1) < 5 then ,                                      04960001
  IPLADDR  = Storage(D2x(RESUCB + 13),3)     /* point to IPL address */ 04970001
Else do                                                                 04980001
  CVTSYSAD = C2d(Storage(D2x(CVT + 48),4))   /* point to UCB address */ 04990001
  IPLADDR  = Storage(D2x(CVTSYSAD + 4),2)    /* point to IPL UCB     */ 05000001
  IPLADDR  = C2x(IPLADDR)                    /* convert to EBCDIC    */ 05010001
End                                                                     05020001
GRSNAME  = Storage(D2x(CVT + 340),8)         /* point to system name */ 05030001
GRSNAME  = Strip(GRSNAME,T)                  /* del trailing blanks  */ 05040001
SMFNAME  = Storage(D2x(SMCA + 16),4)         /* point to SMF name    */ 05050001
SMFNAME  = Strip(SMFNAME,T)                  /* del trailing blanks  */ 05060001
If Substr(FMIDNUM,4,4) <= 6609 then do       /* CAXWA avail B4 R10   */ 05070001
  AMCBS    = C2d(Storage(D2x(CVT + 256),4))  /* point to AMCBS       */ 05080001
  ACB      = C2d(Storage(D2x(AMCBS + 8),4))  /* point to ACB         */ 05090001
  CAXWA    = C2d(Storage(D2x(ACB + 64),4))   /* point to CAXWA       */ 05100001
  MCATDSN  = Storage(D2x(CAXWA + 52),44)     /* master catalog dsn   */ 05110001
  MCATDSN  = Strip(MCATDSN,T)                /* remove trailing blnks*/ 05120001
  MCATUCB  = C2d(Storage(D2x(CAXWA + 28),4)) /* point to mcat UCB    */ 05130001
  MCATVOL  = Storage(D2x(MCATUCB + 28),6)    /* master catalog VOLSER*/ 05140001
End                                                                     05150001
Else do                                      /* OS/390 R10 and above */ 05160001
  MCATDSN  = Strip(Substr(IPASCAT,11,44))    /* master catalog dsn   */ 05170001
  MCATVOL  = Substr(IPASCAT,1,6)             /* master catalog VOLSER*/ 05180001
End                                                                     05190001
Queue 'The last IPL was 'IPLDAY IPLDATE '('IPLJUL')' ,                  05200001
      'at 'IPLTIME' ('CURNNNNN - IPLNNNNN' days ago).'                  05210001
Queue 'The IPL was done 'IPLCLPA'.'                                     05220001
Queue 'The system IPL address was 'IPLADDR' ('IPLVOL').'                05230001
If Substr(PRODNAME,3,1) > 3 then do                                     05240001
  ECVTSPLX = Storage(D2x(ECVT+8),8)          /* point to SYSPLEX name*/ 05250001
  ECVTLOAD = Storage(D2x(ECVT+160),8)        /* point to LOAD PARM   */ 05260001
  IPLPARM  = Strip(ECVTLOAD,T)               /* del trailing blanks  */ 05270001
  SEPPARM  = Substr(IPLPARM,1,4) Substr(IPLPARM,5,2),                   05280001
             Substr(IPLPARM,7,1) Substr(IPLPARM,8,1)                    05290001
  SEPPARM  = Strip(SEPPARM,T)                /* del trailing blanks  */ 05300001
  Queue 'The IPL LOAD PARM used was 'IPLPARM' ('SEPPARM').'             05310001
  If Substr(FMIDNUM,4,4) >= 5520 then do                                05320001
    ECVTHDNM = Storage(D2x(ECVT+336),8)      /* point to hardware nam*/ 05330001
    ECVTLPNM = Storage(D2x(ECVT+344),8)      /* point to LPAR name   */ 05340001
    If ECVTHDNM <> ' ' & ECVTLPNM <> ' ' then do                        05350001
      CSDPLPN  = C2d(Storage(D2x(CSD + 252),1)) /* point to LPAR #   */ 05360001
      Queue 'The Processor name is' Strip(ECVTHDNM)'.' ,                05370001
             'The LPAR name is' Strip(ECVTLPNM)' (LPAR #'CSDPLPN').'    05380001
    End                                                                 05390001
    Else if ECVTHDNM <> ' ' then ,                                      05400001
      Queue 'The Processor name is' Strip(ECVTHDNM)'.'                  05410001
    Queue 'The SYSPLEX name is' Strip(ECVTSPLX)'.'                      05420001
  End  /* if Substr(FMIDNUM,4,4) >= 5520*/                              05430001
End                                                                     05440001
Queue 'The GRS system id is 'GRSNAME'. The SMF system id is 'SMFNAME'.' 05450001
If Substr(PRODNAME,3,1) < 5 then do                                     05460001
  IOCON    = Storage(D2x(CVTEXT2 + 6),2)       /* HCD IODFxx or MVSCP*/ 05470001
                                               /* IOCONFIG ID=xx     */ 05480001
  Queue 'The currently active IOCONFIG or HCD IODF is 'IOCON'.'         05490001
End                                                                     05500001
Else do                                                                 05510001
  CVTIXAVL = C2d(Storage(D2x(CVT+124),4))      /* point to IOCM      */ 05520001
  IOCIOVTP = C2d(Storage(D2x(CVTIXAVL+208),4)) /* pt to IOS Vect Tbl */ 05530001
  CDA      = C2d(Storage(D2x(IOCIOVTP+24),4))  /* point to CDA       */ 05540001
  IODF     = Storage(D2X(CDA+32),44)           /* point to IODF name */ 05550001
  IODF     = Strip(IODF,T)                     /* del trailing blanks*/ 05560001
  CONFIGID = Storage(D2X(CDA+92),8)            /* point to CONFIG    */ 05570001
  EDT      = Storage(D2X(CDA+104),2)           /* point to EDT       */ 05580001
  IOPROC   = Storage(D2X(CDA+124),8)           /* point to IODF Proc */ 05590001
  IODATE   = Storage(D2X(CDA+156),8)           /* point to IODF date */ 05600001
  IOTIME   = Storage(D2X(CDA+164),8)           /* point to IODF time */ 05610001
  IODESC   = Storage(D2X(CDA+172),16)          /* point to IODF desc */ 05620001
  Queue 'The currently active IODF data set is 'IODF'.'                 05630001
  Queue '  Configuration ID =' CONFIGID ' EDT ID =' EDT                 05640001
  If Substr(IOPROC,1,1) <> '00'x  & ,                                   05650001
     Substr(IOPROC,1,1) <> '40'x then do       /* is token there?    */ 05660001
    Queue '  TOKEN: Processor  Date      Time      Description'         05670001
    Queue '         'IOPROC'   'IODATE'  'IOTIME'  'IODESC              05680001
  End                                                                   05690001
End                                                                     05700001
Queue 'The Master Catalog is 'MCATDSN' on 'MCATVOL'.'                   05710001
/*If OPTION = 'IPL' then interpret call 'VERSION' */ /* incl version*/  05720001
Return                                                                  05730001
                                                                        05740001
VERSION:             /* Version information sub-routine              */ 05750001
Queue ' '                                                               05760001
Call SUB FINDJES  /* call SUB routine with FINDJES option            */ 05770001
If JESPJESN = 'JES3' then do                 /* Is this JES3?        */ 05780001
  If ENV = 'OMVS' then do  /* running under Unix System Services     */ 05790001
    JES3FMID = Storage(D2x(JESSSVT+644),8)      /* JES3 FMID         */ 05800001
    Select  /* determine JES3 version from FMID  */                     05810001
      When JES3FMID = 'HJS5521' then JESLEV = 'SP 5.2.1'                05820001
      When JES3FMID = 'HJS6601' then JESLEV = 'OS 1.1.0'                05830001
      When JES3FMID = 'HJS6604' then JESLEV = 'OS 2.4.0'                05840001
      When JES3FMID = 'HJS6606' then JESLEV = 'OS 2.6.0'                05850001
      When JES3FMID = 'HJS6608' then JESLEV = 'OS 2.8.0'                05860001
      When JES3FMID = 'HJS6609' then JESLEV = 'OS 2.9.0'                05870001
      When JES3FMID = 'HJS7703' then JESLEV = 'OS 2.10'                 05880001
      Otherwise JESLEV = JES3FMID /* if not in tbl, use FMID as ver  */ 05890001
    End /* select */                                                    05900001
    JESNODE  = '*not_avail*'                 /* can't do under USS   */ 05910001
  End /* if env = 'omvs' */                                             05920001
  Else do /* if not running under Unix System Services, use TSO VARs */ 05930001
    JESLEV   = SYSVAR(SYSJES)                /* TSO/E VAR for JESLVL */ 05940001
    JESNODE  = SYSVAR(SYSNODE)               /* TSO/E VAR for JESNODE*/ 05950001
  End                                                                   05960001
End                                                                     05970001
Else do  /* JES2 */                                                     05980001
  JESLEV   = Strip(Storage(D2x(JESSUSE),8))  /* JES2 Version         */ 05990001
  Select                                                                06000001
    When Substr(JESLEV,1,6) == 'OS 1.1' ! , /* OS/390 1.1  or        */ 06010001
      Substr(JESLEV,1,4) == 'SP 5' then ,    /* ESA V5 JES2          */ 06020001
      JESNODE  = Strip(Storage(D2x(JESSUS2+336),8)) /*   JES2 NODE   */ 06030001
    When Substr(JESLEV,1,6) == 'OS 2.1' then, /* OS/390 2.10 and >   */ 06040001
      JESNODE  = Strip(Storage(D2x(JESSUS2+452),8)) /* JES2 NODE     */ 06050001
    When Substr(JESLEV,1,5) == 'OS 1.' ! ,   /* OS/390 1.2           */ 06060001
      Substr(JESLEV,1,5) == 'OS 2.' then,    /*  through OS/390 2.9  */ 06070001
      JESNODE  = Strip(Storage(D2x(JESSUS2+372),8)) /* JES2 NODE     */ 06080001
    Otherwise ,                              /* Lower than ESA V5    */ 06090001
      JESNODE  = SYSVAR(SYSNODE)             /* TSO/E VAR for JESNODE*/ 06100001
  End  /* select */                                                     06110001
End /* else do */                                                       06120001
/*                                                                   */ 06130001
CVTRAC   = C2d(Storage(D2x(CVT + 992),4))    /* point to RACF CVT    */ 06140001
RCVTID   = Storage(D2x(CVTRAC),4)            /* point to RCVTID      */ 06150001
                                             /* RCVT, ACF2, or RTSS  */ 06160001
If RCVTID = 'RCVT' then RCVTID = 'RACF'      /* RCVT is RACF         */ 06170001
If RCVTID = 'RTSS' then RCVTID = 'Top Secret'  /* RTSS is Top Secret */ 06180001
RACFVRM  = Storage(D2x(CVTRAC + 616),4)      /* RACF Ver/Rel/Mod     */ 06190001
RACFVER  = Substr(RACFVRM,1,1)               /* RACF Version         */ 06200001
RACFREL  = Substr(RACFVRM,2,2)               /* RACF Release         */ 06210001
RACFREL  = Format(RACFREL)                   /* Remove leading 0     */ 06220001
RACFMOD  = Substr(RACFVRM,4,1)               /* RACF MOD level       */ 06230001
RACFLEV  = RACFVER !! '.' !! RACFREL !! '.' !! RACFMOD                  06240001
/*                                                                   */ 06250001
CVTDFA   = C2d(Storage(D2x(CVT + 1216),4))   /* point to DFP ID table*/ 06260001
DFAPROD  = C2d(Storage(D2x(CVTDFA +16),1))   /* point to relese byte */ 06270001
If DFAPROD = 0 then do                       /* DFP not DF/SMS       */ 06280001
  DFAREL   = C2x(Storage(D2x(CVTDFA+2),2))   /* point to DFP release */ 06290001
  DFPVER   = Substr(DFAREL,1,1)              /* DFP Version          */ 06300001
  DFPREL   = Substr(DFAREL,2,1)              /* DFP Release          */ 06310001
  DFPMOD   = Substr(DFAREL,3,1)              /* DFP Mod Lvl          */ 06320001
  DFPRD    = 'DFP'                           /* product is DFP       */ 06330001
  DFLEV    = DFPVER !! '.' !! DFPREL !! '.' !! DFPMOD                   06340001
End                                                                     06350001
Else do                                      /* DFSMS not DFP        */ 06360001
  DFARELS  = C2x(Storage(D2x(CVTDFA+16),4))  /* point to DF/SMS rel  */ 06370001
  DFAVER   = X2d(Substr(DFARELS,3,2))        /* DF/SMS Version       */ 06380001
  DFAREL   = X2d(Substr(DFARELS,5,2))        /* DF/SMS Release       */ 06390001
  DFAMOD   = X2d(Substr(DFARELS,7,2))        /* DF/SMS Mod Lvl       */ 06400001
  DFPRD    = 'DFSMS'                         /* product is DF/SMS    */ 06410001
  DFLEV    = DFAVER !! '.' !! DFAREL !! '.' !! DFAMOD                   06420001
End                                                                     06430001
/*                                                                   */ 06440001
CVTTVT   = C2d(Storage(D2x(CVT + 156),4))    /* point to TSO vect tbl*/ 06450001
TSVTLVER = Storage(D2x(CVTTVT+100),1)        /* point to TSO Version */ 06460001
TSVTLREL = Storage(D2x(CVTTVT+101),2)        /* point to TSO Release */ 06470001
TSVTLREL = Format(TSVTLREL)                  /* Remove leading 0     */ 06480001
TSVTLMOD = Storage(D2x(CVTTVT+103),1)        /* point to TSO Mod Lvl */ 06490001
TSOLEV   = TSVTLVER !! '.' !! TSVTLREL !! '.' !! TSVTLMOD               06500001
/*                                                                   */ 06510001
CVTEXT2  = C2d(Storage(D2x(CVT + 328),4))    /* point to CVTEXT2     */ 06520001
CVTATCVT = C2d(Storage(D2x(CVTEXT2 + 65),3)) /* point to VTAM AVT    */ 06530001
ISTATCVT = C2d(Storage(D2x(CVTATCVT + 0),4)) /* point to VTAM CVT    */ 06540001
ATCVTLVL = Storage(D2x(ISTATCVT + 0),8)      /* VTAM Rel Lvl VOVRP   */ 06550001
VTAMVER  = Substr(ATCVTLVL,3,1)              /* VTAM Version   V     */ 06560001
VTAMREL  = Substr(ATCVTLVL,4,1)              /* VTAM Release    R    */ 06570001
VTAMMOD  = Substr(ATCVTLVL,5,1)              /* VTAM Mod Lvl     P   */ 06580001
If VTAMMOD = ' ' then VTAMLEV =  VTAMVER !! '.' !! VTAMREL              06590001
   else VTAMLEV =  VTAMVER !! '.' !! VTAMREL !! '.' !! VTAMMOD          06600001
/*                                                                   */ 06610001
If Substr(PRODNAME,3,1) < 6 then                                        06620001
  Queue 'The MVS version is 'PRODNAME' - FMID 'FMIDNUM'.'               06630001
Else do                                                                 06640001
  PRODNAM2 = Storage(D2x(ECVT+496),16)       /* point to product name*/ 06650001
  PRODNAM2 = Strip(PRODNAM2,T)               /* del trailing blanks  */ 06660001
  VER      = Storage(D2x(ECVT+512),2)        /* point to version     */ 06670001
  REL      = Storage(D2x(ECVT+514),2)        /* point to release     */ 06680001
  MOD      = Storage(D2x(ECVT+516),2)        /* point to mod level   */ 06690001
  VRM      = VER'.'REL'.'MOD                                            06700001
  Queue 'The OS version is 'PRODNAM2 VRM' - FMID 'FMIDNUM'.'            06710001
End                                                                     06720001
Queue 'The primary job entry subsystem is 'JESPJESN'.'                  06730001
Queue 'The 'JESPJESN 'level is 'JESLEV'.' ,                             06740001
      'The 'JESPJESN 'node name is 'JESNODE'.'                          06750001
If RCVTID <> 'RACF' ! RACFVRM < '2608' then ,                           06760001
 Queue 'The security software is 'RCVTID'.' ,                           06770001
       'The RACF level is 'RACFLEV'.'                                   06780001
Else ,                                                                  06790001
 Queue 'The security software is OS/390 Security Server (RACF).' ,      06800001
       'The FMID is HRF' !! RACFVRM !! '.'                              06810001
Queue 'The' DFPRD 'level is' DFLEV'.'                                   06820001
Queue 'The TSO level is 'TSOLEV'.'                                      06830001
If SYSISPF = 'ACTIVE' then do                /* is ISPF active?      */ 06840001
  Address ISPEXEC "VGET ZISPFOS"             /* yes, is it OS?390?   */ 06850001
  If RC = 0 then do                          /* yes, get OS/390 var  */ 06860001
    ISPFLEV = Substr(ZISPFOS,10,15)          /* only need version    */ 06870001
    Queue 'The ISPF level is 'ISPFLEV'.'                                06880001
  End  /* if RC */                                                      06890001
  Else do                          /* not OS/390 - use old variables */ 06900001
    Address ISPEXEC "VGET ZPDFREL"           /* get pdf release info */ 06910001
    ISPFLEV  = Substr(ZENVIR,6,3)            /* ISPF level           */ 06920001
    PDFLEV   = Substr(ZPDFREL,5,3)           /* PDF  level           */ 06930001
    Queue 'The ISPF level is 'ISPFLEV'. The PDF level is' PDFLEV'.'     06940001
  End /* else do */                                                     06950001
End  /* if SYSISPF */                                                   06960001
Queue 'The VTAM level is 'VTAMLEV'.'                                    06970001
Return                                                                  06980001
                                                                        06990001
STOR:                /* Storage information sub-routine              */ 07000001
Queue ' '                                                               07010001
CVTRLSTG = C2d(Storage(D2x(CVT + 856),4))    /* point to store at IPL*/ 07020001
CVTRLSTG = CVTRLSTG/1024                     /* convert to Megabytes */ 07030001
CVTEORM  = C2d(Storage(D2x(CVT + 312),4))    /* potential real high  */ 07040001
CVTEORM  = (CVTEORM+1)/1024/1024             /* convert to Megabytes */ 07050001
RCE      = C2d(Storage(D2x(CVT + 1168),4))   /* point to RCE         */ 07060001
ESTOR    = C2d(Storage(D2x(RCE + 160),4))    /* point to ESTOR frames*/ 07070001
ESTOR    = ESTOR*4/1024                      /* convert to Megabytes */ 07080001
Call STORAGE_GDA_LDA                                                    07090001
Queue 'The real storage size at IPL time was 'Format(CVTRLSTG,,0)'M.'   07100001
Queue 'The potential real storage size is' ,                            07110001
                     Format(CVTEORM,,0)'M.'                             07120001
If ESTOR > 0 then                                                       07130001
  Queue 'The expanded storage size is 'ESTOR'M.'                        07140001
Else                                                                    07150001
  Queue 'The system has no expanded storage.'                           07160001
Queue 'The private area size <16M is 'GDAPVTSZ'K.'                      07170001
Queue 'The private area size >16M is 'GDAEPVTS'M.'                      07180001
Queue 'The CSA size <16M is 'GDACSASZ'K.'                               07190001
Queue 'The CSA size >16M is 'GDAECSAS'K.'                               07200001
Queue 'The SQA size <16M is 'GDASQASZ'K.'                               07210001
Queue 'The SQA size >16M is 'GDAESQAS'K.'                               07220001
Queue 'The maximum V=R region size is 'GDAVRSZ'K.'                      07230001
Queue 'The default V=R region size is 'GDAVREGS'K.'                     07240001
Queue 'The maximum V=V region size is 'LDASIZEA'K.'                     07250001
Return                                                                  07260001
                                                                        07270001
CPU:                 /* CPU information sub-routine                  */ 07280001
Queue ' '                                                               07290001
NUMCPU   = C2d(Storage(D2x(CSD + 10),2))     /* point to # of CPUS   */ 07300001
/*                                                                   */ 07310001
Queue 'The CPU model number is 'MODEL'.'                                07320001
Queue 'The number of online CPUs is 'NUMCPU'.'                          07330001
/*                                                                   */ 07340001
PCCAVT    = C2d(Storage(D2x(CVT + 764),4))   /* point to PCCA vect tb*/ 07350001
CPNUM     = 0                                                           07360001
FOUNDCPUS = 0                                                           07370001
Do until FOUNDCPUS = NUMCPU                                             07380001
PCCA = C2d(Storage(D2x(PCCAVT + CPNUM*4),4)) /* point to PCCA        */ 07390001
  If PCCA <> 0 then do                                                  07400001
    CPUVER  = Storage(D2x(PCCA + 4),2)       /* point to VERSION     */ 07410001
    CPUID   = Storage(D2x(PCCA + 6),10)      /* point to CPUID       */ 07420001
    IDSHORT = Substr(CPUID,2,5)                                         07430001
    Queue 'The CPU serial number for CPU 'CPNUM' is ' !! ,              07440001
     CPUID' ('IDSHORT'), version code' CPUVER'.'                        07450001
    FOUNDCPUS = FOUNDCPUS + 1                                           07460001
  End                                                                   07470001
CPNUM = CPNUM + 1                                                       07480001
End  /* do until  */                                                    07490001
/**************************************************/                    07500001
/* SUs/SEC and MIPS calculations                  */                    07510001
/* SYS1.NUCLEUS(IEAVNP10) CSECT IRARMCPU          */                    07520001
/**************************************************/                    07530001
RMCT     = C2d(Storage(D2x(CVT+604),4))      /* point to RMCT        */ 07540001
SU       = C2d(Storage(D2x(RMCT+64),4))      /* CPU Rate Adjustment  */ 07550001
SUSEC    = Format((16000000/SU),7,2)         /* SUs per second       */ 07560001
MIPS     = Format((SUSEC/48.5) * NUMCPU,6,2) /* SRM MIPS calculation */ 07570001
Queue 'The service units per second per online CPU is' Strip(SUSEC)'.'  07580001
Queue 'The approximate total MIPS (SUs/SEC / 48.5 * #CPUs)' ,           07590001
      'is' Strip(MIPS)'.'                                               07600001
/**************************************************/                    07610001
/* Central Processing Complex Node Descriptor     */                    07620001
/**************************************************/                    07630001
If Substr(PRODNAME,3,1) >= 5 then do                                    07640001
  CVTHID   = C2d(Storage(D2x(CVT + 1068),4))   /* point to SHID      */ 07650001
  CPCND_FLAGS = Storage(D2x(CVTHID+22),1)      /* pnt to CPCND FLAGS */ 07660001
  If CPCND_FLAGS <> 0 then do                  /* Is there a CPC?    */ 07670001
    CPCND_VALID = Bitand(CPCND_FLAGS,'E0'x)    /* Valid flags        */ 07680001
    CPCND_INVALID = Bitand('40'x)              /* Invalid flag       */ 07690001
    If CPCND_VALID <> CPCND_INVALID then do    /* Is it valid?       */ 07700001
      CPCND_TYPE  = Storage(D2x(CVTHID+26),6)  /* Type               */ 07710001
      CPCND_MODEL = Storage(D2x(CVTHID+32),3)  /* Model              */ 07720001
      CPCND_MAN   = Storage(D2x(CVTHID+35),3)  /* Manufacturer       */ 07730001
      CPCND_PLANT = Storage(D2x(CVTHID+38),2)  /* Plant of manufact. */ 07740001
      CPCND_SEQNO = Storage(D2x(CVTHID+40),12) /* Sequence number    */ 07750001
      CPC_ID      = C2x(Storage(D2x(CVTHID+55),1))  /* CPC ID        */ 07760001
      Queue ' '                                                         07770001
      Queue 'Central Processing Complex (CPC) Node Descriptor:'         07780001
      Queue '  CPC ND =',                                               07790001
       CPCND_TYPE'.'CPCND_MODEL'.'CPCND_MAN'.'CPCND_PLANT'.'CPCND_SEQNO 07800001
      Queue '  CPC ID =' CPC_ID                                         07810001
      Queue '  Type('CPCND_TYPE') Model('CPCND_MODEL')',                07820001
            'Manufacturer('CPCND_MAN') Plant('CPCND_PLANT')',           07830001
            'Seq Num('CPCND_SEQNO')'                                    07840001
    End /* if CPCND_VALID <> CPCND_INVALID */                           07850001
  End  /* if CPCND_FLAGS <>0  */                                        07860001
End                                                                     07870001
Return                                                                  07880001
                                                                        07890001
IPA:                 /* IPA information sub-routine                  */ 07900001
Queue ' '                                                               07910001
/*********************************************************************/ 07920001
/* IPL parms from the IPA                                            */ 07930001
/*********************************************************************/ 07940001
If Substr(FMIDNUM,4,4) >= 6602 then do                                  07950001
  IPALPARM = Storage(D2x(ECVTIPA + 16),8)    /* point to LOAD PARM   */ 07960001
  IPALPDSN = Storage(D2x(ECVTIPA + 48),44)   /* load parm dsn name   */ 07970001
  IPAHWNAM = Storage(D2x(ECVTIPA + 24),8)    /* point to HWNAME      */ 07980001
  IPAHWNAM = Strip(IPAHWNAM,T)               /* del trailing blanks  */ 07990001
  IPALPNAM = Storage(D2x(ECVTIPA + 32),8)    /* point to LPARNAME    */ 08000001
  IPALPNAM = Strip(IPALPNAM,T)               /* del trailing blanks  */ 08010001
  IPAVMNAM = Storage(D2x(ECVTIPA + 40),8)    /* point to VMUSERID    */ 08020001
  /**************************/                                          08030001
  /* PARMS in LOADxx        */                                          08040001
  /**************************/                                          08050001
  IPANUCID = Storage(D2x(ECVTIPA + 23),1)    /* NUCLEUS ID           */ 08060001
  IPAIODF  = Storage(D2x(ECVTIPA + 96),63)   /* IODF    card image   */ 08070001
  IPASPARM = Storage(D2x(ECVTIPA + 160),63)  /* SYSPARM card image   */ 08080001
  /*IPASCAT= Storage(D2x(ECVTIPA + 224),63)*//* SYSCAT  card image   */ 08090001
  IPASYM   = Storage(D2x(ECVTIPA + 288),63)  /* IEASYM  card image   */ 08100001
  IPAPLEX  = Storage(D2x(ECVTIPA + 352),63)  /* SYSPLEX card image   */ 08110001
  IPAPLNUM = Storage(D2x(ECVTIPA + 2148),2)  /* number of parmlibs   */ 08120001
  IPAPLNUM = C2x(IPAPLNUM)                   /* convert to EBCDIC    */ 08130001
  POFF = 0                                                              08140001
  Do P = 1 to IPAPLNUM                                                  08150001
    IPAPLIB.P = Storage(D2x(ECVTIPA+416+POFF),63) /* PARMLIB cards   */ 08160001
    IPAPLFLG.P = Storage(D2x(ECVTIPA+479+POFF),1)  /* flag bits      */ 08170001
    If bitand(IPAPLFLG.P,'20'x) = '20'x then ,   /* volser from cat? */ 08180001
      IPAPLIB.P = Overlay('      ',IPAPLIB.P,46) /* no, clear it     */ 08190001
    POFF = POFF + 64                                                    08200001
  End                                                                   08210001
  IPANLID  = Storage(D2x(ECVTIPA + 2144),2)  /* NUCLSTxx member used */ 08220001
  IPANUCW  = Storage(D2x(ECVTIPA + 2146),1)  /* load wait state char */ 08230001
  Queue 'Initialization information from the IPA:'                      08240001
  Queue '  IPLPARM =' IPALPARM   '(merged)'                             08250001
  Queue '  IPL load parameter data set name: 'IPALPDSN                  08260001
  Queue '  HWNAME='IPAHWNAM '  LPARNAME='IPALPNAM ,                     08270001
        '  VMUSERID='IPAVMNAM                                           08280001
  Queue '  LOADxx parameters (LOAD' !! Substr(IPALPARM,5,2) !! '):'     08290001
  Queue '    *---+----1----+----2----+----3----+----4' !! ,             08300001
            '----+----5----+----6----+----7'                            08310001
  If Substr(FMIDNUM,4,4) >  6609 then ,                                 08320001
    Queue '    ARCHLVL  'IPAARCHL                                       08330001
  If IPASYM   <> '' then queue '    IEASYM   'IPASYM                    08340001
  If IPAIODF  <> '' then queue '    IODF     'IPAIODF                   08350001
  If IPANUCID <> '' then queue '    NUCLEUS  'IPANUCID                  08360001
  If IPANLID  <> '' then queue '    NUCLST   'IPANLID' 'IPANUCW         08370001
  Do P = 1 to IPAPLNUM                                                  08380001
    Queue '    PARMLIB  'IPAPLIB.P                                      08390001
  End                                                                   08400001
  If IPASCAT  <> '' then queue '    SYSCAT   'IPASCAT                   08410001
  If IPASPARM <> '' then queue '    SYSPARM  'IPASPARM                  08420001
  If IPAPLEX  <> '' then queue '    SYSPLEX  'IPAPLEX                   08430001
  /**************************/                                          08440001
  /* PARMS in IEASYSxx      */                                          08450001
  /**************************/                                          08460001
  Queue '  IEASYSxx parameters:                       ',                08470001
        '                     (Source)'                                 08480001
  Call BUILD_IPAPDETB           /* Build table for init parms       */  08490001
  TOTPRMS = 0           /* tot num of specified or defaulted parms  */  08500001
  Do I = 1 to IPAPDETB.0                                                08510001
    Call EXTRACT_SYSPARMS IPAPDETB.I  /* extract parms from the IPA */  08520001
  End                                                                   08530001
  Do I = 1 to TOTPRMS                 /* add parms                  */  08540001
    If I = TOTPRMS then ,             /*   to stack and             */  08550001
      PRMLINE.I = Translate(PRMLINE.I,' ',',') /* remove comma      */  08560001
    Queue PRMLINE.I                   /*           from last parm   */  08570001
  End                                                                   08580001
End                                                                     08590001
Return                                                                  08600001
                                                                        08610001
SYMBOLS:             /* System Symbols information sub-routine       */ 08620001
Queue ' '                                                               08630001
/*********************************************************************/ 08640001
/* Find System Symbols  - ASASYMBP MACRO                             */ 08650001
/*  ECVT+X'128' = ECVTSYMT                                           */ 08660001
/*  2nd half word = # of symbols , after that each entry is 4 words  */ 08670001
/*  1st word = offset to symbol name                                 */ 08680001
/*  2nd word = length of symbol name                                 */ 08690001
/*  3rd word = offset to symbol value                                */ 08700001
/*  4th word = length of symbol value                                */ 08710001
/*********************************************************************/ 08720001
If Substr(FMIDNUM,4,4) >= 5520 then do                                  08730001
  ECVTSYMT = C2d(Storage(D2x(ECVT + 296),4)) /* point to ECVTSYMT    */ 08740001
  NUMSYMBS = C2d(Storage(D2x(ECVTSYMT + 2),2))  /* number of symbols */ 08750001
  Queue 'Static System Symbol Values:'                                  08760001
  Do I = 1 to NUMSYMBS                                                  08770001
    SOFF = I*16-16                                                      08780001
    NAMOFF  = C2d(Storage(D2x(ECVTSYMT+4+SOFF),4))  /*offset to name */ 08790001
    NAMLEN  = C2d(Storage(D2x(ECVTSYMT+8+SOFF),4))  /*length of name */ 08800001
    VALOFF  = C2d(Storage(D2x(ECVTSYMT+12+SOFF),4)) /*offset to value*/ 08810001
    VALLEN  = C2d(Storage(D2x(ECVTSYMT+16+SOFF),4)) /*length of value*/ 08820001
    SYMNAME = Storage(D2x(ECVTSYMT+4+NAMOFF),NAMLEN) /*symbol name   */ 08830001
    If VALLEN = 0 then VALNAME = ''                 /* null value    */ 08840001
    Else ,                                                              08850001
    VALNAME = Storage(D2x(ECVTSYMT+4+VALOFF),VALLEN) /* symbol value */ 08860001
    Queue ' ' Left(SYMNAME,10,' ') '=' VALNAME                          08870001
  End  /* do NUMSYMBS */                                                08880001
End                                                                     08890001
Return                                                                  08900001
                                                                        08910001
VMAP:                /* Virtual Storage Map sub-routine              */ 08920001
Queue ' '                                                               08930001
If option <> 'ALL' then,                                                08940001
  Call STORAGE_GDA_LDA                       /* GDA/LDA stor routine */ 08950001
SYSEND  = X2d(LDASTRTS) + (LDASIZS*1024) - 1 /* end of system area   */ 08960001
SYSEND  = D2x(SYSEND)                        /* display in hex       */ 08970001
If GDAVRSZ = 0 then do                       /* no v=r               */ 08980001
  VRSTRT = 'N/A     '                                                   08990001
  VREND  = 'N/A     '                                                   09000001
  VVSTRT = LDASTRTA                          /* start of v=v         */ 09010001
  VVEND  =  X2d(LDASTRTA) + (LDASIZEA*1024) - 1 /* end of v=v        */ 09020001
  VVEND  =  D2x(VVEND)                       /* display in hex       */ 09030001
End                                                                     09040001
Else do                                                                 09050001
  VRSTRT =  LDASTRTA                         /* start of v=r         */ 09060001
  VREND  =  X2d(LDASTRTA) + (GDAVRSZ*1024) - 1 /* end of v=r         */ 09070001
  VREND  =  D2X(VREND)                       /* display in hex       */ 09080001
  VVSTRT =  LDASTRTA                         /* start of v=v         */ 09090001
  VVEND  =  X2d(LDASTRTA) + (LDASIZEA*1024) - 1 /* end of v=v        */ 09100001
  VVEND  =  D2x(VVEND)                       /* display in hex       */ 09110001
End                                                                     09120001
GDACSA   = C2d(Storage(D2x(CVTGDA + 108),4)) /* start of CSA addr    */ 09130001
GDACSAH  = D2x(GDACSA)                       /* display in hex       */ 09140001
CSAEND   = (GDACSASZ*1024) + GDACSA - 1      /* end of CSA           */ 09150001
CSAEND   = D2x(CSAEND)                       /* display in hex       */ 09160001
CVTSMEXT = C2d(Storage(D2x(CVT +1196),4))    /* point to stg map ext.*/ 09170001
CVTMLPAS = C2d(Storage(D2x(CVTSMEXT+ 8),4))  /* start of MLPA addr   */ 09180001
CVTMLPAS = D2x(CVTMLPAS)                     /* display in hex       */ 09190001
If CVTMLPAS <> 0 then do                                                09200001
  CVTMLPAE = C2d(Storage(D2x(CVTSMEXT+12),4))  /* end of MLPA addr   */ 09210001
  CVTMLPAE = D2x(CVTMLPAE)                     /* display in hex     */ 09220001
  MLPASZ   = X2d(CVTMLPAE) - X2d(CVTMLPAS) + 1 /* size of MLPA       */ 09230001
  MLPASZ   = MLPASZ/1024                       /* convert to Kbytes  */ 09240001
End                                                                     09250001
Else do /* no MLPA */                                                   09260001
  CVTMLPAS = 'N/A     '                                                 09270001
  CVTMLPAE = 'N/A     '                                                 09280001
  MLPASZ   = 0                                                          09290001
End                                                                     09300001
CVTFLPAS = C2d(Storage(D2x(CVTSMEXT+16),4))  /* start of FLPA addr   */ 09310001
CVTFLPAS = D2x(CVTFLPAS)                     /* display in hex       */ 09320001
If CVTFLPAS <> 0 then do                                                09330001
  CVTFLPAE = C2d(Storage(D2x(CVTSMEXT+20),4))  /* end of FLPA addr   */ 09340001
  CVTFLPAE = D2x(CVTFLPAE)                     /* display in hex     */ 09350001
  FLPASZ   = X2d(CVTFLPAE) - X2d(CVTFLPAS) + 1 /* size of FLPA       */ 09360001
  FLPASZ   = FLPASZ/1024                       /* convert to Kbytes  */ 09370001
End                                                                     09380001
Else do /* no FLPA */                                                   09390001
  CVTFLPAS = 'N/A     '                                                 09400001
  CVTFLPAE = 'N/A     '                                                 09410001
  FLPASZ   = 0                                                          09420001
End                                                                     09430001
CVTPLPAS = C2d(Storage(D2x(CVTSMEXT+24),4))  /* start of PLPA addr   */ 09440001
CVTPLPAS = D2x(CVTPLPAS)                     /* display in hex       */ 09450001
CVTPLPAE = C2d(Storage(D2x(CVTSMEXT+28),4))  /* end of PLPA addr     */ 09460001
CVTPLPAE = D2x(CVTPLPAE)                     /* display in hex       */ 09470001
PLPASZ   = X2d(CVTPLPAE) - X2d(CVTPLPAS) + 1 /* size of PLPA         */ 09480001
PLPASZ   = PLPASZ/1024                       /* convert to Kbytes    */ 09490001
GDASQA   = C2d(Storage(D2x(CVTGDA + 144),4)) /* start of SQA addr    */ 09500001
GDASQAH  = D2x(GDASQA)                       /* display in hex       */ 09510001
SQAEND   = (GDASQASZ*1024) + GDASQA - 1      /* end of SQA           */ 09520001
SQAEND   = D2x(SQAEND)                       /* display in hex       */ 09530001
CVTRWNS  = C2d(Storage(D2x(CVTSMEXT+32),4))  /* start of R/W nucleus */ 09540001
CVTRWNS  = D2x(CVTRWNS)                      /* display in hex       */ 09550001
CVTRWNE  = C2d(Storage(D2x(CVTSMEXT+36),4))  /* end of R/W nucleus   */ 09560001
CVTRWNE  = D2x(CVTRWNE)                      /* display in hex       */ 09570001
RWNUCSZ  = X2d(CVTRWNE)  - X2d(CVTRWNS)  + 1 /* size of R/W nucleus  */ 09580001
RWNUCSZ  = Format(RWNUCSZ/1024,,0)           /* convert to Kbytes    */ 09590001
CVTRONS  = C2d(Storage(D2x(CVTSMEXT+40),4))  /* start of R/O nucleus */ 09600001
CVTRONS  = D2x(CVTRONS)                      /* display in hex       */ 09610001
CVTRONE  = C2d(Storage(D2x(CVTSMEXT+44),4))  /* end of R/O nucleus   */ 09620001
CVTRONE  = D2x(CVTRONE)                      /* display in hex       */ 09630001
RONUCSZ  = X2d(CVTRONE)  - X2d(CVTRONS)  + 1 /* size of R/O nucleus  */ 09640001
RONUCSZ  = Format(RONUCSZ/1024,,0)           /* convert to Kbytes    */ 09650001
RONUCSZB = X2d('FFFFFF') - X2d(CVTRONS) + 1  /* size of R/O nuc <16M */ 09660001
RONUCSZB = Format(RONUCSZB/1024,,0)          /* convert to Kbytes    */ 09670001
RONUCSZA = X2d(CVTRONE) - X2d('1000000') + 1 /* size of R/O nuc >16M */ 09680001
RONUCSZA = Format(RONUCSZA/1024,,0)          /* convert to Kbytes    */ 09690001
CVTERWNS = C2d(Storage(D2x(CVTSMEXT+48),4))  /* start of E-R/W nuc   */ 09700001
CVTERWNS = D2x(CVTERWNS)                     /* display in hex       */ 09710001
CVTERWNE = C2d(Storage(D2x(CVTSMEXT+52),4))  /* end of E-R/W nuc     */ 09720001
CVTERWNE = D2x(CVTERWNE)                     /* display in hex       */ 09730001
ERWNUCSZ = X2d(CVTERWNE) - X2d(CVTERWNS) + 1 /* size of E-R/W nuc    */ 09740001
ERWNUCSZ = ERWNUCSZ/1024                     /* convert to Kbytes    */ 09750001
GDAESQA  = C2d(Storage(D2x(CVTGDA + 152),4)) /* start of ESQA addr   */ 09760001
GDAESQAH = D2x(GDAESQA)                      /* display in hex       */ 09770001
ESQAEND  = (GDAESQAS*1024) + GDAESQA - 1     /* end of ESQA          */ 09780001
ESQAEND  = D2x(ESQAEND)                      /* display in hex       */ 09790001
CVTEPLPS = C2d(Storage(D2x(CVTSMEXT+56),4))  /* start of EPLPA addr  */ 09800001
CVTEPLPS = D2x(CVTEPLPS)                     /* display in hex       */ 09810001
CVTEPLPE = C2d(Storage(D2x(CVTSMEXT+60),4))  /* end of EPLPA addr    */ 09820001
CVTEPLPE = D2x(CVTEPLPE)                     /* display in hex       */ 09830001
EPLPASZ  = X2d(CVTEPLPE) - X2d(CVTEPLPS) + 1 /* size of EPLPA        */ 09840001
EPLPASZ  = EPLPASZ/1024                      /* convert to Kbytes    */ 09850001
CVTEFLPS = C2d(Storage(D2x(CVTSMEXT+64),4))  /* start of EFLPA addr  */ 09860001
CVTEFLPS = D2x(CVTEFLPS)                     /* display in hex       */ 09870001
If CVTEFLPS <> 0 then do                                                09880001
  CVTEFLPE = C2d(Storage(D2x(CVTSMEXT+68),4))  /* end of EFLPA addr  */ 09890001
  CVTEFLPE = D2x(CVTEFLPE)                     /* display in hex     */ 09900001
  EFLPASZ  = X2d(CVTEFLPE) - X2d(CVTEFLPS) + 1 /* size of EFLPA      */ 09910001
  EFLPASZ  = EFLPASZ/1024                      /* convert to Kbytes  */ 09920001
End                                                                     09930001
Else do /* no EFLPA */                                                  09940001
  CVTEFLPS = 'N/A     '                                                 09950001
  CVTEFLPE = 'N/A     '                                                 09960001
  EFLPASZ  = 0                                                          09970001
End                                                                     09980001
CVTEMLPS = C2d(Storage(D2x(CVTSMEXT+72),4))  /* start of EMLPA addr  */ 09990001
CVTEMLPS = D2x(CVTEMLPS)                     /* display in hex       */ 10000001
If CVTEMLPS <> 0 then do                                                10010001
  CVTEMLPE = C2d(Storage(D2x(CVTSMEXT+76),4))  /* end of EMLPA addr  */ 10020001
  CVTEMLPE = D2x(CVTEMLPE)                     /* display in hex     */ 10030001
  EMLPASZ  = X2d(CVTEMLPE) - X2d(CVTEMLPS) + 1 /* size of EMLPA      */ 10040001
  EMLPASZ  = EMLPASZ/1024                      /* convert to Kbytes  */ 10050001
End                                                                     10060001
Else do /* no EMLPA */                                                  10070001
  CVTEMLPS = 'N/A     '                                                 10080001
  CVTEMLPE = 'N/A     '                                                 10090001
  EMLPASZ  = 0                                                          10100001
End                                                                     10110001
GDAECSA  = C2d(Storage(D2x(CVTGDA + 124),4)) /* start of ECSA addr   */ 10120001
GDAECSAH = D2x(GDAECSA)                      /* display in hex       */ 10130001
ECSAEND  = (GDAECSAS*1024) + GDAECSA - 1     /* end of ECSA          */ 10140001
ECSAEND  = D2x(ECSAEND)                      /* display in hex       */ 10150001
GDAEPVT  = C2d(Storage(D2x(CVTGDA + 168),4)) /* start of EPVT addr   */ 10160001
GDAEPVTH = D2x(GDAEPVT)                      /* display in hex       */ 10170001
EPVTEND  = (GDAEPVTS*1024*1024) + GDAEPVT - 1 /* end of EPVT         */ 10180001
EPVTEND  = D2x(EPVTEND)                      /* display in hex       */ 10190001
Queue 'Virtual Storage Map:'                                            10200001
Queue '          '                                                      10210001
Queue '     Storage Area     Start      End           Size' ,           10220001
      '     Used     Conv'                                              10230001
Queue '          '                                                      10240001
If IPAARCHL = 2 then ,                                                  10250001
  Queue '              PSA     00000000   00001FFF        8K'           10260001
Else ,                                                                  10270001
  Queue '              PSA     00000000   00000FFF        4K'           10280001
Queue '           System    '     Right(LDASTRTS,8,'0') ' ' ,           10290001
   Right(SYSEND,8,'0')            Right(LDASIZS,8,' ')'K'               10300001
Queue '      Private V=R    '     Right(VRSTRT,8,'0') ' ' ,             10310001
   Right(VREND,8,'0')             Right(GDAVRSZ,8,' ')'K'               10320001
Queue '      Private V=V    '     Right(VVSTRT,8,'0') ' ' ,             10330001
   Right(VVEND,8,'0')             Right(LDASIZEA,8,' ')'K'              10340001
Queue '              CSA    '     Right(GDACSAH,8,'0') ' ' ,            10350001
   Right(CSAEND,8,'0')            Right(GDACSASZ,8,' ')'K' ,            10360001
   Right(GDA_CSA_ALLOC,8,' ')'K'                                        10370001
Queue '             MLPA    '     Right(CVTMLPAS,8,'0') ' ' ,           10380001
   Right(CVTMLPAE,8,'0')          Right(MLPASZ,8,' ')'K'                10390001
Queue '             FLPA    '     Right(CVTFLPAS,8,'0') ' ' ,           10400001
   Right(CVTFLPAE,8,'0')          Right(FLPASZ,8,' ')'K'                10410001
Queue '             PLPA    '     Right(CVTPLPAS,8,'0') ' ' ,           10420001
   Right(CVTPLPAE,8,'0')          Right(PLPASZ,8,' ')'K'                10430001
Queue '              SQA    '     Right(GDASQAH,8,'0') ' ' ,            10440001
   Right(SQAEND,8,'0')            Right(GDASQASZ,8,' ')'K' ,            10450001
   Right(GDA_SQA_ALLOC,8,' ')'K'  Right(GDA_CSA_CONV,7,' ')'K'          10460001
Queue '      R/W Nucleus    '     Right(CVTRWNS,8,'0') ' ' ,            10470001
   Right(CVTRWNE,8,'0')           Right(RWNUCSZ,8,' ')'K'               10480001
Queue '      R/O Nucleus    '     Right(CVTRONS,8,'0') ' ' ,            10490001
   Right('FFFFFF',8,'0')          Right(RONUCSZB,8,' ')'K',             10500001
   '(Spans 16M line)'                                                   10510001
Queue '             16M line -----------------------------'             10520001
Queue ' Ext. R/O Nucleus    '     Right('1000000',8,'0') ' ' ,          10530001
   Right(CVTRONE,8,'0')           Right(RONUCSZA,8,' ')'K' ,            10540001
   '(Total' RONUCSZ'K)'                                                 10550001
Queue ' Ext. R/W Nucleus    '     Right(CVTERWNS,8,'0') ' ' ,           10560001
   Right(CVTERWNE,8,'0')          Right(ERWNUCSZ,8,' ')'K'              10570001
Queue '         Ext. SQA    '     Right(GDAESQAH,8,'0') ' ' ,           10580001
   Right(ESQAEND,8,'0')           Right(GDAESQAS,8,' ')'K' ,            10590001
   Right(GDA_ESQA_ALLOC,8,' ')'K' Right(GDA_ECSA_CONV,7,' ')'K'         10600001
Queue '        Ext. PLPA    '     Right(CVTEPLPS,8,'0') ' ' ,           10610001
   Right(CVTEPLPE,8,'0')          Right(EPLPASZ,8,' ')'K'               10620001
Queue '        Ext. FLPA    '     Right(CVTEFLPS,8,'0') ' ' ,           10630001
   Right(CVTEFLPE,8,'0')          Right(EFLPASZ,8,' ')'K'               10640001
Queue '        Ext. MLPA    '     Right(CVTEMLPS,8,'0') ' ' ,           10650001
   Right(CVTEMLPE,8,'0')          Right(EMLPASZ,8,' ')'K'               10660001
Queue '         Ext. CSA    '     Right(GDAECSAH,8,'0') ' ' ,           10670001
   Right(ECSAEND,8,'0')           Right(GDAECSAS,8,' ')'K' ,            10680001
   Right(GDA_ECSA_ALLOC,8,' ')'K'                                       10690001
Queue '     Ext. Private    '     Right(GDAEPVTH,8,'0') ' ' ,           10700001
   Right(EPVTEND,8,'0')           Right(GDAEPVTS,8,' ')'M'              10710001
Return                                                                  10720001
                                                                        10730001
PAGE:                /* Page Data Sets information sub-routine       */ 10740001
Queue ' '                                                               10750001
Queue 'Page Data Set Usage:'                                            10760001
Queue '  Type     Full   Slots  Dev   Volser  Data Set Name'            10770001
CVT      = C2d(Storage(10,4))              /* point to CVT           */ 10780001
ASMVT    = C2d(Storage(D2x(CVT + 704),4))  /* point to ASMVT         */ 10790001
ASMPART  = C2d(Storage(D2x(ASMVT + 8),4))  /* Pnt to Pag Act Ref Tbl */ 10800001
PARTSIZE = C2d(Storage(D2x(ASMPART+4),4))  /* Tot number of entries  */ 10810001
PARTDSNL = C2d(Storage(D2x(ASMPART+24),4)) /* Point to 1st pg dsn    */ 10820001
PARTENTS = ASMPART+80                      /* Point to 1st parte     */ 10830001
Do I = 1 to PARTSIZE                                                    10840001
  If I > 1 then do                                                      10850001
    PARTENTS = PARTENTS + 96                                            10860001
    PARTDSNL = PARTDSNL + 44                                            10870001
  End                                                                   10880001
  CHKINUSE = Storage(D2x(PARTENTS+9),1)    /* in use flag            */ 10890001
  If bitand(CHKINUSE,'80'x) = '80'x then iterate /* not in use       */ 10900001
  PGDSN    = Storage(D2x(PARTDSNL),44)     /* page data set name     */ 10910001
  PGDSN    = Strip(PGDSN,T)                /* remove trailing blanks */ 10920001
  PARETYPE = Storage(D2x(PARTENTS+8),1)    /* type flag              */ 10930001
  Select                                                                10940001
    When bitand(PARETYPE,'80'x) = '80'x then PGTYPE = ' PLPA    '       10950001
    When bitand(PARETYPE,'40'x) = '40'x then PGTYPE = ' COMMON  '       10960001
    When bitand(PARETYPE,'20'x) = '20'x then PGTYPE = ' DUPLEX  '       10970001
    When bitand(PARETYPE,'10'x) = '10'x then PGTYPE = ' LOCAL   '       10980001
    Otherwise PGTYPE = '??????'                                         10990001
  End  /* Select */                                                     11000001
  If PGTYPE = ' LOCAL   ' then do                                       11010001
    PAREFLG1  = Storage(D2x(PARTENTS+9),1)    /* PARTE flags         */ 11020001
    If bitand(PAREFLG1,'10'x) = '10'x then PGTYPE = ' LOCAL NV'         11030001
  End                                                                   11040001
  PAREUCBP = C2d(Storage(D2x(PARTENTS+44),4)) /* point to UCB        */ 11050001
  PGUCB    = C2x(Storage(D2x(PAREUCBP+4),2))  /* UCB address         */ 11060001
  PGVOL    = Storage(D2x(PAREUCBP+28),6)      /* UCB volser          */ 11070001
  PARESZSL = C2d(Storage(D2x(PARTENTS+16),4)) /* total slots         */ 11080001
  PARESZSL = Right(PARESZSL,7,' ')            /* ensure 7 digits     */ 11090001
  PARESLTA = C2d(Storage(D2x(PARTENTS+20),4)) /* avail. slots        */ 11100001
  PGFULL   = ((PARESZSL-PARESLTA) / PARESZSL) * 100 /* percent full  */ 11110001
  PGFULL   = Format(PGFULL,3,2)               /* force 2 decimals    */ 11120001
  PGFULL   = Left(PGFULL,3)                   /* keep intiger only   */ 11130001
  Queue  ' 'PGTYPE' 'PGFULL'% 'PARESZSL'  'PGUCB' ' ,                   11140001
         PGVOL'  'PGDSN                                                 11150001
End  /* do I=1 to partsize */                                           11160001
Return                                                                  11170001
                                                                        11180001
SUB:                 /* Subsystem information sub-routine            */ 11190001
Arg SUBOPT                                                              11200001
SSCVT    = C2d(Storage(D2x(JESCT+24),4))     /* point to SSCVT       */ 11210001
SSCVT2   = SSCVT           /* save address for second loop           */ 11220001
If SUBOPT <> 'FINDJES' then do                                          11230001
  Queue ' '                                                             11240001
  Queue 'Subsystem Communications Vector Table:'                        11250001
  Queue '  Name   Hex        SSCTADDR   SSCTSSVT' ,                     11260001
        '  SSCTSUSE   SSCTSUS2   Status'                                11270001
End /* if subopt */                                                     11280001
Do until SSCVT = 0                                                      11290001
  SSCTSNAM = Storage(D2x(SSCVT+8),4)         /* subsystem name       */ 11300001
  SSCTSSVT = C2d(Storage(D2x(SSCVT+16),4))   /* subsys vect tbl ptr  */ 11310001
  SSCTSUSE = C2d(Storage(D2x(SSCVT+20),4))   /* SSCTSUSE pointer     */ 11320001
  SSCTSUS2 = C2d(Storage(D2x(SSCVT+28),4))   /* SSCTSUS2 pointer     */ 11330001
  If SUBOPT = 'FINDJES' & SSCTSNAM = JESPJESN then do                   11340001
     JESSSVT  = SSCTSSVT   /* save SSVTSSVT for "version" section    */ 11350001
                           /* this points to JES3 Subsystem Vector   */ 11360001
                           /* Table, mapped by IATYSVT               */ 11370001
     JESSUSE  = SSCTSUSE   /* save SSCTSUSE for "version" section    */ 11380001
                           /* this points to version for JES2        */ 11390001
     JESSUS2  = SSCTSUS2   /* save SSCTSUS2 for "version" section    */ 11400001
                           /* this points to $HCCT for JES2          */ 11410001
     Leave  /* found JES info for version section, exit loop */         11420001
  End /* if subopt */                                                   11430001
  SSCTSNAX = C2x(SSCTSNAM)    /* chg to EBCDIC for non-display chars */ 11440001
  Call XLATE_NONDISP SSCTSNAM /* translate non display chars         */ 11450001
  SSCTSNAM = RESULT           /* result from XLATE_NONDISP           */ 11460001
  If SSCTSSVT = 0 then SSCT_STAT = 'Inactive'                           11470001
    Else SSCT_STAT = 'Active'                                           11480001
  If SUBOPT <> 'FINDJES' then do                                        11490001
    Queue ' ' SSCTSNAM ' ' SSCTSNAX  ,                                  11500001
          ' ' Right(D2x(SSCVT),8,0)    ' ' Right(D2x(SSCTSSVT),8,0) ,   11510001
          ' ' Right(D2x(SSCTSUSE),8,0) ' ' Right(D2x(SSCTSUS2),8,0) ,   11520001
          ' ' SSCT_STAT ' '                                             11530001
  End /* if SUBOPT */                                                   11540001
 /*SSCTSSID = C2d(Storage(D2x(SSCVT+13),1)) */ /* subsys identifier  */ 11550001
 /*If bitand(SSCTSSID,'02'x) = '02'x then JESPJESN = 'JES2' */          11560001
 /*If bitand(SSCTSSID,'03'x) = '03'x then JESPJESN = 'JES3'*/           11570001
  SSCVT    = C2d(Storage(D2x(SSCVT+4),4))    /* next sscvt or zero   */ 11580001
End /* do until sscvt = 0 */                                            11590001
If SUBOPT <> 'FINDJES' then do                                          11600001
  Queue ' '                                                             11610001
  Queue 'Supported Subsystem Function Codes:'                           11620001
  Do until SSCVT2 = 0 /* 2nd loop for function codes                 */ 11630001
    SSCTSNAM = Storage(D2x(SSCVT2+8),4)        /* subsystem name     */ 11640001
    SSCTSSVT = C2d(Storage(D2x(SSCVT2+16),4)) /* subsys vect tbl ptr */ 11650001
    SSCTSNAX = C2x(SSCTSNAM)  /* chg to EBCDIC for non-display chars */ 11660001
    Call XLATE_NONDISP SSCTSNAM /* translate non display chars       */ 11670001
    SSCTSNAM = RESULT           /* result from XLATE_NONDISP         */ 11680001
    Queue SSCTSNAM '(X''' !! SSCTSNAX !! ''')'                          11690001
    If SSCTSSVT <> 0 then do                                            11700001
      SSVTFCOD = SSCTSSVT + 4                  /* pt to funct. matrix*/ 11710001
      SSFUNCTB = Storage(D2X(SSVTFCOD),255)    /* function matrix    */ 11720001
      TOTFUNC = 0       /* counter for total functions per subsystem */ 11730001
      Do SUPFUNC = 1 TO 255                                             11740001
        If Substr(SSFUNCTB,SUPFUNC,1) <> '00'x then do /* supported? */ 11750001
          TOTFUNC = TOTFUNC + 1 /* tot functions for this subsystem  */ 11760001
          FUNC.TOTFUNC = SUPFUNC  /* save function in stem           */ 11770001
        End                                                             11780001
      End /* do supfunc */                                              11790001
      /***************************************************************/ 11800001
      /* The following code is used to list the supported functions  */ 11810001
      /* on a single line by ranges. For example: 1-10,13,18-30,35   */ 11820001
      /***************************************************************/ 11830001
      If TOTFUNC >= 1 then do   /* begin loop to list function codes */ 11840001
        ALLCODES = ''                   /* init var to nulls         */ 11850001
        NEWRANGE = 'YES'                /* init newrange flag to YES */ 11860001
        FIRSTRNG = 'YES'                /* init firstrng flag to YES */ 11870001
        Do FCODES = 1 to TOTFUNC        /* loop though codes         */ 11880001
          CHKNEXT = FCODES + 1          /* stem var to chk next code */ 11890001
          If FUNC.FCODES + 1 = FUNC.CHKNEXT then do  /* next matches */ 11900001
            If NEWRANGE = 'YES' & FIRSTRNG = 'YES' then do /* first  */ 11910001
              ALLCODES =  ALLCODES !! FUNC.FCODES !! '-'   /* in new */ 11920001
              NEWRANGE = 'NO'                    /* range - seperate */ 11930001
              FIRSTRNG = 'NO'                    /* with a dash      */ 11940001
              Iterate                            /* get next code    */ 11950001
            End /* if newrange = 'yes' & firstrng = 'yes'            */ 11960001
            If NEWRANGE = 'YES' & FIRSTRNG = 'NO' then do /* next    */ 11970001
              ALLCODES =  ALLCODES !! FUNC.FCODES  /* matches, but   */ 11980001
              NEWRANGE = 'NO'   /* is not the first, don't add dash  */ 11990001
              Iterate                            /* get next code    */ 12000001
            End /* if newrange = 'yes' & firstrng = 'no'             */ 12010001
            Else iterate  /* same range + not first - get next code  */ 12020001
          End /* func.fcodes + 1 */                                     12030001
          If FCODES = TOTFUNC then , /* next doesn't match and this  */ 12040001
            ALLCODES =  ALLCODES !! FUNC.FCODES  /* is the last code */ 12050001
          Else do /* next code doesn't match - seperate with comma   */ 12060001
            ALLCODES =  ALLCODES !! FUNC.FCODES !! ','                  12070001
            NEWRANGE = 'YES'         /* re-init newrange flag to YES */ 12080001
            FIRSTRNG = 'YES'         /* re-init firstrng flag to YES */ 12090001
          End                                                           12100001
        End /* do fcodes = 1 to totfunc */                              12110001
        Queue '  Codes:' ALLCODES                                       12120001
      End /* if totfunc >= 1 */                                         12130001
    End                                                                 12140001
    Else Queue '  *Inactive*'                                           12150001
    SSCVT2   = C2d(Storage(D2x(SSCVT2+4),4))   /* next sscvt or zero */ 12160001
  End /* do until sscvt2 = 0 */                                         12170001
End /* if subopt <> 'findjes' */                                        12180001
Return                                                                  12190001
                                                                        12200001
XLATE_NONDISP:       /* translate non-display characters to a "."    */ 12210001
Arg XLATEPRM                                                            12220001
XLATELEN = Length(XLATEPRM) /* length of parm passed to routine      */ 12230001
Do I = 1 to XLATELEN        /* check each byte for non-display chars */ 12240001
  If Substr(XLATEPRM,I,1) < '40'x then , /* and replace each char    */ 12250001
    XLATEPRM = OVERLAY('.',XLATEPRM,I)   /* that is non-displayable  */ 12260001
End                                      /* with a period (.)        */ 12270001
Return XLATEPRM                                                         12280001
                                                                        12290001
STORAGE_GDA_LDA:     /* GDA/LDA Storage values sub-routine           */ 12300001
ASCB     = C2d(Storage(224,4))               /* point to cur ASCB    */ 12310001
ASCBLDA  = C2d(Storage(D2x(ASCB + 48),4))    /* point to LDA         */ 12320001
CVTGDA   = C2d(Storage(D2x(CVT + 560),4))    /* point to GDA         */ 12330001
LDASTRTA = Storage(D2x(ASCBLDA + 60),4)      /* point to V=V start   */ 12340001
LDASTRTA = C2x(LDASTRTA)                     /* display in hex       */ 12350001
LDASIZEA = C2d(Storage(D2x(ASCBLDA + 64),4)) /* point to V=V size    */ 12360001
LDASIZEA = LDASIZEA/1024                     /* convert to Kbytes    */ 12370001
LDASTRTS = Storage(D2x(ASCBLDA + 92),4)      /* pt. to sysarea start */ 12380001
LDASTRTS = C2x(LDASTRTS)                     /* display in hex       */ 12390001
LDASIZS  = C2d(Storage(D2x(ASCBLDA + 96),4)) /* pt. to sysarea size  */ 12400001
LDASIZS  = LDASIZS/1024                      /* convert to Kbytes    */ 12410001
GDAPVTSZ = C2d(Storage(D2x(CVTGDA + 164),4)) /* point to MAX PVT<16M */ 12420001
GDAPVTSZ = GDAPVTSZ/1024                     /* convert to Kbytes    */ 12430001
GDAEPVTS = C2d(Storage(D2x(CVTGDA + 172),4)) /* point to MAX PVT>16M */ 12440001
GDAEPVTS = GDAEPVTS/1024/1024                /* convert to Mbytes    */ 12450001
GDACSASZ = C2d(Storage(D2x(CVTGDA + 112),4)) /* point to CSA<16M     */ 12460001
GDACSASZ = GDACSASZ/1024                     /* convert to Kbytes    */ 12470001
GDAECSAS = C2d(Storage(D2x(CVTGDA + 128),4)) /* point to CSA>16M     */ 12480001
GDAECSAS = GDAECSAS/1024                     /* convert to Kbytes    */ 12490001
GDASQASZ = C2d(Storage(D2x(CVTGDA + 148),4)) /* point to SQA<16M     */ 12500001
GDASQASZ = GDASQASZ/1024                     /* convert to Kbytes    */ 12510001
GDAESQAS = C2d(Storage(D2x(CVTGDA + 156),4)) /* point to SQA>16M     */ 12520001
GDAESQAS = GDAESQAS/1024                     /* convert to Kbytes    */ 12530001
GDAVRSZ  = C2d(Storage(D2x(CVTGDA + 196),4)) /* point to V=R global  */ 12540001
GDAVRSZ  = GDAVRSZ/1024                      /* convert to Kbytes    */ 12550001
GDAVREGS = C2d(Storage(D2x(CVTGDA + 200),4)) /* point to V=R default */ 12560001
GDAVREGS = GDAVREGS/1024                     /* convert to Kbytes    */ 12570001
GDA_CSA_ALLOC  = C2d(Storage(D2x(CVTGDA + 432),4)) /* CSA amt alloc  */ 12580001
GDA_CSA_ALLOC  = Format(GDA_CSA_ALLOC/1024,,0)     /* conv to Kbytes */ 12590001
GDA_ECSA_ALLOC = C2d(Storage(D2x(CVTGDA + 436),4)) /* ECSA amt alloc */ 12600001
GDA_ECSA_ALLOC = Format(GDA_ECSA_ALLOC/1024,,0)    /* conv to Kbytes */ 12610001
GDA_SQA_ALLOC  = C2d(Storage(D2x(CVTGDA + 440),4)) /* SQA amt alloc  */ 12620001
GDA_SQA_ALLOC  = Format(GDA_SQA_ALLOC/1024,,0)     /* conv to Kbytes */ 12630001
GDA_ESQA_ALLOC = C2d(Storage(D2x(CVTGDA + 444),4)) /* ESQA amt alloc */ 12640001
GDA_ESQA_ALLOC = Format(GDA_ESQA_ALLOC/1024,,0)    /* conv to Kbytes */ 12650001
GDA_CSA_CONV   = C2d(Storage(D2x(CVTGDA + 448),4)) /* CSA => SQA amt */ 12660001
GDA_CSA_CONV   = Format(GDA_CSA_CONV/1024,,0)      /* conv to Kbytes */ 12670001
GDA_ECSA_CONV  = C2d(Storage(D2x(CVTGDA + 452),4)) /* ECSA=>ESQA amt */ 12680001
GDA_ECSA_CONV  = Format(GDA_ECSA_CONV/1024,,0)     /* conv to Kbytes */ 12690001
Return                                                                  12700001
                                                                        12710001
EXTRACT_SYSPARMS:    /* Extract IEASYSxx values from the IPA         */ 12720001
Arg IEASPARM                                                            12730001
IEASPARM = Strip(IEASPARM,T)                 /* remove trailing blnks*/ 12740001
IPAOFF = ((I-1) * 8)                         /* offset to next entry */ 12750001
IPASTOR = D2x(ECVTIPA + 2152 + IPAOFF)       /* point to PDE addr    */ 12760001
IPAPDE  = C2x(Storage((IPASTOR),8))          /* point to PDE         */ 12770001
If IPAPDE = 0 then return   /* parm not specified and has no default */ 12780001
TOTPRMS = TOTPRMS + 1    /* tot num of specified or defaulted parms  */ 12790001
IPAADDR = Substr(IPAPDE,1,8)                 /* PARM address         */ 12800001
IPALEN  = X2d(Substr(IPAPDE,9,4))            /* PARM length          */ 12810001
IPAPRM  = Storage((IPAADDR),IPALEN)          /* PARM                 */ 12820001
IPASRC  = Substr(IPAPDE,13,4)                /* PARM source          */ 12830001
If X2d(IPASRC) = 65535 then PRMSRC = 'Operator'   /* operator parm   */ 12840001
Else                                                                    12850001
  If X2d(IPASRC) = 0     then PRMSRC = 'Default'  /* default  parm   */ 12860001
Else                                                                    12870001
  PRMSRC = 'IEASYS' !! X2c(IPASRC)           /* IEASYSxx parm        */ 12880001
/*********************************************************************/ 12890001
/* CODE to split up page data set parms  to multiple lines           */ 12900001
/*********************************************************************/ 12910001
If IEASPARM = 'NONVIO'   ! IEASPARM = 'PAGE' ! ,                        12920001
   IEASPARM = 'PAGE-OPR' ! IEASPARM = 'SWAP' then do                    12930001
  MORE  = 'YES'                                                         12940001
  FIRST = 'YES'                                                         12950001
  SPLITPOS = 1                                                          12960001
  Do until MORE = 'NO'                                                  12970001
    SPLITPOS = Pos(',',IPAPRM)                                          12980001
    If SPLITPOS = 0 then do                                             12990001
      If FIRST = 'YES' then PRMLINE = '    'IEASPARM'='IPAPRM !! ','    13000001
        Else PRMLINE = '          'IPAPRM !! ','                        13010001
      MORE = 'NO'                                                       13020001
    End                                                                 13030001
    Else do                                                             13040001
      IPAPRM_SPLIT = Substr(IPAPRM,1,SPLITPOS)                          13050001
      If FIRST = 'YES' then PRMLINE = '    'IEASPARM'='IPAPRM_SPLIT     13060001
        Else PRMLINE = '          'IPAPRM_SPLIT                         13070001
      PRMLINE.TOTPRMS = PRMLINE                                         13080001
      TOTPRMS = TOTPRMS + 1     /* add one to num specified parms */    13090001
      IPAPRM  = Substr(IPAPRM,SPLITPOS+1,IPALEN-SPLITPOS)               13100001
      IPAPRM  = Strip(IPAPRM,T) /* remove trailing blanks */            13110001
      FIRST = 'NO'                                                      13120001
    End                                                                 13130001
  End  /* do until */                                                   13140001
End                                                                     13150001
Else PRMLINE = '    'IEASPARM'='IPAPRM !! ','      /* not a page dsn */ 13160001
PRMLINE = Overlay(PRMSRC,PRMLINE,68)                                    13170001
PRMLINE.TOTPRMS = PRMLINE                                               13180001
Return                                                                  13190001
                                                                        13200001
BUILD_IPAPDETB:      /* Build table for lookup for IPA values        */ 13210001
NUM=1                                                                   13220001
IPAPDETB.NUM = 'ALLOC   ' ; NUM = NUM + 1                               13230001
IPAPDETB.NUM = 'APF     ' ; NUM = NUM + 1                               13240001
IPAPDETB.NUM = 'APG     ' ; NUM = NUM + 1                               13250001
IPAPDETB.NUM = 'BLDL    ' ; NUM = NUM + 1                               13260001
IPAPDETB.NUM = 'BLDLF   ' ; NUM = NUM + 1                               13270001
IPAPDETB.NUM = 'CLOCK   ' ; NUM = NUM + 1                               13280001
IPAPDETB.NUM = 'CLPA    ' ; NUM = NUM + 1                               13290001
IPAPDETB.NUM = 'CMB     ' ; NUM = NUM + 1                               13300001
IPAPDETB.NUM = 'CMD     ' ; NUM = NUM + 1                               13310001
IPAPDETB.NUM = 'CON     ' ; NUM = NUM + 1                               13320001
IPAPDETB.NUM = 'CONT    ' ; NUM = NUM + 1                               13330001
IPAPDETB.NUM = 'COUPLE  ' ; NUM = NUM + 1                               13340001
IPAPDETB.NUM = 'CPQE    ' ; NUM = NUM + 1                               13350001
IPAPDETB.NUM = 'CSA     ' ; NUM = NUM + 1                               13360001
IPAPDETB.NUM = 'CSCBLOC ' ; NUM = NUM + 1                               13370001
IPAPDETB.NUM = 'CVIO    ' ; NUM = NUM + 1                               13380001
IPAPDETB.NUM = 'DEVSUP  ' ; NUM = NUM + 1                               13390001
IPAPDETB.NUM = 'DIAG    ' ; NUM = NUM + 1                               13400001
IPAPDETB.NUM = 'DUMP    ' ; NUM = NUM + 1                               13410001
IPAPDETB.NUM = 'DUPLEX  ' ; NUM = NUM + 1                               13420001
IPAPDETB.NUM = 'EXIT    ' ; NUM = NUM + 1                               13430001
IPAPDETB.NUM = 'FIX     ' ; NUM = NUM + 1                               13440001
IPAPDETB.NUM = 'GRS     ' ; NUM = NUM + 1                               13450001
IPAPDETB.NUM = 'GRSCNF  ' ; NUM = NUM + 1                               13460001
IPAPDETB.NUM = 'GRSRNL  ' ; NUM = NUM + 1                               13470001
IPAPDETB.NUM = 'ICS     ' ; NUM = NUM + 1                               13480001
IPAPDETB.NUM = 'IOS     ' ; NUM = NUM + 1                               13490001
IPAPDETB.NUM = 'IPS     ' ; NUM = NUM + 1                               13500001
IPAPDETB.NUM = 'LNK     ' ; NUM = NUM + 1                               13510001
IPAPDETB.NUM = 'LNKAUTH ' ; NUM = NUM + 1                               13520001
IPAPDETB.NUM = 'LOGCLS  ' ; NUM = NUM + 1                               13530001
IPAPDETB.NUM = 'LOGLMT  ' ; NUM = NUM + 1                               13540001
IPAPDETB.NUM = 'LOGREC  ' ; NUM = NUM + 1                               13550001
IPAPDETB.NUM = 'LPA     ' ; NUM = NUM + 1                               13560001
IPAPDETB.NUM = 'MAXCAD  ' ; NUM = NUM + 1                               13570001
IPAPDETB.NUM = 'MAXUSER ' ; NUM = NUM + 1                               13580001
IPAPDETB.NUM = 'MLPA    ' ; NUM = NUM + 1                               13590001
IPAPDETB.NUM = 'MSTRJCL ' ; NUM = NUM + 1                               13600001
IPAPDETB.NUM = 'NONVIO  ' ; NUM = NUM + 1                               13610001
IPAPDETB.NUM = 'NSYSLX  ' ; NUM = NUM + 1                               13620001
IPAPDETB.NUM = 'NUCMAP  ' ; NUM = NUM + 1                               13630001
If Substr(FMIDNUM,4,4) >= 6603 then do                                  13640001
   IPAPDETB.NUM = 'OMVS    ' ; NUM = NUM + 1                            13650001
End                                                                     13660001
Else do                                                                 13670001
   IPAPDETB.NUM = 'RESERVED' ; NUM = NUM + 1                            13680001
End                                                                     13690001
IPAPDETB.NUM = 'OPI     ' ; NUM = NUM + 1                               13700001
IPAPDETB.NUM = 'OPT     ' ; NUM = NUM + 1                               13710001
IPAPDETB.NUM = 'PAGE-OPR' ; NUM = NUM + 1                               13720001
IPAPDETB.NUM = 'PAGE    ' ; NUM = NUM + 1                               13730001
IPAPDETB.NUM = 'PAGNUM  ' ; NUM = NUM + 1                               13740001
IPAPDETB.NUM = 'PAGTOTL ' ; NUM = NUM + 1                               13750001
IPAPDETB.NUM = 'PAK     ' ; NUM = NUM + 1                               13760001
IPAPDETB.NUM = 'PLEXCFG ' ; NUM = NUM + 1                               13770001
IPAPDETB.NUM = 'PROD    ' ; NUM = NUM + 1                               13780001
IPAPDETB.NUM = 'PROG    ' ; NUM = NUM + 1                               13790001
IPAPDETB.NUM = 'PURGE   ' ; NUM = NUM + 1                               13800001
IPAPDETB.NUM = 'RDE     ' ; NUM = NUM + 1                               13810001
IPAPDETB.NUM = 'REAL    ' ; NUM = NUM + 1                               13820001
IPAPDETB.NUM = 'RER     ' ; NUM = NUM + 1                               13830001
IPAPDETB.NUM = 'RSU     ' ; NUM = NUM + 1                               13840001
IPAPDETB.NUM = 'RSVNONR ' ; NUM = NUM + 1                               13850001
IPAPDETB.NUM = 'RSVSTRT ' ; NUM = NUM + 1                               13860001
IPAPDETB.NUM = 'SCH     ' ; NUM = NUM + 1                               13870001
IPAPDETB.NUM = 'SMF     ' ; NUM = NUM + 1                               13880001
IPAPDETB.NUM = 'SMS     ' ; NUM = NUM + 1                               13890001
IPAPDETB.NUM = 'SQA     ' ; NUM = NUM + 1                               13900001
IPAPDETB.NUM = 'SSN     ' ; NUM = NUM + 1                               13910001
IPAPDETB.NUM = 'SVC     ' ; NUM = NUM + 1                               13920001
IPAPDETB.NUM = 'SWAP    ' ; NUM = NUM + 1                               13930001
IPAPDETB.NUM = 'SYSNAME ' ; NUM = NUM + 1                               13940001
IPAPDETB.NUM = 'SYSP    ' ; NUM = NUM + 1                               13950001
IPAPDETB.NUM = 'VAL     ' ; NUM = NUM + 1                               13960001
IPAPDETB.NUM = 'VIODSN  ' ; NUM = NUM + 1                               13970001
IPAPDETB.NUM = 'VRREGN  ' ; NUM = NUM + 1                               13980001
If Substr(FMIDNUM,4,4) >= 6604 then do                                  13990001
   IPAPDETB.NUM = 'RTLS    ' ; NUM = NUM + 1                            14000001
End                                                                     14010001
IPAPDETB.0 = NUM-1                                                      14020001
Return                                                                  14030001
                                                                        14040001
BROWSE_ISPF:         /* Browse output if ISPF is active              */ 14050001
Address ISPEXEC "CONTROL ERRORS RETURN"                                 14060001
Address TSO                                                             14070001
prefix = sysvar('SYSPREF')        /* tso profile prefix            */   14080001
uid    = sysvar('SYSUID')         /* tso userid                    */   14090001
If prefix = '' then prefix = uid  /* use uid if null prefix        */   14100001
If prefix <> '' & prefix <> uid then /* different prefix than uid  */   14110001
   prefix = prefix !! '.' !! uid /* use  prefix.uid                */   14120001
ddnm1 = 'DD'!!random(1,99999)   /* choose random ddname            */   14130001
ddnm2 = 'DD'!!random(1,99999)   /* choose random ddname            */   14140001
junk = msg(off)                                                         14150001
"ALLOC FILE("!!ddnm1!!") UNIT(SYSALLDA) NEW TRACKS SPACE(2,1) DELETE",  14160001
      " REUSE LRECL(80) RECFM(F B) BLKSIZE(3120)"                       14170001
"ALLOC FILE("!!ddnm2!!") UNIT(SYSALLDA) NEW TRACKS SPACE(1,1) DELETE",  14180001
      " REUSE LRECL(80) RECFM(F B) BLKSIZE(3120) DIR(1)",               14190001
      " DA('"!!prefix!!".IPLINFO." !!ddnm2!! ".ISPPLIB')"               14200001
junk = msg(on)                                                          14210001
Newstack                                                                14220001
/*************************/                                             14230001
/* IPLINFOP Panel source */                                             14240001
/*************************/                                             14250001
If Substr(ZENVIR,6,1) >= 4 then                                         14260001
  Queue ")PANEL KEYLIST(ISRSPBC,ISR)"                                   14270001
Queue ")ATTR"                                                           14280001
Queue "  _ TYPE(INPUT)   INTENS(HIGH) COLOR(TURQ) CAPS(OFF)" ,          14290001
      "FORMAT(&MIXED)"                                                  14300001
Queue "  ! AREA(DYNAMIC) EXTEND(ON)   SCROLL(ON)"                       14310001
Queue "  + TYPE(TEXT)    INTENS(LOW)  COLOR(BLUE)"                      14320001
Queue "  õ TYPE(TEXT)    INTENS(LOW)  COLOR(TURQ)"                      14330001
Queue "  % TYPE(TEXT)    INTENS(HIGH) COLOR(GREEN)"                     14340001
Queue "  # TYPE(OUTPUT)  INTENS(HIGH) COLOR(TURQ) PAD(-)"               14350001
Queue " 01 TYPE(DATAOUT) INTENS(LOW)"                                   14360001
Queue " 02 TYPE(DATAOUT) INTENS(HIGH)"                                  14370001
Queue " 0B TYPE(DATAOUT) INTENS(HIGH) FORMAT(DBCS)"                     14380001
Queue " 0C TYPE(DATAOUT) INTENS(HIGH) FORMAT(EBCDIC)"                   14390001
Queue " 0D TYPE(DATAOUT) INTENS(HIGH) FORMAT(&MIXED)"                   14400001
Queue " 10 TYPE(DATAOUT) INTENS(LOW)  FORMAT(DBCS)"                     14410001
Queue " 11 TYPE(DATAOUT) INTENS(LOW)  FORMAT(EBCDIC)"                   14420001
Queue " 12 TYPE(DATAOUT) INTENS(LOW)  FORMAT(&MIXED)"                   14430001
Queue ")BODY EXPAND(//)"                                                14440001
Queue "%BROWSE  õ&ZTITLE  / /  %Line#ZLINES  %Col#ZCOLUMS+"             14450001
Queue "%Command ===>_ZCMD / /           %Scroll ===>_Z   +"             14460001
Queue "!ZDATA ---------------/ /-------------------------!"             14470001
Queue "!                     / /                         !"             14480001
Queue "! --------------------/-/-------------------------!"             14490001
Queue ")INIT"                                                           14500001
Queue "  .HELP = IPLINFOH"                                              14510001
Queue "  .ZVARS = 'ZSCBR'"                                              14520001
Queue "  &ZTITLE = 'Mark''s MVS Utilities - IPLINFO'"                   14530001
Queue "  &MIXED = MIX"                                                  14540001
Queue "  IF (&ZPDMIX = N)"                                              14550001
Queue "   &MIXED = EBCDIC"                                              14560001
Queue "  VGET (ZSCBR) PROFILE"                                          14570001
Queue "  IF (&ZSCBR = ' ')"                                             14580001
Queue "   &ZSCBR = 'CSR'"                                               14590001
Queue ")REINIT"                                                         14600001
Queue "  .HELP = IPLINFOH"                                              14610001
Queue "  REFRESH(ZCMD,ZSCBR,ZDATA,ZLINES,ZCOLUMS)"                      14620001
Queue ")PROC"                                                           14630001
Queue "  &ZCURSOR = .CURSOR"                                            14640001
Queue "  &ZCSROFF = .CSRPOS"                                            14650001
Queue "  &ZLVLINE = LVLINE(ZDATA)"                                      14660001
Queue "  VPUT (ZSCBR) PROFILE"                                          14670001
Queue ")END"                                                            14680001
Queue ""                                                                14690001
/*                                    */                                14700001
"ALLOC FILE(IPLINFOP) SHR REUSE",                                       14710001
      " DA('"!!prefix!!".IPLINFO." !!ddnm2!! ".ISPPLIB(IPLINFOP)')"     14720001
"EXECIO * DISKW IPLINFOP (FINIS"                                        14730001
/* "FREE FI(IPLINFOP)" */                                               14740001
Delstack                                                                14750001
Newstack                                                                14760001
/*************************/                                             14770001
/* IPLINFOH Panel source */                                             14780001
/*************************/                                             14790001
If Substr(ZENVIR,6,1) >= 4 then                                         14800001
  Queue ")PANEL KEYLIST(ISRSPBC,ISR)"                                   14810001
Queue ")ATTR DEFAULT(!+_)"                                              14820001
Queue "  _ TYPE(INPUT)   INTENS(HIGH) COLOR(TURQ) CAPS(OFF)" ,          14830001
      "FORMAT(&MIXED)"                                                  14840001
Queue "  + TYPE(TEXT)    INTENS(LOW)  COLOR(BLUE)"                      14850001
Queue "  õ TYPE(TEXT)    INTENS(LOW)  COLOR(TURQ)"                      14860001
Queue "  ! TYPE(TEXT)    INTENS(HIGH) COLOR(GREEN)"                     14870001
Queue ")BODY EXPAND(//)"                                                14880001
Queue "!HELP    õ&ZTITLE  / / "                                         14890001
Queue "!Command ===>_ZCMD / / "                                         14900001
Queue "+                                                              " 14910001
Queue "+EXECUTION SYNTAX:                                             " 14920001
Queue "+                                                              " 14930001
Queue "!TSO %IPLINFO <option>                                         " 14940001
Queue "+                                                              " 14950001
Queue "+VALID OPTIONS ARE 'ALL' (default), 'IPL', 'VERSION'," !!,       14960001
      " 'STOR', 'CPU',"                                                 14970001
Queue "+                  'IPA', 'SYMBOLS', 'VMAP', 'PAGE', and 'SUB'." 14980001
Queue "+Examples:                                                     " 14990001
Queue "! TSO %IPLINFO        +(Display all Information)               " 15000001
Queue "! TSO %IPLINFO IPL    +(Display IPL Information)               " 15010001
Queue "! TSO %IPLINFO VERSION+(Display Version Information)           " 15020001
Queue "! TSO %IPLINFO STOR   +(Display Storage Information)           " 15030001
Queue "! TSO %IPLINFO CPU    +(Display CPU Information)               " 15040001
Queue "! TSO %IPLINFO IPA    +(Display Initialization Information)    " 15050001
Queue "! TSO %IPLINFO SYMBOLS+(Display Static System Symbols)         " 15060001
Queue "! TSO %IPLINFO VMAP   +(Display a Virtual Storage Map)         " 15070001
Queue "! TSO %IPLINFO PAGE   +(Display Page Data Set Usage",            15080001
                              "Information)"                            15090001
Queue "! TSO %IPLINFO SUB    +(Display Subsystem Information)         " 15100001
Queue "+                                                              " 15110001
Queue "õ&ADLINE"                                                        15120001
Queue ")INIT"                                                           15130001
Queue "  .HELP = ISR10000"                                              15140001
Queue "  &ZTITLE = 'Mark''s MVS Utilities - IPLINFO'"                   15150001
Queue "  &L1 = 'Mark''s MVS Utilities -'"                               15160001
Queue "  &L2 = 'http://home.flash.net/-mzelden/mvsutil.html'"           15170001
Queue "  &ADLINE  = '&L1 &L2'"                                          15180001
Queue "  &MIXED = MIX"                                                  15190001
Queue "  IF (&ZPDMIX = N)"                                              15200001
Queue "   &MIXED = EBCDIC"                                              15210001
Queue ")END"                                                            15220001
Queue ""                                                                15230001
/*                                    */                                15240001
"ALLOC FILE(IPLINFOP) SHR REUSE",                                       15250001
      " DA('"!!prefix!!".IPLINFO." !!ddnm2!! ".ISPPLIB(IPLINFOH)')"     15260001
"EXECIO * DISKW IPLINFOP (FINIS"                                        15270001
"FREE FI(IPLINFOP)"                                                     15280001
Delstack                                                                15290001
"EXECIO * DISKW" ddnm1 "(FINIS"                                         15300001
zerrsm  = 'IPLINFO' LASTUPD                                             15310001
zerrlm  = 'IPLINFO -' OPTION 'option.' ,                                15320001
          'Last updated on' LASTUPD !!'. Written by' ,                  15330001
          'Mark Zelden. Mark''s MVS Utilities -' ,                      15340001
          'http://home.flash.net/-mzelden/mvsutil.html'                 15350001
zerralrm = 'NO'        /* msg - no alarm */                             15360001
zerrhm   = 'IPLINFOH'  /* help panel */                                 15370001
address ISPEXEC "LIBDEF ISPPLIB LIBRARY ID("!!ddnm2!!") STACK"          15380001
address ISPEXEC "SETMSG MSG(ISRZ002)"                                   15390001
address ISPEXEC "LMINIT DATAID(TEMP) DDNAME("!!ddnm1!!")"               15400001
address ISPEXEC "BROWSE DATAID("!!temp") PANEL(IPLINFOP)"               15410001
address ISPEXEC "LMFREE DATAID("!!temp")"                               15420001
address ISPEXEC "LIBDEF ISPPLIB"                                        15430001
junk = msg(off)                                                         15440001
"FREE FI("!!ddnm1!!")"                                                  15450001
"FREE FI("!!ddnm2!!")"                                                  15460001
Return                                                                  15470001
                                                                        15480001
/* rexx */                                                              15490001
RDATE:                                                                  15500001
/*                                       */                             15510001
/* AUTHOR: Mark Zelden                   */                             15520001
/*                                       */                             15530001
/************************************************/                      15540001
/* Convert MM DD YYYY , YYYY DDD, or NNNNN to   */                      15550001
/* standard date output that includes the day   */                      15560001
/* of the week and the number of days (NNNNN)   */                      15570001
/* from January 1, 1900. This is not the same   */                      15580001
/* as the Century date!                         */                      15590001
/*                                              */                      15600001
/* A parm of "TODAY" can also be passed to      */                      15610001
/* the date conversion routine.                 */                      15620001
/* MM DD YYYY can also be specifed as           */                      15630001
/* MM/DD/YYYY or MM-DD-YYYY.                    */                      15640001
/*                                              */                      15650001
/* The output format is always as follows:      */                      15660001
/*      MM/DD/YYYY.JJJ NNNNN WEEKDAY            */                      15670001
/*                                              */                      15680001
/* The above value will be put in the special   */                      15690001
/* REXX variable "RESULT"                       */                      15700001
/* example: CALL RDATE TODAY                    */                      15710001
/* example: CALL RDATE 1996 300                 */                      15720001
/* example: CALL RDATE 10 26 1996               */                      15730001
/* example: CALL RDATE 10/26/1996               */                      15740001
/* example: CALL RDATE 10-26-1996               */                      15750001
/* example: CALL RDATE 35363                    */                      15760001
/* result:  10/26/1996.300 35363 Saturday       */                      15770001
/************************************************/                      15780001
arg P1 P2 P3                                                            15790001
                                                                        15800001
If Pos('/',P1) <> 0 ! Pos('-',P1) <> 0 then do                          15810001
  PX =  Translate(P1,'  ','/-')                                         15820001
  Parse var PX P1 P2 P3                                                 15830001
End                                                                     15840001
                                                                        15850001
JULTBL = '000031059090120151181212243273304334'                         15860001
DAY.0 = 'Sunday'                                                        15870001
DAY.1 = 'Monday'                                                        15880001
DAY.2 = 'Tuesday'                                                       15890001
DAY.3 = 'Wednesday'                                                     15900001
DAY.4 = 'Thursday'                                                      15910001
DAY.5 = 'Friday'                                                        15920001
DAY.6 = 'Saturday'                                                      15930001
                                                                        15940001
Select                                                                  15950001
  When P1 = 'TODAY' then do                                             15960001
    CURDATE = date('s')                                                 15970001
    P1 = Substr(CURDATE,5,2)                                            15980001
    P2 = Substr(CURDATE,7,2)                                            15990001
    P3 = Substr(CURDATE,1,4)                                            16000001
    call CONVERT_MDY                                                    16010001
    call THE_END                                                        16020001
  end                                                                   16030001
  When P2 = '' & P3 = '' then do                                        16040001
    call CONVERT_NNNNN                                                  16050001
    call THE_END                                                        16060001
  end                                                                   16070001
  When P3 = '' then do                                                  16080001
    call CONVERT_JDATE                                                  16090001
    call DOUBLE_CHECK                                                   16100001
    call THE_END                                                        16110001
  end                                                                   16120001
  otherwise do                                                          16130001
    call CONVERT_MDY                                                    16140001
    call DOUBLE_CHECK                                                   16150001
    call THE_END                                                        16160001
  end                                                                   16170001
end /* end select */                                                    16180001
/* say RDATE_VAL; exit 0  */                                            16190001
return RDATE_VAL                                                        16200001
/**********************************************/                        16210001
/*  E N D    O F   M A I N L I N E   C O D E  */                        16220001
/**********************************************/                        16230001
                                                                        16240001
CONVERT_MDY:                                                            16250001
if P1<1 ! P1>12 then do                                                 16260001
  say 'Invalid month passed to date routine'                            16270001
  exit 12                                                               16280001
end                                                                     16290001
if P2<1 ! P2>31 then do                                                 16300001
  say 'Invalid day passed to date routine'                              16310001
  exit 12                                                               16320001
end                                                                     16330001
if (P1=4 ! P1=6 ! P1=9 ! P1=11) & P2>30 then do                         16340001
  say 'Invalid day passed to date routine'                              16350001
  exit 12                                                               16360001
end                                                                     16370001
if P3<1900 ! P3>2099 then do                                            16380001
  say 'Invalid year passed to date routine'                             16390001
  exit 12                                                               16400001
end                                                                     16410001
BASE   = Substr(JULTBL,((P1-1)*3)+1,3)                                  16420001
if (P3//4=0 & P3<>1900) then LEAP= 1                                    16430001
  else LEAP = 0                                                         16440001
if P1 > 2 then BASE = BASE+LEAP                                         16450001
JJJ = BASE + P2                                                         16460001
                                                                        16470001
MM   = P1                                                               16480001
DD   = P2                                                               16490001
YYYY = P3                                                               16500001
return                                                                  16510001
                                                                        16520001
CONVERT_NNNNN:                                                          16530001
if P1<1 ! P1>73049 then do                                              16540001
  say 'Invalid date passed to date routine. NNNNN must be 1-73049'      16550001
  exit 12                                                               16560001
end                                                                     16570001
/* Determine YYYY and JJJ */                                            16580001
if P1>365 then P1=P1+1                                                  16590001
YEARS_X4=(P1-1)%1461                                                    16600001
JJJ=P1-YEARS_X4*1461                                                    16610001
EXTRA_YEARS=(JJJ*3-3)%1096                                              16620001
JJJ=JJJ-(EXTRA_YEARS*1096+2)%3                                          16630001
YYYY=YEARS_X4*4+EXTRA_YEARS+1900                                        16640001
P1 = YYYY ; P2 = JJJ ;  call CONVERT_JDATE                              16650001
                                                                        16660001
CONVERT_JDATE:                                                          16670001
if P1<1900 ! P1>2099 then do                                            16680001
  say 'Invalid year passed to date routine'                             16690001
  exit 12                                                               16700001
end                                                                     16710001
if P2<1 ! P2>366 then do                                                16720001
  say 'Invalid Julian date passed to date routine'                      16730001
  exit 12                                                               16740001
end                                                                     16750001
if (P1//4=0 & P1<>1900) then LEAP= 1                                    16760001
  else LEAP = 0                                                         16770001
ADJ1 = 0                                                                16780001
ADJ2 = 0                                                                16790001
Do MM = 1 to 11                                                         16800001
   VAL1 = Substr(JULTBL,((MM-1)*3)+1,3)                                 16810001
   VAL2 = Substr(JULTBL,((MM-1)*3)+4,3)                                 16820001
   if MM >=2 then ADJ2 = LEAP                                           16830001
   if MM >=3 then ADJ1 = LEAP                                           16840001
   if P2 > VAL1+ADJ1 & P2 <= VAL2+ADJ2 then do                          16850001
        DD = P2-VAL1-ADJ1                                               16860001
        MATCH = 'Y'                                                     16870001
        leave                                                           16880001
   end                                                                  16890001
end                                                                     16900001
if MATCH <> 'Y' then do                                                 16910001
    MM = 12                                                             16920001
    DD = P2-334-LEAP                                                    16930001
end                                                                     16940001
                                                                        16950001
YYYY = P1                                                               16960001
JJJ  = P2                                                               16970001
return                                                                  16980001
                                                                        16990001
DOUBLE_CHECK:                                                           17000001
if MM = 2 then do                                                       17010001
   if DD > 28 & LEAP = 0 then do                                        17020001
     say 'Invalid day passed to date routine'                           17030001
     exit 12                                                            17040001
   end                                                                  17050001
   if DD > 29 & LEAP = 1 then do                                        17060001
     say 'Invalid day passed to date routine'                           17070001
     exit 12                                                            17080001
   end                                                                  17090001
end                                                                     17100001
if LEAP = 0 & JJJ > 365 then do                                         17110001
  say 'Invalid Julian date passed to date routine'                      17120001
  exit 12                                                               17130001
end                                                                     17140001
return                                                                  17150001
                                                                        17160001
THE_END:                                                                17170001
YR_1900 = YYYY-1900                                                     17180001
NNNNN = (YR_1900*365) +(YR_1900+3)%4 + JJJ                              17190001
if YYYY > 1900 then NNNNN = NNNNN-1                                     17200001
INDEX   = NNNNN//7  /* index to DAY stem */                             17210001
WEEKDAY =  DAY.INDEX                                                    17220001
                                                                        17230001
DD      = Right(DD,2,'0')                                               17240001
MM      = Right(MM,2,'0')                                               17250001
YYYY    = Strip(YYYY)                                                   17260001
NNNNN   = Right(NNNNN,5,'0')                                            17270001
JJJ     = Right(JJJ,3,'0')                                              17280001
                                                                        17290001
RDATE_VAL = MM!!'/'!!DD!!'/'!!YYYY!!'.'!!JJJ!!' '!!NNNNN!!' '!!WEEKDAY  17300001
return                                                                  17310001
