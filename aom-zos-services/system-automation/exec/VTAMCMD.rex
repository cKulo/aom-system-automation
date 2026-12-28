Under Construction !!!!!                                                00001000
                                                                        00002000
/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*                                                                      00021100
<help>                                                                  00021200
                                                                        00021300
                                                                        00025000
                                                                        00025100
 mfg Kulovits/ITSOC                                                     00025201
                                                                        00025300
V NET,ACT,ID=APPLT4                                                     00025400
IST097I VARY ACCEPTED                                                   00025500
IST093I APPLT4 ACTIVE                                                   00025600
                                                                        00025700
V NET,ACT,ID=ASDFGHJ                                                    00025800
IST097I VARY ACCEPTED                                                   00025900
IST116I MEMBER ASDFGHJ NOT FOUND ON VTAM DEFINITION LIBRARY             00026000
IST061I VARY ACT FOR ASDFGHJ FAILED - NODE UNKNOWN TO VTAM              00026100
</help>                                                                 00026200
                                                                        00026300
/*%INCLUDE AO$EXC */                                                    00026400
/*%INCLUDE AO$TRACE */                                                  00026500
/*%INCLUDE AO$ARG */                                                    00026600
                                                                        00026700
Parse Upper Var Arg arg1 arg2 node .                                    00026800
                                                                        00026900
If arg2 = '.' Then arg2 = ''                                            00027000
activity = space(arg1 arg2)                                             00027100
                                                                        00027200
Select                                                                  00027300
   When activity = 'START' Then Do                                      00027400
      "OPER 'V NET,ACT,ID="node"'"                                      00027500
      End                                                               00027600
                                                                        00027700
   When activity = 'STOP' Then Do                                       00027800
      "OPER 'V NET,INACT,ID="node"'"                                    00027900
      End                                                               00028000
                                                                        00028100
   When activity = 'STOP I' Then Do                                     00028200
      "OPER 'V NET,INACT,I,ID="node"'"                                  00028300
      End                                                               00028400
                                                                        00028500
   When activity = 'STOP F' Then Do                                     00028600
      "OPER 'V NET,INACT,F,ID="node"'"                                  00028700
      End                                                               00028800
                                                                        00028900
   Otherwise                                                            00029000
/*%INCLUDE AO$EVENT */                                                  00029100
   End                                                                  00029200
Return                                                                  00029300
                                                                        00029400
/*%INCLUDE AO$ERROR */                                                  00029500
                                                                        00030000
