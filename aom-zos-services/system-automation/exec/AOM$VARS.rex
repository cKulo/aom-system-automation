/* REXX                                                               */00010000
                                                                        00020000
/**********************************************************************/00070000
/*CHECK GLOBAL VARIABLES AND DISPLAY ON THE MASTER CONSOLE.           */00080000
/**********************************************************************/00090000
                                                                        00100000
/**********************************************************************/00110000
/*            CHECK THE JES OFFSET TABLE VARIABLE POOL.               */00120000
/**********************************************************************/00130000
                                                                        00140000
sysid  = GLBVGET('AOSID')                                               00150000
sysid  = SYSVGET('AOSYSID')                                             00160000
ssname = SYSVGET('AOSSNAME')                                            00170000
jobid  = GLBVGET('AOJOBID')                                             00180000
roomn  = GLBVGET('AOROOMN')                                             00190000
mclass = GLBVGET('AOMCLASS')                                            00200000
nonde  = GLBVGET('AONONDE')                                             00210000
indev  = GLBVGET('AOINDEV')                                             00220000
                                                                        00230000
say ' '                                                                 00240000
say '   JES MATCH VARIABLE TEST'                                        00250000
say '   ======================='                                        00260000
say ' '                                                                 00270000
say '   AOSID               SYSTEM ID =  ' AOSID                        00280000
say '   AOSYSID             SYSTEM ID =  ' AOSID                        00290000
say '                   SUB-SYSTEM ID =  ' AOSSNAME                     00300000
say '                     JES2 JOB ID =  ' AOJOBID                      00310000
say '           ROOM (OUT BIN) NUMBER =  ' AOROOMN                      00320000
say '                   MESSAGE CLASS =  ' AOMCLASS                     00330000
say '     ORIGINATING NODE OF THE JOB =  ' AONONDE                      00340000
say '         INPUT DEVICE OF THE JOB =  ' AOINDEV                      00350000
                                                                        00360000
/******************************************************************/    00370000
/*                  TEST GLOBAL MATCH VARIABLES                   */    00380000
/******************************************************************/    00390000
                                                                        00400000
jname  = GLBVGET('AOJNAME')                                             00410000
jid    = GLBVGET('AOJID')                                               00420000
jtype  = GLBVGET('AOJTYPE')                                             00430000
trap   = GLBVGET('AOTRAP')                                              00440000
ttype  = GLBVGET('AOTTYPE')                                             00450000
ttext  = GLBVGET('AOTEXT')                                              00460000
tcount = GLBVGET('AOCOUNT')                                             00470000
tdate  = GLBVGET('AOGDATE')                                             00480000
ttime  = GLBVGET('AOTIME')                                              00490000
                                                                        00500000
say ' '                                                                 00510000
say '   GLOBAL MATCH VARIABLE TEST'                                     00520000
say '   =========================='                                     00530000
say ' '                                                                 00540000
say '                JOBNAME, TASKNAME OR TSO USER ID = ' AOJNAME       00550000
say ' JOB TYPE (IMS, JOB, STC, TSU, O2, OC, OI OR OM) = ' AOJTYPE       00560000
say '          JOB, STC, STC NUMBER OR CONSOLE NUMBER = ' AOJID         00570000
say '                      TRAP NAME OF CURRENT MATCH = ' AOTRAP        00580000
say '      TYPE OF TRAP THAT CAUSED THE CURRENT MATCH = ' AOTTYPE       00590000
say '  TEXT OF TRAPPED CMD, MSG OR OMEGAMON EXCEPTION = ' AOTEXT        00600000
say '                           COUNT OF TRAP MATCHES = ' AOCOUNT       00610000
say '                    DATE ON WHICH MATCH OCCURRED = ' AOGDATE       00620000
say '                        TIME WHEN MATCH OCCURRED = ' AOTIME        00630000
                                                                        00640000
/****************************************************************/      00650000
/*                   DISPLAY SYSTEM VARIABLES                   */      00660000
/****************************************************************/      00670000
                                                                        00680000
consid = SYSVGET('AOCONSID')                                            00690000
cpulim = SYSVGET('AOCPULIM')                                            00700000
cpuser = SYSVGET('AOCPUSER')                                            00710000
smfid  = SYSVGET('AOSMFID')                                             00720000
task   = SYSVGET('AOTASK')                                              00730000
lsysnm = SYSVGET('AOLSYSNM')                                            00740000
maxmat = SYSVGET('AOMAXMAT')                                            00750000
maxtrp = SYSVGET('AOMAXTRP')                                            00760000
msglim = SYSVGET('AOMSGLIM')                                            00770000
ssctad = SYSVGET('AOSSCTAD')                                            00780000
syscnm = SYSVGET('AOSYSCNM')                                            00790000
syscon = SYSVGET('AOSYSCON')                                            00800000
sysnum = SYSVGET('AOSYSNUM')                                            00810000
vsn    = SYSVGET('AOVSN')                                               00820000
rls    = SYSVGET('AORLS')                                               00830000
say ' '                                                                 00840000
say '        SYSTEM VARIABLE TEST'                                      00850000
say '   ================================'                               00860000
say ' '                                                                 00870000
say '                           CONSOLE ADDRESS SPACE ID = ' AOCONSID   00880000
say '                      MAXIMUM CPU SECONDS PER MATCH = ' AOCPULIM   00890000
say '                                  CPU SERIAL NUMBER = ' AOCPUSER   00900000
say '                                      SMF SYSTEM ID = ' AOSMFID    00910000
say '                                   AO/MVS TASK NAME = ' AOTASK     00920000
say '                     CONTENTS OF LSYSNAME PARAMETER = ' AOLSYSNM   00930000
say '               MAXIMUM NUMBER OF CONCURRENT MATCHES = ' AOMAXMAT   00940000
say '                    MAXIMUM NUMBER OF TRAPS ALLOWED = ' AOMAXTRP   00950000
say '               MAXIMUM NUMBER OF MESSAGES PER MATCH = ' AOMSGLIM   00960000
say '                     ADDRESS OF AO/MVS SSCT ENTRY = ' AOSSCTAD     00970001
say '       CONSOLE NAME FROM WHICH AO/MVS WAS STARTED = ' AOSYSCNM     00980000
say '                        AO/MVS STARTUP CONSOLE ID = ' AOSYSCON     00990000
say '  NUMBER OF MATCHES SINCE THE LAST AO/MVS RESTART = ' AOSYSNUM     01000000
say '                            AO/MVS VERSION NUMBER = ' AOVSN        01010000
say '                            AO/MVS RELEASE NUMBER = ' AORLS        01020000
                                                                        01030000
/*******************************************************************/   01040000
/*          BUILT-IN FUNCTION TESTS - SUBSTR, DATE AND TIME        */   01050000
/*******************************************************************/   01060000
                                                                        01070000
say ' '                                                                 01080000
say '   REXX FUNCTIONS TESTS '                                          01090000
say '   =================================================='             01100000
say ' '                                                                 01110000
                                                                        01120000
vsn = SYSVGET('AOVSN')                                                  01130000
rls = SYSVGET('AORLS')                                                  01140000
aovsn = substr(AOVSN,2,1)                                               01150000
say 'AO/MVS Version is:  ' AOVSN !! AORLS                               01160000
today = DATE()                                                          01170000
curtime = TIME()                                                        01180000
                                                                        01190000
say '*************************************************************'     01200000
say 'Today''s date is:  ' today                                         01210000
say 'The current time is: ' curtime                                     01220000
say '*************************************************************'     01230000
                                                                        01240000
exit(0);                                                                01780000
