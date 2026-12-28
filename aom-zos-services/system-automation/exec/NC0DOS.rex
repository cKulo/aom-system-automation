/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*                                                                      00021100
<help>                                                                  00021200
</help>                                                                 00021300
                                                                        00021400
d nc0dos                                                                00021500
IST097I  DISPLAY  ACCEPTED                                              00021600
IST075I  NAME = NC0DOS           , TYPE = PU T4/5                       00021700
IST486I  STATUS= ACTIV     , DESIRED STATE= ACTIV                       00021800
IST247I  LOAD/DUMP PROCEDURE STATUS = RESET                             00021900
IST1656I  VTAMTOPO = REPORT  , NODE REPORTED - YES                      00022000
IST484I  SUBAREA =         13 GATEWAY CONTROL SHARED                    00022100
IST391I  ADJ LINK STATION = 0914-S  , LINE = 0914-L  , NODE = ISTPUS    00022200
IST654I  I/O TRACE = OFF, BUFFER TRACE = OFF                            00022300
IST1500I  STATE TRACE = OFF                                             00022400
IST077I  SIO = 48997 CUA = 0914                                         00022500
IST675I  VR =  0, TP =  2                                               00022600
IST314I  END                                                            00022700
*/                                                                      00022800
                                                                        00022900
/*%INCLUDE AO$EXC */                                                    00023000
/*%INCLUDE AO$TRACE */                                                  00023100
/*%INCLUDE AO$ARG */                                                    00023200
                                                                        00023300
Parse Upper Var Arg arg1 arg2 .                                         00023400
                                                                        00023500
If arg2 = '.' Then arg2 = ''                                            00023600
activity = space(arg1 arg2)                                             00023700
                                                                        00023800
Call SYSVGET 'AOSYSID'                                                  00024000
Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT'                               00024100
                                                                        00024200
                                                                        00024300
If AOTTYPE = 'WTO' Then Do                                              00024400
                                                                        00024500
   If GLBVGET('AOREPID') Then Parse Var AOTEXT . msgid .                00024700
                         Else Parse Var AOTEXT msgid .                  00024800
   Select                                                               00024900
      When msgid = '.......' Then Call me                               00025000
      Otherwise                                                         00026200
      End                                                               00026300
   End                                                                  00026400
                                                                        00026500
                                                                        00026600
If AOTTYPE = 'CMD',                                                     00026700
 ! AOTTYPE = 'TOD' Then Do                                              00026800
   Select                                                               00026900
                                                                        00027000
      When activity = 'START' Then Do                                   00027100
         "OPER 'V NET,ACT,ID=NC0DOS,U=914'"                             00027200
         End                                                            00027300
                                                                        00027400
      When activity = 'STOP' Then Do                                    00038700
         "OPER 'V NET,INACT,ID=NC0DOS,I'"                               00038800
         End                                                            00038900
                                                                        00042800
      When activity = 'STOP SUCCESS' Then Do                            00044100
         "TRAP DEL("Src.TrapId"*)"                                      00044200
         End                                                            00044300
                                                                        00044400
      Otherwise                                                         00044500
/*%INCLUDE AO$EVENT */                                                  00044600
      End                                                               00044700
   End                                                                  00044800
Return                                                                  00044900
                                                                        00045000
                                                                        00046200
/*%INCLUDE AO$ERROR */                                                  00360000
