/* Rexx */                                                              00111001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00112001
/*%Copyright All Rights Reserved.  */                                   00113001
                                                                        00114001
/*                                                                      00114101
Name      - IPLINFO                                                     00114301
                                                                        00114401
Sample    - EXEC IPLINFO                                                00114501
                                                                        00114601
Function  - Get the current IPL date/time and compare                   00114701
            them with the previous IPL date/time to see                 00114801
            if this start up is a new IPL or a restart                  00114901
            of AF/OPERATOR.                                             00115001
*/                                                                      00115101
/*%INCLUDE AO$EXC */                                                    00116001
/*%INCLUDE AO$TRACE */                                                  00116103
/*%INCLUDE AO$ARG */                                                    00117001
                                                                        00118002
parse upper var arg arg1 arg2 .                                         00119001
                                                                        00119101
if arg2 = '.' then arg2 = ''                                            00119201
activity = space(arg1 arg2)                                             00119301
                                                                        00119401
AOM.IPL.Info = ''                                                       00119704
rc = SHARVGET("SYSTEM","AOM.IPL.")                                      00150004
/*                                                                      00151002
   AOM.IPL.Info "1999024 14:48:37"                                      00151109
   AOM.IPL.Date "1999024"                                               00152109
   AOM.IPL.Time "14:48:37"                                              00152209
*/                                                                      00160002
CVT      = C2d(Storage(10,4))                /* point to CVT         */ 00170009
SMCA     = Storage(D2x(CVT + 196),4)         /* point to SMCA        */ 00171009
SMCA     = Bitand(SMCA,'7FFFFFFF'x)          /* zero high order bit  */ 00172009
SMCA     = C2d(SMCA)                         /* convert to decimal   */ 00173009
ipltime  = C2d(Storage(D2x(SMCA + 336),4))   /* IPL Time - binary    */ 00174009
ipldate  = C2x(Storage(D2x(SMCA + 340),4))   /* IPL Date - 0CYYDDDF  */ 00175009
ipldate  = Left(ipldate,7) + 1900000         /* CCYYDDD              */ 00176009
ipltime  = ipltime / 100                     /* remove hundreths     */ 00177009
HH       = ipltime % 3600                    /* IPL hour             */ 00178009
MM       = (ipltime - (3600 * HH)) % 60      /* IPL minute           */ 00179009
SS       = (ipltime - (3600 * HH)  - (60 * MM)) % 1  /* IPL seconds  */ 00179109
HH       = Right(HH,2,'0')                   /* ensure 2 digit HH    */ 00179209
MM       = Right(MM,2,'0')                   /* ensure 2 digit MM    */ 00179309
SS       = Right(SS,2,'0')                   /* ensure 2 digit SS    */ 00179409
ipltime  = HH':'MM':'SS                      /* time in HH:MM format */ 00179509
                                                                        00190009
iplinfo.current = ipldate ipltime                                       00251009
                                                                        00260000
if AOM.IPL.Info <> iplinfo.current then do                              00270004
   JESCT    = C2d(Storage(D2x(CVT + 296),4))  /* point to JESCT       */00270209
   RESUCB   = C2d(Storage(D2x(JESCT + 4),4))  /* point to SYSRES UCB  */00271009
   IPLVOL   = Storage(D2x(RESUCB + 28),6)     /* point to IPL volume  */00272009
   CVTSYSAD = C2d(Storage(D2x(CVT + 48),4))   /* point to UCB address */00276009
   IPLADDR  = Storage(D2x(CVTSYSAD + 4),2)    /* point to IPL UCB     */00277009
   IPLADDR  = C2x(IPLADDR)                    /* convert to EBCDIC    */00278009
   ECVT     = C2d(Storage(D2x(CVT + 140),4))  /* point to CVTECVT     */00279109
   ECVTSPLX = Storage(D2x(ECVT+8),8)          /* point to SYSPLEX name*/00279209
   ECVTLOAD = Storage(D2x(ECVT+160),8)        /* point to LOAD PARM   */00279309
   IPLPARM  = Strip(ECVTLOAD,'T')             /* del trailing blanks  */00279409
                                                                        00279509
   AOM.IPL.Info = iplinfo.current                                       00280004
   AOM.IPL.Date = ipldate                                               00280204
   AOM.IPL.Time = ipltime                                               00280304
   AOM.IPL.Volume = iplvol                                              00280409
   AOM.IPL.Address = ipladdr                                            00280509
   AOM.IPL.Parm = iplparm                                               00280609
   AOM.IPL.Sysplex = ecvtsplx                                           00280709
                                                                        00280809
   rc = SHARVPUT("SYSTEM","AOM.IPL.","CKPT")                            00281004
   rcode = 4                                                            00300000
   end                                                                  00310000
else rcode = 0                                                          00320000
                                                                        00330000
return rcode                                                            00340000
                                                                        00350000
/*%INCLUDE AO$ERROR */                                                  00361001
                                                                        00362001
