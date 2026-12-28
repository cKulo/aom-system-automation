/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031002
                                                                        00031102
   Stop a FSA                                                           00031202
                                                                        00031302
     1. *VARY,fsa-name,OFF                                              00032002
        *CANCEL,fsa-name                                                00033002
                                                                        00033102
     2. F fss-name,FORCE,fsa-name                                       00033204
     3. *FAIL,fsa-name                                                  00033302
                                                                        00033402
   Stop a FSS                                                           00034002
                                                                        00035002
     1. C fss-name                                                      00036002
     3. FORCE fss-name                                                  00037002
                                                                        00040000
*/                                                                      00041002
/*%INCLUDE AO$EXC */                                                    00050000
/*%INCLUDE AO$TRACE */                                                  00060000
/*%INCLUDE AO$ARG */                                                    00070000
                                                                        00080000
Parse Upper Var Arg arg1 arg2 .                                         00090000
                                                                        00100000
If arg2 = '.' Then arg2 = ''                                            00110000
activity = space(arg1 arg2)                                             00120000
                                                                        00130000
Parse Value RXJES3CP(),                                                 00140000
       With lcrc,                                                       00150000
            gcrc                                                        00160000
                                                                        00161000
Select                                                                  00165000
   When activity = 'START' Then Do                                      00340000
      "OPER '"gcrc"V,IPPRT1,ON'"                                        00350001
      "OPER '"gcrc"X,WTR,OUT=IPPRT1'"                                   00351001
                                                                        00352001
      "OPER '"gcrc"V,IPPRT2,ON'"                                        00353001
      "OPER '"gcrc"X,WTR,OUT=IPPRT2'"                                   00360000
                                                                        00361001
      "OPER '"gcrc"V,IPPRT3,ON'"                                        00362001
      "OPER '"gcrc"X,WTR,OUT=IPPRT3'"                                   00370000
      End                                                               00760000
                                                                        01190000
   When activity = 'STOP' Then Do                                       01200000
      "OPER '"gcrc"V,IPPRT1,OFF'"                                       01220001
      "OPER '"gcrc"C,IPPRT1'"                                           01350000
                                                                        01351001
      "OPER '"gcrc"V,IPPRT2,OFF'"                                       01352001
      "OPER '"gcrc"C,IPPRT2'"                                           01360000
                                                                        01360101
      "OPER '"gcrc"V,IPPRT3,OFF'"                                       01360201
      "OPER '"gcrc"C,IPPRT3'"                                           01361000
      End                                                               01370000
                                                                        01470000
   Otherwise                                                            01480000
/*%INCLUDE AO$EVENT */                                                  01490003
   End                                                                  01500000
Return                                                                  01520000
                                                                        01530000
                                                                        01540000
/*%INCLUDE AO$ERROR */                                                  03286300
                                                                        03286400
