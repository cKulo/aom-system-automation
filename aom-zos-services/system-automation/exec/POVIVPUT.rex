/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.10  2005.03.11   09:36:26.925914 */             00003110
/*                                                                      00004000
                                                                        00005000
   POVIVPUT:                                                            00006000
                                                                        00006100
   Set CL/Engine Variables. If the name of the variable is found        00007009
   in a list of confidential classified name, the logging status        00007109
   is set to off.                                                       00007209
                                                                        00007309
   Confidential classified variable names:                              00007409
                                                                        00007509
      LOGON USER USERID UID PASSWORD PWD SUPPRESS                       00007609
                                                                        00007700
   Input:                                                               00008000
     arg1           Variable Name                                       00008109
     arg2           Variable Value                                      00008209
                                                                        00008400
   Return Codes:                                                        00008504
     0    If successful                                                 00008604
     8    If unsuccessful                                               00008704
                                                                        00009000
*/                                                                      00010000
                                                                        00010100
/*%INCLUDE AO$TRACE */                                                  00010200
                                                                        00010300
                                                                        00010400
Parse Arg  VarName , VarValue                                           00014004
                                                                        00014100
If VarValue = '' Then Parse Var VarName VarName VarValue                00015004
Upper VarName                                                           00016004
                                                                        00017000
If VarName = '' Then Do                                                 00018004
   Say '++POVIVPUT:  Variable Name is a required parameter'             00019005
   Return 8                                                             00020004
   End                                                                  00030004
                                                                        00040000
Confidential = 'LOGON USER USERID UID PASSWORD PWD SUPPRESS'            00041008
                                                                        00050006
Call 'SYSVGET'('AOPOVITG')                                              00170004
oLOG = log('ACTIVE')                                                    00170106
"'"AOPOVITG""SET VarName"'"                                             00171000
If oLOG = 'ON' Then Do                                                  00174010
   If wordpos(VarName, Confidential) > 0 Then cLOG = log('OFF')         00174110
   End                                                                  00174210
Else cLOG = oLOG                                                        00174310
"'"VarValue"'"                                                          00200000
If oLOG >< cLOG Then cLOG = log(oLOG)                                   00202010
                                                                        00210000
Return 0                                                                00220004
