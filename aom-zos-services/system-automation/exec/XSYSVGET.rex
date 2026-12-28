/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
*/                                                                      00032000
trace 'I'                                                               00033000
Parse Source . Mode Exec .                                              00033200
If Mode = 'COMMAND' ! Mode = 'SUBROUTINE' Then Do                       00033300
   VarName = translate(arg(1))                                          00033400
   SysName = translate(arg(2))                                          00033500
   End                                                                  00033600
Else Parse Upper Arg VarName, SysName, .                                00033700
                                                                        00033800
Call SYSVGET 'AOSYSID'                                                  00033900
Call GLBVGET 'AOTTYPE'                                                  00034000
                                                                        00034200
If AOTTYPE = 'COM' Then Do                                              00034300
   RC = SYSVGET(VarName)                                                00035000
   If RC = 1 Then Data = value(VarName)                                 00035100
   RC = COMSDRCV(, Data, 'DATARPLY')                                    00036000
   End                                                                  00037000
                                                                        00038000
Else Do                                                                 00039000
   If AOSYSID = SysName Then Do                                         00039100
      RC = SYSVGET(VarName)                                             00039200
      If RC = 1 Then RV = value(VarName)                                00039300
                Else RV = ''                                            00039400
      End                                                               00039500
   Else Do                                                              00039600
      RC = LNKCHECK(SysName)                                            00039701
      If RC = 0 Then Do                                                 00039901
         CMD = "EX "Exec "'"VarName SysName"'"                          00040001
         RC = COMSDRCV(SysName, CMD, 'EXEC', 256)                       00040101
         If RC > 4 Then RV = ''                                         00040201
                   Else RV = COMDATA.1                                  00040301
         End                                                            00040401
      Else RV = ''                                                      00040501
      End                                                               00060100
   If Mode = "FUNCTION" Then Return RV                                  00061000
   Say VarName 'on' SysName '=' RV                                      00062000
   Return 0                                                             00063000
   End                                                                  00080000
