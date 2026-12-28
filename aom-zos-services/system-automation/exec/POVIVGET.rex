/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.12  2005.03.10   13:34:22.536080 */             00003112
/*                                                                      00004000
                                                                        00005000
   POVIVGET:                                                            00006000
                                                                        00006100
   Query CL/Engine Variables                                            00007000
                                                                        00007100
   Input:                                                               00008000
     argstring contains:                                                00008100
        variable_name                                                   00008200
              or                                                        00008300
        STATUS appl_name                                                00008400
                                                                        00008500
   Output:                                                              00008600
     Value of variable_name                                             00008706
                                                                        00009000
*/                                                                      00010000
                                                                        00010100
/*%INCLUDE AO$TRACE */                                                  00010200
                                                                        00010300
                                                                        00016000
Parse Arg VarName                                                       00017006
                                                                        00018000
If VarName = '' Then Do                                                 00019006
   Say '++ POVIVGET: Variable Name is a required parameter'             00020010
   Return 16                                                            00030006
   End                                                                  00040006
                                                                        00050000
If word(VarName,1) = 'STATUS' Then Do                                   00170012
   If word(VarName,2) <> '' Then POVIENV = word(VarName,2)              00171012
                            Else Call 'GLBVGET' 'POVIENV'               00171112
   PoviCmd = 'STATUS'                                                   00180001
   VarName = POVIENV                                                    00190012
   End                                                                  00200006
Else PoviCmd = 'SEE'                                                    00201007
                                                                        00210000
Call 'SYSVGET'('AOPOVITG')                                              00211006
AOPOVITG""PoviCmd VarName                                               00212006
Call 'GLBVGET'('LINE1')                                                 00240006
'... 'AOPOVITG!!PoviCMD' end ...'                                       00250011
                                                                        00260000
Return Line1                                                            00270008
