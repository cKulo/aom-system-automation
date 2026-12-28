/* REXX */                                                              00010000
CVTPRODN: Procedure; Return storage(X2X(CVTFIX(),'D8'),8)               00020000
PSA:      Procedure; Return '00'                                        00030000
CVT:      Procedure; Return c2x(storage(X2X(PSA(),  '10'),4))           00040000
CVTFIX:   Procedure; Return X2XD(CVT(), '100')                          00050000
X2X:      Procedure; Return d2x(x2d(arg(1))+x2d(arg(2)))                00060000
X2XD:     Procedure; Return d2x(x2d(arg(1))-x2d(arg(2)))                00070000
