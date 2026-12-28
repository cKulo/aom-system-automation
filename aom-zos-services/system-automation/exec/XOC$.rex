/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
/*%Copyright Version 01.8  2008.09.16   14:16:26.550622 */              00040007
/*                                                                      00050001
                                                                        00060001
   Define and process TRAP that is triggered by OMEGAMON for            00070001
   CICS exception messages.                                             00080001
                                                                        00090001
   Exception:  XTOD  CICS clock not updated                             00100001
                                                                        00110001
   Activities: ADD                                                      00120001
               ENABLE                                                   00130001
               DISABLE                                                  00140001
               DELETE                                                   00150001
               SHOW                                                     00160001
                                                                        00170001
                                                                        00180001
  DB2 exception names:                                                  00190001
    DBON  CICS not attached to DB2                                      00200001
    DBUP  CICS attached to DB2 at shutdown                              00210001
    DB21  Requested threads for tran > nn                               00220001
    DB22  Thread requests for tran > nn%                                00230001
    DB2A  Aborts for tran > nn%                                         00240001
    DB2M  Active threads for tran > nn                                  00250001
    DB2T  Threads in use for tran > nn%                                 00260001
    DB2W  Waits for tran > nn%                                          00270001
                                                                        00280001
                                                                        00290001
  DL/I exception names:                                                 00300001
    DBMN  DL/I DB monitor active                                        00310001
    DLCL  DBCTL inactive                                                00320001
    DLDB  DMBs unavailable > nn                                         00330001
    DLPB  PSBs unavailable > nn                                         00340001
    DLTH  DL/I threads utilization > nn%                                00350001
    DMBP  DMB pool utilization > nn%                                    00360001
    ENQP  Enqueue pool utilization > nn%                                00370001
                                                                        00380001
  I/O-related exception names:                                          00390001
    DNRS  DASD not responding                                           00400001
    DRDY  DASD dropped ready                                            00410001
    IOHI  I/O rate exceeds nn per second                                00420001
    TNRS  Tape not responding                                           00430001
    TPDR  Tape dropped ready                                            00440001
    VTMA  VTAM ACB not open                                             00450001
    JCJS  Journals waiting for WTORs                                    00460001
                                                                        00470001
  Task control exception names:                                         00480001
    AMXP  Active max tasks > nn%                                        00490001
    AMXT  At or over active max tasks                                   00500001
    CMXP  Class max tasks > nn%                                         00510001
    CMXT  System at CMXT for class n                                    00520001
    MAXP  Total max tasks > nn%                                         00530001
    MAXT  At or over max tasks                                          00540001
    RMTH  Remote links in use exceed nn% or                             00550001
          Remote Scheduler pending for system                           00560001
    RMTT  Total link waits > nn                                         00570001
    TRLO  Transaction rate < nn                                         00580001
                                                                        00590001
  Terminal control exception names:                                     00600001
    RMTH  Remote links in use exceed nn% or Remote Scheduler            00610001
          pending for system                                            00620001
    RMTT  Total link waits > nn                                         00630001
    VTMA  VTAM ACB not open                                             00640001
                                                                        00650001
  OMEGAMON exception names:                                             00660001
    DPRO CICS dispatch priority exceeds OMEGAMON                        00670001
    DXAB Bottleneck analysis task abend                                 00680001
    EXPD OMEGAMON product expiration date                               00690001
    GRSP Transaction, program, terminal, or LU response exceeds         00700001
         n.n secs                                                       00710001
    INAB Interval recording collector abend                             00720001
                                                                        00730001
  MVS (CPU, virtual, and real storage) exception names:                 00740001
    CPHI  CPU rate > nn%                                                00750001
    CPLO  CPU rate < nn%                                                00760001
    LSQA  Contiguous LSQA < nnnnK                                       00770001
    OSCH  Contiguous OSCOR > nnnnk                                      00780001
    OSCL  Contiguous OSCOR < nnnnK                                      00790001
    PAGE  Page-in rate > nn per second                                  00800001
    WSHI  Working set size > nnnK                                       00810001
    WSLO  Working set size < nnnK                                       00820001
                                                                        00830001
  CICS storage control exception names:                                 00840001
    DSAV  DSA pages available < nn                                      00850001
    DSHI  DSA used percentage > nn                                      00860001
    DSIZ  Total DSA size < nn pages                                     00870001
    DSLO  DSA used percentage < nn                                      00880001
    DSTO  DSA available storage < nnK                                   00890001
    ESAV  EDSA pages available < nn                                     00900001
    ESHI  EDSA used percentage > nn                                     00910001
    ESIZ  Total EDSA size < nn pages                                    00920001
    ESLO  EDSA used percentage < nn                                     00930001
    ESOS  EDSA short-on-storage                                         00940001
    ESTO  EDSA available storage < nnK                                  00950001
    PCRT  Program compressions > nn                                     00960001
    SVSY  Storage violations > nnn                                      00970001
    SVTK  Storage viols/task > nnn                                      00980001
    SVTR  Storage viols/term > nnn                                      00990001
    XSOS  DSA short-on-storage                                          01000001
                                                                        01010001
  Transient Data exception names:                                       01020001
    TDBU  TD buffers in use > nn%                                       01030001
    TDBW  TD current buffer waits > nn                                  01040001
    TDCI  TD CIs in use > nn%                                           01050001
    TDHI  TD queue exceeds trigger                                      01060001
    TDQU  TD queue length > nn                                          01070001
    TDSH  TD strings in use > nn%                                       01080001
    TDST  TD total string waits > nn                                    01090001
                                                                        01100001
  Temporary Storage exception names:                                    01110001
    TSBU TS buffers in use > nn%                                        01120001
    TSBW TS current buffer waits > nn                                   01130001
    TSSH TS strings in use > nn%                                        01140001
    TSST TS total string waits > nn                                     01150001
    TSWC TS total conflicts > nn                                        01160001
    TSWW TS task wait/queue > nn                                        01170001
    TSMT TS Main total storage  > nn                                    01180001
    TSQS TS Queue storage amnt/queue> nn                                01190001
                                                                        01200001
  VSAM exception names:                                                 01210001
    SRHn LSR pool n strings in use > nn%                                01220001
    SRLn LSR pool n lookaside ratio < nn%                               01230001
    SRTn LSR pool n string waits > nn                                   01240001
    STIO String waits per I/O > nn%                                     01250001
    STRU Strings in use > nn%                                           01260001
    STRW Total string waits > nn                                        01270001
                                                                        01280001
  Exceptions for current VSAM cycle:                                    01290001
    VCAS Data CA splits > nn                                            01300001
    VCIS Data CI splits > nn                                            01310001
    VINX Index CA/CI splits, new extents                                01320001
    VMEX New data extents > nn                                          01330001
                                                                        01340001
  CICS exceptions:                                                      01350001
    DUMP  CICS is taking a system dump                                  01360001
    NDMP  Number of transaction dumps exceeds nnn                       01370001
    SDMP  Number of system dumps exceeds nnn                            01380001
    XRFA  XRF system is not active                                      01390001
    XTOD  CICS clock not updated                                        01400001
                                                                        01410001
*/                                                                      01420001
                                                                        01430001
/*%INCLUDE AO$EXC */                                                    01440001
/*%INCLUDE AO$TRACE */                                                  01450001
                                                                        01460001
Call SYSVGET 'AOSYSID', 'AOSUBSYS'                                      01470001
Call GLBVGET 'AOTTYPE', 'AOTEXT'                                        01480001
                                                                        01490001
If AOTTYPE = 'CMD',                                                     01500001
 ! AOTTYPE = 'TOD' Then Do                                              01510001
   /*%INCLUDE AO$ARG */                                                 01520001
   Parse Upper Var Arg arg1 arg2 .                                      01530001
                                                                        01540001
   If arg2 = '.' Then arg2 = ''                                         01550001
   activity = space(arg1 arg2)                                          01560001
                                                                        01570001
   Select                                                               01580001
      When abbrev('ADD',activity) Then Do                               01590001
         "TRAP DEL("Src.TrapId"*)"                                      01600001
         "TRAP ADD("Src.TrapId")",                                      01610001
              "XOC('*')",                                               01620001
              "ACTION('EX "Src.Exec"')",                                01630002
              "ENABLE NOLOG"                                            01640005
         End                                                            01650001
      When abbrev('DISABLE',activity,2) Then Do                         01660001
         "TRAP DISABLE("Src.TrapId"*)"                                  01670001
         End                                                            01680001
      When abbrev('DELETE',activity,2) Then Do                          01690001
         "TRAP DEL("Src.TrapId"*)"                                      01700001
         End                                                            01710001
      When abbrev('ENABLE',activity) Then Do                            01720001
         "TRAP ENABLE("Src.TrapId"*)"                                   01730001
         End                                                            01740001
      When abbrev('SHOW',activity) Then Do                              01750001
         aoendcc = 20                                                   01760001
         RC = GLBVPUT 'AOENDCC'                                         01770001
         "SHOW TRAPS("Src.TrapId"*)"                                    01780001
         End                                                            01790001
      Otherwise                                                         01800001
/*%INCLUDE AO$EVENT */                                                  01810001
      End                                                               01820001
   End                                                                  01830001
                                                                        01840001
If AOTTYPE = 'XOC' Then Do                                              01850001
   Call GLBVGET 'AOCOUNT', 'AOCPULIM', 'AOGDATE4', 'AOMATENT',,         01860002
                'AOMATNUM', 'AOSID', 'AOTEXT', 'AOTIME',,               01870002
                'AOWTONO', 'AOXANSID'                                   01880001
/* "AFADDR "AOXANSID                                                    01890001
   Call INFO "XTOD on CICS system "AOXANSID" Task=???? Number=????"     01900001
   */                                                                   01910001
   Queue "AOCOUNT:  " AOCOUNT                                           01920001
/* Queue "AOCPULIM: " AOCPULIM*/                                        01930002
   Queue "AOGDATE4: " AOGDATE4                                          01940001
/* Queue "AOMATENT: " AOMATENT*/                                        01950004
   Queue "AOMATNUM: " AOMATNUM                                          01960001
   Queue "AOSID:    " AOSID                                             01970001
   Queue "AOTEXT:   " AOTEXT                                            01980001
   Queue "AOTIME:   " AOTIME                                            01990001
/* Queue "AOWTONO:  " AOWTONO*/                                         02000002
   Queue "AOXANSID: " AOXANSID                                          02010001
   Call aom$smtp '',,                                                   02020001
                 'eMail(ONCALL-MVS)',,                                  02030001
                 'eMail(KUL)',,                                         02040001
                 '',,                                                   02041007
                 AOXANSID": "space(AOTEXT),,                            02050004
                 "QUEUE"                                                02060001
   Say AOXANSID": "space(AOTEXT)                                        02070005
   End                                                                  02080001
                                                                        02090001
Return                                                                  02100001
                                                                        02110001
/*%INCLUDE AO$ERROR */                                                  02120001
                                                                        02130001
