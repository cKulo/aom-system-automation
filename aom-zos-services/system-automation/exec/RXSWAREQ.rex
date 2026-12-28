/* Rexx                                                                 00010000
                                                                        00020000
   MODULE NAME = SWAREQ                                                 00030000
                                                                        00040000
   DESCRIPTIVE NAME = Convert an SVA to a 31-bit address                00050000
                                                                        00060000
   STATUS = R200                                                        00070000
                                                                        00080000
   FUNCTION = The SWAREQ function simulates the SWAREQ macro to         00090000
              convert an SWA Virtual Address (SVA) to a full 31-bit     00100000
              address which can be used to access SWA control blocks    00110000
              in the SWA=ABOVE environment.  The input is a 3-byte      00120000
              SVA; the output value is a 10-digit decimal number.       00130000
                                                                        00140000
   AUTHOR   =  Gilbert Saint-flour <gsf@ibm.net>                        00150000
                                                                        00160000
   DEPENDENCIES = TSO/E V2                                              00170000
                                                                        00180000
   SYNTAX   =  SWAREQ(sva)                                              00190000
                                                                        00200000
               sva must contain a 3-byte SVA.                           00210000
                                                                        00220000
   Sample Invocation:                                                   00230000
                                                                        00240000
      NUMERIC DIGITS 10                                                 00250000
      tcb = C2D(STORAGE(21C,4))            TCB          PSATOLD         00260000
      tiot= C2D(STORAGE(D2X(tcb+12),4))    TIOT         TCBTIO          00270000
      sva = STORAGE(D2X(tiot+36),3)        First JFCB   TIOEJFCB        00280000
      jfcb=SWAREQ(sva)                convert SVA to 31-bit addr        00290000
      dsn=STORAGE(D2X(jfcb),44)            dsname       JFCBDSNM        00300000
      vol=STORAGE(D2X(jfcb+118),6)         volser       JFCBVOLS        00310000
      SAY 'sva='C2X(sva) 'jfcb='D2X(jfcb) 'dsn='dsn 'vol='vol           00320000
                                                                        00330000
*/                                                                      00340000
  If right(c2x(arg(1)),1) ^= 'F' Then       /* SWA=BELOW ?          */  00350000
    Return c2d(arg(1))+16                   /* yes, Return sva+16   */  00360000
  Numeric DIGITS 10                         /* allow up to 7FFFFFFF */  00370000
  sva = c2d(arg(1))                          /* convert to decimal   */ 00380000
  tcb = c2d(storage(21C,4))                 /* TCB         PSATOLD  */  00390000
  jscb = c2d(storage(d2x(tcb+180),4))       /* JSCB        TCBJSCB  */  00400000
  qmpl = c2d(storage(d2x(jscb+244),4))      /* QMPL        JSCBQMPI */  00410000
  qmat = c2d(storage(d2x(qmpl+24),4))       /* QMAT        QMADD    */  00420000
    Do While sva > 65536                                                00430000
      qmat = c2d(storage(d2x(qmat+12),4)) /* next QMAT     QMAT+12  */  00440000
      sva = sva-65536                       /* 010006F -> 000006F   */  00450000
    End                                                                 00460000
  Return c2d(storage(d2x(qmat+sva+1),4))+16                             00470000
