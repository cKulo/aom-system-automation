/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
                                                                        00004000
/*%INCLUDE AO$EXC */                                                    00005000
/*%INCLUDE AO$TRACE */                                                  00006000
/*%INCLUDE AO$ARG */                                                    00007000
                                                                        00008000
hh=substr(time(),1,2)                                                   00008101
if hh = '00' then hh = '24'                                             00008203
hh=hh-1                                                                 00008301
mmss=substr(time(),3)                                                   00008401
call aom$afr 'SEND' 'AFR1' 'SETTIME' date('O') hh!!mmss                 00008601
return                                                                  00008702
                                                                        00011500
/*%INCLUDE AO$ERROR */                                                  00011600
                                                                        00011700
