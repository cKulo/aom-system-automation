/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
/*%Copyright Version 01.4  2008.03.10   17:22:26.791674 */              00030103
/*                                                                      00031001
*/                                                                      00032001
                                                                        00032101
/*%INCLUDE AO$EXC */                                                    00032201
/*%INCLUDE AO$TRACE */                                                  00032301
                                                                        00032501
Call GLBVGET 'AOTTYPE'                                                  00032703
                                                                        00032803
If AOTTYPE = 'COM' Then Do                                              00033103
   ExecName = translate(arg(1))                                         00033203
   Parm = ''                                                            00033303
   Do i = 2 to arg()                                                    00033403
      If Parm = '' Then Parm = "'"translate(arg(i))"'"                  00033503
                   Else Parm = Parm", '"translate(arg(i))"'"            00033603
      End                                                               00033703
   NL = '15'x                                                           00033803
   interpret 'Data = 'ExecName'('Parm')'                                00033903
   RC = COMSDRCV(, Data, 'DATARPLY')                                    00034103
   Return                                                               00034203
   End                                                                  00034303
                                                                        00034503
Parse Source . Src.Mode Src.Exec .                                      00034601
If Src.Mode = 'COMMAND' ! Src.Mode = 'SUBROUTINE' Then Do               00034701
   SysName = translate(arg(1))                                          00034801
   ExecName = translate(arg(2))                                         00034902
   Parm = ''                                                            00035002
   Do i = 3 to arg()                                                    00035102
      If Parm = '' Then Parm = "'"translate(arg(i))"'"                  00035203
                   Else Parm = Parm", '"translate(arg(i))"'"            00035303
      End                                                               00035602
   End                                                                  00035702
Else Parse Upper Arg SysName, ExecName, Parm                            00035802
                                                                        00035902
                                                                        00037002
Call SYSVGET 'AOSYSID'                                                  00038003
If AOSYSID = SysName Then Do                                            00038501
   interpret 'Buffer = 'ExecName'('Parm')'                              00038603
   End                                                                  00038801
Else Do                                                                 00038901
   RC = LNKCHECK(SysName)                                               00039001
   If RC = 0 Then Do                                                    00039101
      Data = "EX "Src.Exec "'"ExecName Parm"'"                          00039203
      RC = COMSDRCV(SysName, Data, 'EXEC', 8192)                        00039302
      If RC > 4 Then Buffer = ''                                        00039403
                Else Buffer = COMDATA.1                                 00039503
      End                                                               00039602
   End                                                                  00039701
                                                                        00039803
If Src.Mode = "FUNCTION" Then Return Buffer                             00039903
If length(Buffer) > 1 Then Do                                           00040003
   Parse Var Buffer NL 2 Buffer                                         00040103
   Do Until length(Buffer) = 0                                          00040203
      Parse Var Buffer Line (NL) Buffer                                 00040303
      Say Line                                                          00040403
      End                                                               00040503
   End                                                                  00040603
Return 0                                                                00046001
                                                                        00047001
/*%INCLUDE AO$ERROR */                                                  00048001
                                                                        00049001
