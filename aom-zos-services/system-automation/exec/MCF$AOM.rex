/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.12  2009.07.06   11:00:25.299429 */             00030111
/*                                                                      00031000
                                                                        00032000
   Build Traps for group AUTOMATE.                                      00033000
                                                                        00034000
*/                                                                      00035000
                                                                        00036000
GrpName   = "AUTOMATE"                                                  00036100
GrpStart  = "00:00:00"                                                  00036200
GrpStop   = "24:00:00"                                                  00036300
GrpSystem = "*"                                                         00036400
                                                                        00036500
/*%INCLUDE AO$MCFB */                                                   00036600
                                                                        00036700
Globals = "JOBNAME(*)"                                                  00036800
                                                                        00036900
/* šAOP0000 KOGDFACT entered */                                         00037105
"TRAP ADD("TrapId()")",                                                 00037500
"WTO('šAOP0000 KOGDFACT *')",                                           00037605
   Globals,                                                             00037700
  "SUP ENA NORETAIN NOLOG AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID)"       00037801
                                                                        00037900
/* šAOP0501 Logon to NAME(MAT05127) APPLID(OVIAO) complete  */          00038005
"TRAP ADD("TrapId()")",                                                 00038105
"WTO('šAOP0501 *')",                                                    00038205
   Globals,                                                             00038305
  "SUP ENA NORETAIN NOLOG AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID)"       00038405
                                                                        00038505
/* šAOP0502 MAT05127 Environment available for processing   */          00039000
"TRAP ADD("TrapId()")",                                                 00050000
"WTO('šAOP0502 *')",                                                    00060000
   Globals,                                                             00070000
  "SUP ENA NORETAIN NOLOG AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID)"       00080001
                                                                        00090000
/* šAOP0505 NAME(MAT05127) APPLID(OVIAO) logoff complete    */          00120000
"TRAP ADD("TrapId()")",                                                 00130000
"WTO('šAOP0505 *')",                                                    00140000
   Globals,                                                             00150000
  "SUP ENA NORETAIN NOLOG AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID)"       00160001
                                                                        00161000
/* šAOP0651 DASD MESSAGE LOG NOW RECORDING ON - AOM.SY2.RKOGMS02 */     00162602
"TRAP ADD("TrapId()")",                                                 00162702
"WTO('šAOP0651 *')",                                                    00162802
   Globals,                                                             00162902
  "SUP ENA NORETAIN NOLOG AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID)"       00163002
                                                                        00163102
/* šAOP0652 DASD MESSAGE LOG RECORDING ENDED ON - AOM.SY2.RKOGMS01 */   00163202
"TRAP ADD("TrapId()")",                                                 00163302
"WTO('šAOP0652 *')",                                                    00163402
   Globals,                                                             00163502
  "SUP ENA NORETAIN NOLOG AOTRAP ASID(&AOTASKAS) SYSID(&AOSYSID)"       00163602
                                                                        00163702
/* šAOP3735 HOSTNAME(10.4.2.1) PORTNUMBER(2087) HAS BEEN                00163802
   DISCONNECTED */                                                      00163902
"TRAP ADD("TrapId()")",                                                 00164002
"WTO('šAOP3735 *')",                                                    00164102
   Globals,                                                             00164202
  "SUP ENA NORETAIN NOLOG AOTRAP NOHCOPY",                              00164311
  "ASID(&AOTASKAS) SYSID(&AOSYSID)"                                     00164411
                                                                        00164502
/* šAOP3749 PARTNER 127.0.0.1:03447 HAS BEEN DISCONNECTED */            00164602
"TRAP ADD("TrapId()")",                                                 00164702
"WTO('šAOP3749 *')",                                                    00164802
   Globals,                                                             00164902
  "SUP ENA NORETAIN NOLOG AOTRAP NOHCOPY"                               00165011
                                                                        00165102
/* šAOP3788 */                                                          00165208
"TRAP ADD("TrapId()")",                                                 00165308
"WTO('šAOP3788 *')",                                                    00165408
   Globals,                                                             00165508
  "SUP ENA NORETAIN NOLOG AOTRAP NOHCOPY"                               00165609
                                                                        00165708
/* šAOP3789 */                                                          00165809
"TRAP ADD("TrapId()")",                                                 00165909
"WTO('šAOP3789 *')",                                                    00166009
   Globals,                                                             00166109
  "SUP ENA NORETAIN NOLOG AOTRAP NOHCOPY"                               00166209
                                                                        00166309
/* šAOP3839 */                                                          00166410
"TRAP ADD("TrapId()")",                                                 00166710
"WTO('šAOP3839 *')",                                                    00166810
   Globals,                                                             00166910
  "SUP ENA NORETAIN NOLOG AOTRAP NOHCOPY"                               00167010
                                                                        00167110
/* IEF196I šAOP* */                                                     00167210
"TRAP ADD("TrapId()")",                                                 00167310
"WTO('IEF196I šAOP*')",                                                 00167410
   Globals,                                                             00167510
  "SUP ENA NORETAIN NOLOG AOTRAP NOHCOPY"                               00167610
                                                                        00167710
"TRAP ADD("TrapId()")",                                                 00167810
"WTO('EJES510 *-/AOM COMM *')",                                         00167910
   Globals,                                                             00168010
  "SUP ENA NORETAIN NOLOG AOTRAP NOHCOPY"                               00168110
                                                                        00168210
"TRAP ADD("TrapId()")",                                                 00168310
"WTO('AOM COMM *')",                                                    00168410
   Globals,                                                             00168510
  "SUP ENA NORETAIN NOLOG AOTRAP NOHCOPY"                               00168610
                                                                        00168710
/* AOMAA Traps */                                                       00168810
                                                                        00168910
                                                                        00169010
/* KDFV002I KDFSVTSR: DFSMFXIT FOUND */                                 00169110
"TRAP ADD("TrapId()")",                                                 00169210
"WTO('KDFV*')",                                                         00169310
   Globals,                                                             00169410
  "SUP ENA NORETAIN NOLOG"                                              00169510
                                                                        00169610
/* IEF196I šAOP0000 KOGDFACT entered                                    00169710
   šAOP0000 KOGDFACT entered         */                                 00169810
"TRAP ADD("TrapId()")",                                                 00169910
"WTO('IEF196I šAOP000 KOGDFACT entered*')",                             00170010
   Globals,                                                             00170110
  "SUP ENA NORETAIN NOLOG"                                              00170210
"TRAP ADD("TrapId()")",                                                 00170310
"WTO('šAOP000 KOGDFACT entered*')",                                     00170410
   Globals,                                                             00170510
  "SUP ENA NORETAIN NOLOG"                                              00170610
                                                                        00170710
                                                                        00170810
/* AOMPOVI Traps */                                                     00170910
                                                                        00171010
                                                                        00171110
/* OBV135: VTM1 USER AOMB     LOGGING ON TO OVIAO */                    00171210
"TRAP ADD("TrapId()")",                                                 00171310
"WTO('OBV135: *')",                                                     00171410
   Globals,                                                             00171510
  "SUP ENA NORETAIN NOLOG"                                              00171610
                                                                        00172010
/*%INCLUDE AO$MCFE */                                                   00180009
