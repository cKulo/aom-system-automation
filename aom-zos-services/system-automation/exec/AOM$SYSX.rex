/* REXX                                                               */00010000
/*%Copyright Copyright (c)  2004.  Christian Kulovits  */               00011027
/*%Copyright All Rights Reserved.  */                                   00012027
/*%Copyright Version 01.31  2006.05.23   16:12:34.329848 */             00013030
                                                                        00020000
/*%INCLUDE AO$EXC */                                                    00021001
/*%INCLUDE AO$TRACE */                                                  00022013
/*%INCLUDE AO$ARG */                                                    00022118
                                                                        00022518
dlm = copies('_',88)                                                    00022626
Parse Upper Var Arg Option                                              00023017
                                                                        00023201
/*                                                                      00023302
AOM.Exec.AOM$IPL.TraceOpt = 'I'                                         00024001
RC = SHARVPUT("SYSTEM", "AOM.Exec.")                                    00025017
*/                                                                      00025102
                                                                        00026013
RC = SHARVGET("SYSTEM", "AOM.Startup.Phase")                            00027017
If RC = 0 Then Do                                                       00028017
   Say dlm                                                              00029022
   Say 'Invalid Invocation of' Src.Exec                                 00029117
   Say dlm                                                              00029222
   Exit(8)                                                              00029317
   End                                                                  00029417
AOM.Startup.Phase = 0                                                   00029501
RC = SHARVPUT("SYSTEM", "AOM.Startup.Phase")                            00029617
                                                                        00029701
"AF RXSEARCH(LOAD)"    /* REXX or LOAD */                               00030003
"AF NOAUTOREF QUIET"                                                    00040009
                                                                        00050000
/*"SHOW RSVS"*/                                                         00060000
                                                                        00070000
Say dlm                                                                 00080022
Say '  Verify Restart Mode'                                             00090024
Say dlm                                                                 00100022
                                                                        00110000
Call AOM$IPL 'START'                                                    00120017
                                                                        00130000
Say dlm                                                                 00140022
Say '  Setup Initialization and Housekeeping'                           00150024
Say dlm                                                                 00160022
                                                                        00170000
Call AOM$SYS 'START'                                                    00170130
Call AOM$RSV 'START'  /* must be first */                               00171028
Call AOM$SYSV 'START'                                                   00180017
Call AOM$AOM 'START'                                                    00190017
                                                                        00200000
If wordpos('NORSM', Option) = 0 Then Do                                 00201022
   Say dlm                                                              00210022
   Say '  Starting Resource Control Facility'                           00220024
   Say dlm                                                              00230022
                                                                        00240000
   RC = SHARVGET("SYSTEM","AOM.RCF.");                                  00250022
                                                                        00260022
   "TRAP DEL(AOM$RSM)"                                                  00270022
   "TRAP ADD(AOM$RSM) TOD(*) ENA LOG ACTION('EX AOM$RSM ''START''')"    00280022
   End                                                                  00290022
                                                                        00350022
                                                                        00390000
If wordpos('NOUSER', Option) = 0 Then Do                                00391017
   Say dlm                                                              00391122
   Say '  Starting User EXECs'                                          00391224
   Say dlm                                                              00391322
                                                                        00391422
   Call AOM$CMD                                                         00391521
/* "TRAP DELETE(AOM$CMDõ*)"                                             00391621
   "TRAP ADD(AOM$CMDõ) TOD(*) ENA ACT('EX AOM$CMD')"*/                  00392021
   End                                                                  00401017
                                                                        00410000
Say dlm                                                                 00420025
Say '  The Initialization Procedure for '                               00430024
Say '  AO/MVS has ended..........'                                      00440024
Say dlm                                                                 00450025
                                                                        00460000
AOM.Startup.Phase = 99                                                  00480001
RC = SHARVPUT("SYSTEM", "AOM.Startup.Phase")                            00490017
                                                                        00500001
Exit(0);                                                                00510017
                                                                        00520001
/*%INCLUDE AO$ERROR */                                                  00530001
