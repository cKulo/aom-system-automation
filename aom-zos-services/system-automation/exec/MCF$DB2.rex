/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
                                                                        00032000
   Build Traps for group DB2                                            00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "DB2"                                                       00037000
GrpStart  = "00:00:00"                                                  00038000
GrpStop   = "24:00:00"                                                  00038100
GrpSystem = "*"                                                         00038200
                                                                        00038300
/*%INCLUDE AO$MCFB */                                                   00038400
                                                                        00038500
Globals = "JOBTYPE(STC)"                                                00038600
                                                                        00038700
/*                                                                      00038800
   DSNI031I -DSNB DSNILKES - LOCK ESCALATION HAS                        00038900
   OCCURRED FOR                                                         00039000
     RESOURCE NAME = RASPEN.CPNINFO                                     00039100
     LOCK STATE =  S                                                    00039200
     PLAN NAME : PACKAGE NAME = NNPLPROD : N1U81                        00039300
     STATEMENT NUMBER = 001438                                          00039400
     CORRELATION-ID = N1LU501                                           00039500
     CONNECTION-ID = BATCH                                              00039600
     LUW-ID = ATAUA001.DSNB.B4D6EF2126BB                                00039700
     THREAD-INFO = CA7      :  *                 :  *               :  *00039800
*/                                                                      00039900
"TRAP ADD("TrapId()")",                                                 00040000
"WTO('DSNI031I *')",                                                    00040100
   Globals,                                                             00041000
  "SUP ENA NORETAIN NOLOG"                                              00050000
                                                                        00060000
                                                                        00070001
/* DSNL027I -DSNA SERVER DISTRIBUTED AGENT WITH                         00071003
              LUWID=GA01C810.L208.020115100738=59978                    00072003
              THREAD-INFO=Z03151B:V0091101:Z03151B:abt.exe              00073003
              RECEIVED ABEND=04E                                        00074003
              FOR REASON=00D3003B */                                    00075003
"TRAP ADD("TrapId()")",                                                 00075103
"WTO('DSNL027I *')",                                                    00075203
   Globals,                                                             00075303
  "SUP ENA NORETAIN NOLOG"                                              00075403
                                                                        00075503
/* DSNL028I -DSNA GA01C810.L208.020115100738=59978                      00076003
              ACCESSING DATA FOR                                        00078003
                LOCATION 10.1.200.16                                    00079003
                IPADDR 10.1.200.16 */                                   00079103
"TRAP ADD("TrapId()")",                                                 00080001
"WTO('DSNL028I *')",                                                    00090003
   Globals,                                                             00100001
  "SUP ENA NORETAIN NOLOG"                                              00110001
                                                                        00120001
/* DSNL030I -DSNA DSNLTSEC DDF PROCESSING FAILURE FOR                   00121003
            LUWID=GA01C0F9.G478.B7056F429E3B                            00122003
            AUTHID=b55583a, REASON=00F30085 */                          00123003
"TRAP ADD("TrapId()")",                                                 00124003
"WTO('DSNL030I *')",                                                    00125003
   Globals,                                                             00126003
  "SUP ENA NORETAIN NOLOG"                                              00127003
                                                                        00128003
/* DSNL511I -DSNB DSNLIENO TCP/IP CONVERSATION FAILED                   00130002
              TO LOCATION 10.1.195.154                                  00150002
              IPADDR=10.1.195.154 PORT=1187                             00151002
              SOCKET=READ RETURN CODE=1121 REASON CODE=00000000 */      00152002
"TRAP ADD("TrapId()")",                                                 00160002
"WTO('DSNL511I *')",                                                    00160102
   Globals,                                                             00160202
  "SUP ENA NORETAIN NOLOG"                                              00160302
                                                                        00160402
/* DSNJ001I -DSNB DSNJW307 CURRENT COPY 1 ACTIVE LOG                    00161006
   DATA SET IS DSNAME=DB2P.LOGCOPY1.DS02,                               00163006
   STARTRBA=0214E110C000,ENDRBA=0214F2A4BFFF */                         00163106
"TRAP ADD("TrapId()")",                                                 00163601
"WTO('DSNJ001I *')",                                                    00163706
   Globals,                                                             00163801
  "SUP ENA NORETAIN NOLOG"                                              00163901
                                                                        00164106
/* DSNJ002I -DSNA FULL ACTIVE LOG DATA SET                              00164206
            DSNAME=DB2.LOGCOPY1.DS01, STARTRBA=00CBA6B12000,            00164306
            ENDRBA=00CBAF2C5FFF */                                      00164406
"TRAP ADD("TrapId()")",                                                 00164506
"WTO('DSNJ002I *')",                                                    00164606
   Globals,                                                             00164706
  "SUP ENA NORETAIN NOLOG"                                              00164806
                                                                        00164906
/* DSNJ003I -DSNA DSNJOFF3 FULL ARCHIVE LOG VOLUME                      00165006
   DSNAME=DB2.ARCHLOG1.A0006309, STARTRBA=00CBA6B12000,                 00165106
   ENDRBA=00CBAF2C5FFF, STARTTIME=B7046B6E9BF8, ENDTIME=B7056F442E8A,   00165206
   UNIT=SYSDA, COPY1VOL=DB2LA2, VOLSPAN=00, CATLG=YES */                00165306
"TRAP ADD("TrapId()")",                                                 00165406
"WTO('DSNJ003I *')",                                                    00165506
   Globals,                                                             00165606
  "SUP ENA NORETAIN NOLOG"                                              00165706
                                                                        00165806
/* DSNR035I -R3Y1 DSNRPBCW WARNING - UNCOMMITTED UR 033                 00165906
   AFTER 1 CHECKPOINTS -                                                00166006
             CORRELATION NAME = 010008100031                            00166106
             CONNECTION ID  = RRSAF                                     00166206
             LUWID = ATAUA001.R3Y1.B7059A23954D = 16020                 00166306
             PLAN NAME = FOMEP46D                                       00166406
             AUTHID = R3Y1ICLI                                          00166506
             END USER ID = 18931C00000000BB                             00166606
             TRANSACTION NAME = s0042592                                00166706
             WORKSTATION NAME = 1 00000 0000002196 */                   00166806
"TRAP ADD("TrapId()")",                                                 00166906
"WTO('DSNR035I *')",                                                    00167006
   Globals,                                                             00167106
  "SUP ENA NORETAIN NOLOG"                                              00167206
                                                                        00167306
/* DSNT375I -DSNB PLAN=N1CIPROD WITH                                    00167406
           CORRELATION-ID=GT01N112                                      00167506
           CONNECTION-ID=CICSP3                                         00167606
           LUW-ID=ATAUA001.DSNB.B70A551F02A9=103990                     00167706
           THREAD-INFO=Z02061G:*:*:*                                    00167806
           IS DEADLOCKED WITH PLAN=N1CIPROD WITH                        00167906
           CORRELATION-ID=GT00N112                                      00168006
           CONNECTION-ID=CICSP3                                         00168106
           LUW-ID=ATAUA001.DSNB.B70A551F6C3F=103991                     00168206
           THREAD-INFO=Z00171V:*:*:*                                    00168306
           ON MEMBER DSNB */                                            00168406
"TRAP ADD("TrapId()")",                                                 00168506
"WTO('DSNT375I *')",                                                    00168606
   Globals,                                                             00168706
  "SUP ENA NORETAIN NOLOG"                                              00168806
                                                                        00168906
/* DSNT376I -DSNB PLAN=K0CIPROD WITH                                    00169006
           CORRELATION-ID=GT00K024                                      00169106
           CONNECTION-ID=CICSP2                                         00169206
           LUW-ID=ATAUA001.DSNB.B708FDCF7C01=39632                      00169306
           THREAD-INFO=Z09551B:*:*:*                                    00169406
           IS TIMED OUT. ONE HOLDER OF THE RESOURCE IS PLAN=K0CIPROD    00169506
   WITH                                                                 00169606
           CORRELATION-ID=GT00L406                                      00169706
           CONNECTION-ID=CICSP2                                         00169806
           LUW-ID=ATAUA001.DSNB.B708B9968F56=23138                      00169906
           THREAD-INFO=PCICS2:*:*:*                                     00170006
           ON MEMBER DSNB */                                            00170106
"TRAP ADD("TrapId()")",                                                 00170206
"WTO('DSNT376I *')",                                                    00170306
   Globals,                                                             00170406
  "SUP ENA NORETAIN NOLOG"                                              00170506
                                                                        00170606
/* DSNT501I -DSNB DSNILMCL RESOURCE UNAVAILABLE                         00170706
              CORRELATION-ID=GT00K024                                   00170806
              CONNECTION-ID=CICSP2                                      00170906
              LUW-ID=*                                                  00171006
              REASON 00C9008E                                           00171106
              TYPE 00000302                                             00171206
              NAME FISLEGA .DAILYOPS.X'000052' */                       00171306
                                                                        00171406
"TRAP ADD("TrapId()")",                                                 00171506
"WTO('DSNT501I *')",                                                    00171606
   Globals,                                                             00171706
  "SUP ENA NORETAIN NOLOG"                                              00171806
                                                                        00171906
/* DSN3201I -DSNA ABNORMAL EOT IN PROGRESS FOR                          00172006
   USER=B43653A CONNECTION-ID=BATCH CORRELATION-ID=N1I44268             00172106
   JOBNAME=N1I44268 TCB=009BC928 */                                     00172206
                                                                        00172306
"TRAP ADD("TrapId()")",                                                 00172406
"WTO('DSN3201I *')",                                                    00172506
   Globals,                                                             00172606
  "SUP ENA NORETAIN NOLOG"                                              00172706
                                                                        00173006
                                                                        00173107
                                                                        00174007
/* ASN1044I The Apply program will become inactive for 2 minutes and    00175007
   59 second */                                                         00175107
                                                                        00178007
"TRAP ADD("TrapId()")",                                                 00179007
"WTO('ASN1044I *')",                                                    00179107
   Globals,                                                             00179207
  "SUP NOHCOPY ENA NORETAIN NOLOG"                                      00179307
                                                                        00179407
/*%INCLUDE AO$MCFE */                                                   00180004
