/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
/*%Copyright Version 01.23  2004.08.12   11:45:30.997406 */             00031001
/*                                                                      00032001
                                                                        00033001
   RxGetPid                                                             00034001
                                                                        00035001
   Retrieves all Process Ids for a given ASID.                          00036001
                                                                        00039001
   Input:                                                               00040001
     arg1: Asid                                                         00050001
                                                                        00080001
   Output:                                                              00090001
     A list of Process Ids.                                             00100001
*/                                                                      00127001
trace'I'                                                                00128002
Parse Upper Arg Asid .                                                  00150001
                                                                        00160001
pids = ''                                                               00330001
                                                                        00340001
cmd = "'D OMVS,A='"Asid"'"                                              00341001
                                                                        00342001
RC = REDIRECT("line.", "*")                                             00343001
"OPER 'D OMVS,A="Asid"' RESP"                                           00344001
RC = REDIRECT("OFF")                                                    00345001
                                                                        00346000
Do i = 5 to line.0 by 2                                                 00347001
   Parse Var line.i . . lAsid pid .                                     00349101
   If Asid == lAsid Then pids = pids pid                                00349201
   End                                                                  00349301
pids = space(pids)                                                      00349401
                                                                        00790001
Return pids                                                             02050001
                                                                        02080001
