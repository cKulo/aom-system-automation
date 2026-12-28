*********************************************************************   00010000
***        A F / O P E R A T E R   F O R  M V S   3 4 0           ***   00020000
*********************************************************************   00030000
ABENDLIM(WTO(30),CMD(5)), CMD AND WTO ABEND LIMITS                      00040000
ARM(LISTEN,ENABLED(ELEMENT(SAOM&S.),READY)),                            00040102
*CACHE(STRNAME(SAOM_RSV_POOL),MAXSIZE(8)),                              00041007
CID(0),                   CONSOLE ID.  ( MASTER CONSOLE # )             00042016
CKPT,                     CHECKPOINT OPTION                             00043000
CMD('EX AOM$SYSX'),       INIT REXX                                     00044014
CONSOLE(TYPE(EMCS),LIMIT(60),PREFIX(AOM&S.),KEY(AOM&S.)),               00044110
CPULIM(800),              MAXIMUM CPU PER MATCH                         00044200
DISKMLOG,                 DASD MESSAGE LOG PROCESSING OPTION            00044300
HOSTNAME($$HOSTS),        NAME OF THE TRUSTED HOSTNAMES MEMBER          00044400
JESTBL(KOGJ3&OSVER.&OSREL.), JES OFFSET TABLE NAME                      00044606
*LINKDEFS($$LINKS),        NAME OF THE LINK DEFINITIONS MEMBER          00044705
LINKID(&SYSNAME.),        MSMF LINKID                                   00044805
LOGONTLM(5),              VTM LOGON TIME OUT LIMIT                      00044905
MAXJOBS(0),               MAXJOBS (MAXIMUM NUMBER OF JOBS)              00045005
MAXMAT(5000),             MAXIMUM CONCURRENTLY MATCHES IN THE QUEUE     00045105
MAXRUN(500),              MAXIMUM NUMBER OF CONCURRENT RUNNING MATCHES  00046000
MAXTRP(4000),             MAXIMUM NUMBER OF ENABLED TRAPS.              00047000
MLWTO(FIRST,BUFNUM(50),MAXTVAL(30)),    MLWTO OPTIONS                   00048000
MPFOPTS(NONE),            MPFOPTS:  SUPP,AUTO OR NONE                   00049000
MSGDFLT(ROUT(2,11),DESC(5),TPUT),       MESSAGE DEFAULTS                00050000
MSMF_INTEGRITY_LEVEL(CONFIRM),           MSMF MESSAGE CONFIRMATION      00060000
MSMF_INTEGRITY_SCOPE(ALL),                                              00070000
MSGLIM(1000),             MAXIMUM MESSAGES OUTPUT PER MATCH.            00080000
OPERRESP(MAXTVAL(20)),    DEFAULT TIMEOUT FOR MLWTOS WITH NO END MARKER 00090000
OSYSNAME(Y),              TRAP ON ORIGIN SYSTEM NAME(I.E. SENDING SYSTE 00100000
POVITRGC(™),              POVI TRIGGER DEFAULT                          00110000
REXXARGS(AF),             REXX AF OR TSO                                00120000
REXXOUT(NOWTO),           REXXOUT WTO OR NOWTO                          00130000
RELOAD(ALL,NOLIST),       RELOAD OPTION                                 00140000
RO(0),                    RELATIVE ORDER NUMBER                         00150000
SUBSYS(AOM),              SUBSYSTEM IDENTIFIER                          00160000
TODISYNC(N),              TOD SYNC AT START-UP                          00170000
TRAPDFLT(LOG,ENABLE,NORETAIN),   TRAP DEFAULTS                          00180000
TRAPRESP(Y),              TRAP ON MESSAGES GENERATED FROM OPER RESP     00190000
UNDFTEXT(LOG)             HOW TO PROCESS UNDEFINED TEXT                 00200000
