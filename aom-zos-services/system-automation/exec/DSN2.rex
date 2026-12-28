/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
                                                                        00004000
/*                                                                      00004100
DSN2001I CICS UR INDOUBT RESOLUTION IS INCOMPLETE FOR ssid              00004200
DSN2002I csect-name DSN2CTxx MODULE NOT FOUND                           00004300
DSN2003I THE ATTACHMENT FACILITY IS ALREADY ACTIVE                      00004400
DSN2004I THE PLAN NAME IS NOT FOUND IN THE RCT                          00004500
DSN2005I THE TRANSACTION NAME IS NOT FOUND IN THE RCT                   00004600
DSN2006I THE dest DESTINATION ID IS INVALID                             00004700
DSN2007I THE COMMAND VERB IS MISSING OR INVALID                         00004800
DSN2008I KEYWORD IS MISSING OR INVALID                                  00004900
DSN2009I THE VALUE IN THE COMMAND IS INVALID                            00005000
DSN2011I tran TRANSACTION ABENDED BECAUSE THREADS ARE UNAVAILABLE       00005100
DSN2012I THE ATTACHMENT FACILITY STOP QUIESCE IS PROCEEDING             00005200
DSN2013I DISPLAY REPORT FOLLOWS                                         00005300
DSN2014I STATISTICS REPORT FOR rct-name FOLLOWS                         00005400
DSN2015E csect THE ATTACHMENT FACILITY FOR name IS IN STANDBY           00005500
DSN2016I csect-name THE CONNECTION OF CICS WITH name FAILED, 'reason-cd'00005600
DSN2017I ATTACHMENT OF A THREAD SUBTASK FAILED                          00005700
DSN2018I name IS NOT ACTIVE                                             00005800
DSN2019I THE MODIFY COMMAND IS COMPLETE                                 00005900
DSN2020I THE DISPLAY COMMAND IS COMPLETE                                00006000
DSN2021I THE DISCONNECT COMMAND IS COMPLETE                             00006100
DSN2022I THE ATTACHMENT FACILITY STOP FORCE IS PROCEEDING               00006200
DSN2023I THE ATTACHMENT FACILITY HAS CONNECTED TO name USING rct-name   00006300
DSN2024I dest CANNOT BE LOCATED IN THE DCT                              00006400
DSN2025I THE ATTACHMENT FACILITY IS INACTIVE                            00006500
DSN2026I DSN2STOP FAILED TO DISABLE THE name RMI EXIT                   00006600
DSN2027I SHUTDOWN IS IN PROGRESS. transaction COMMANDS MAY NOT BE ENTERE00006700
DSN2028I USER IS NOT AUTHORIZED FOR transaction COMMANDS                00006800
DSN2029I transaction COMMAND FAILED, REASON CODE rc                     00006900
DSN2030E AN ERROR HAS OCCURRED WRITING TO THE TRANSIENT DATA OUTPUT     00007000
       DESTINATION destination                                          00007100
DSN2031I THE COMMAND IS INVALID. THE ATTACHMENT FACILITY IS INACTIVE    00007200
DSN2032I transaction COMMAND ALTERNATE DESTINATION OUTPUT COMPLETE      00007300
DSN2033I TERMINAL termid IS NOT SUPPORTED BY BMS OR IS INVALID          00007400
DSN2034I INDOUBT RESOLUTION FOR ur-id IS INCORRECT                      00007500
DSN2035I INDOUBT RESOLUTION  FOR ur-id IS INCOMPLETE                    00007600
DSN2036I INDOUBT RESOLUTION  FOR ur-id IS INCONSISTENT                  00007700
DSN2037A subsystem IS NOT ACTIVE transaction IS WAITING                 00007800
DSN2038I THE COMMAND IS INVALID WHILE WAITING FOR subsystem name        00007900
DSN2039I THE ERROR DESTINATIONS ARE:                                    00008000
       d1 d2 d3                                                         00008100
DSN2040I MODULE name COULD NOT BE FOUND                                 00008200
DSN2041I NO ACTIVE THREADS                                              00008300
DSN2042I CONNECTION NOT AUTHORIZED TO name                              00008400
DSN2043I DSN2STOP ENCOUNTERED ERROR, RECOVERY ROUTINE started/completed 00008500
DSN2044I DSNCRCT ENTRY HAS BEEN CORRUPTED OR OVERLAID                   00008600
DSN2045I RESOURCE MANAGER rmi-name IS UNKNOWN TO CICS ATTACH FACILITY   00008700
DSN2046I RCT RELEASE LEVEL nnnn IS INCONSISTENT WITH CICS ATTACH RELEASE00008800
       LEVEL mmmm                                                       00008900
DSN2047I TWA SIZE IS TOO SMALL FOR TRANSID tran                         00009000
DSN2048I UNABLE TO INTERPRET SQL CALL WHILE FORMATTING AN EDF DISPLAY TR00009100
       tran TASK task                                                   00009200
DSN2049E csect-name RECOVER INDOUBT FOR urid FAILED WITH reason-code    00009300
DSN2052I INSUFFICIENT STORAGE AVAILABLE TO START ATTACHMENT FACILITY    00009400
DSN2053I INSUFFICIENT TWASIZE FOR DSN2COM1.  REQUIREMENT IS twasize     00009500
DSN2054I DYNAMIC PLAN PROGRAM LINK FAILED FOR TRANSACTION 'transaction'.00009600
       EIBRESP WAS 'eibresp'.                                           00009700
DSN2055I SINGLE PHASE COMMIT FAILED FOR TRANSACTION 'transaction'.      00009800
       EIBTASKN WAS 'task number'.                                      00009900
DSN2056I csect-name CICS RELEASE release IS DOWN LEVEL FOR THIS ATTACHME00010000
       FACILITY                                                         00010100
DSN2059I csect-name CICS ATTACHMENT FACILITY MISMATCH WITH RESOURCE     00010200
       CONTROL TABLE rct-name                                           00010300
DSN2060I csect-name INITPARM IS IGNORED BECAUSE FORMAT IS INVALID.      00010400
DSN2061I csect-name INITPARM IS INVALID.  ATTACHMENT FACILITY NOT STARTE00010500
DSN2063I  csect-name NOT AUTHORIZED TO START TRANSACTION transaction.   00010600
       ATTACHMENT FACILITY NOT STARTED                                  00010700
DSN2064I csect-name transaction ABENDED.  ATTACHMENT FACILITY IS        00010800
       TERMINATING.                                                     00010900
DSN2065I csect-name INVALID LENGTH.  DATA NOT DISPLAYABLE.              00011000
DSN2070I  csect ROLLBACK FAILED FOR TRANSACTION transaction EIBRESP2 =  00011100
       X'eibresp2'                                                      00011200
DSN2700I DSN2SAMG message-id HAS BEEN ISSUED                            00011300
DSN2901I UNRECOVERABLE IOERROR IN PROGRAM DSN2COM1. THE ATTACHMENT      00011400
       FACILITY WILL SHUTDOWN.                                          00011500
                                                                        00011600
                                                                        00011700
>>--DSNC STRT--+--------------+--+---------+----><                      00011800
               !- rct-suffix -!  !- ,ssid -!                            00011900
*/                                                                      00012000
                                                                        00012100
/*%INCLUDE AO$EXC */                                                    00012200
/*%INCLUDE AO$TRACE */                                                  00012300
/*%INCLUDE AO$ARG */                                                    00012400
                                                                        00012500
Parse Upper Var Arg arg1 arg2 .                                         00012600
                                                                        00012700
If arg2 = '.' Then arg2 = ''                                            00012800
activity = space(arg1 arg2)                                             00013000
                                                                        00020000
Return                                                                  00751000
                                                                        00752000
/*%INCLUDE AO$ERROR */                                                  00753000
