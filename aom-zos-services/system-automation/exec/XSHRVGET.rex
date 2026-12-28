/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00031000
*/                                                                      00032000
                                                                        00033001
Parse Source . Src.Mode Src.Exec .                                      00033101
If Src.Mode = 'COMMAND' ! Src.Mode = 'SUBROUTINE' Then Do               00033201
   SysName = translate(arg(1))                                          00033401
   VarName = translate(arg(2))                                          00033501
   End                                                                  00033600
Else Parse Upper Arg SysName, VarName, .                                00033701
                                                                        00033800
Call SYSVGET 'AOSYSID'                                                  00033900
Call GLBVGET 'AOTTYPE'                                                  00034000
                                                                        00034100
                                                                        00034201
If AOTTYPE = 'COM' Then Do                                              00034301
   NL = '15'x                                                           00034501
   RC = SHARVGET('SYSTEM',VarName)                                      00034601
   Data = NL !! RC !! NL                                                00034701
                                                                        00034801
   RC = afshow("SHOW RSVS("VarName")" "POOL(SYSTEM) NODATA")            00035501
   If RC = 0 Then Do                                                    00035701
      VarName = ''                                                      00035801
      Do i = 1 To AFSHOW.0                                              00035901
         Parse Var AFSHOW.i msgid msg                                   00036001
         If msgid = 'šAOP0767' Then Do                                  00036101
            If substr(msg,1,6) = 'NAME =' Then Do                       00036201
               If VarName >< '' Then Do                                 00036301
                  Data = Data !! VarName  !! NL,                        00036501
                              !! GetVarValue(VarName) !! NL             00036601
                  End                                                   00036701
               Varname = strip(substr(msg,7))                           00036801
               End                                                      00036901
            Else Do                                                     00037001
               VarName = VarName !! strip(msg)                          00037101
               End                                                      00037201
            End                                                         00037301
         End                                                            00037401
      If VarName >< '' Then Do                                          00037501
         Data = Data !! VarName  !! NL,                                 00037601
                     !! GetVarValue(VarName) !! NL                      00037701
         End                                                            00037901
      End                                                               00038001
                                                                        00038101
   RC = COMSDRCV(, Data, 'DATARPLY')                                    00038600
   Return                                                               00038701
   End                                                                  00038800
                                                                        00038900
                                                                        00039001
If AOSYSID = SysName Then Do                                            00039101
   RV = ''                                                              00039201
   End                                                                  00039301
Else Do                                                                 00039401
   RC = LNKCHECK(SysName)                                               00039501
   If RC = 0 Then Do                                                    00039601
      CMD = "EX "Src.Exec "'"SysName VarName"'"                         00039701
      RC = COMSDRCV(SysName, CMD, 'EXEC', 8192)                         00039801
      If RC > 4 Then RV = ''                                            00039901
                Else RV = COMDATA.1                                     00040001
      End                                                               00040101
   Else RV = ''                                                         00040201
   End                                                                  00040301
If Src.Mode = "FUNCTION" Then Return RV                                 00040401
If length(RV) > 1 Then Do                                               00042002
   Parse Var RV dlm 2 RetCode (dlm) RV                                  00043002
   Do Until length(RV) = 0                                              00044002
      Parse Var RV VarName (dlm) VarValue (dlm) RV                      00045002
      Say VarName' = 'VarValue                                          00046002
      End                                                               00049402
   End                                                                  00049502
Return 0                                                                00050001
                                                                        00061000
                                                                        00421000
GetVarValue: Procedure                                                  00430000
                                                                        00440000
   Parse Arg VarName                                                    00450001
                                                                        00460000
   RC = SHARVGET('SYSTEM', VarName)                                     00470001
   If RC = 0 Then VarValue = value(VarName)                             00480000
             Else VarValue = '++ SHARVGET RC='RC                        00490000
                                                                        00500000
   Return VarValue                                                      00510000
                                                                        00520000
                                                                        00530000
