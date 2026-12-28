/*         AO$TRACE - Set Trace Option from REXX Shared Variable        00010006
                      "Exec."execname".TraceOpt"                     */ 00020000
                                                                        00030000
/*%INCLUDE AO$PARSE */                                                  00040000
If Src.Hostcmd = "AFHOST" Then Do                                       00041006
   AOM.Exec.GlobalExec.TraceOpt = 'Off'                                 00042008
   RC = SHARVGET("SYSTEM","AOM.Exec.GlobalExec.TraceOpt")               00043008
   RC = SHARVGET("SYSTEM","AOM.Exec."Src.Exec".TraceOpt")               00050008
   If symbol("AOM.Exec."Src.Exec".TraceOpt") = "VAR",                   00070008
   Then $TR = translate(left(value("AOM.Exec."Src.Exec".TraceOpt"),1))  00080012
   Else $TR = translate(left(AOM.Exec.GlobalExec.TraceOpt,1))           00130012
   If $TR >< 'O' Then Do                                                00170112
      $Version = copies('-',67)                                         00170217
      Do i = 1 To 5                                                     00170312
         $Line = sourceline(i)                                          00170512
         If pos('/*%Copyright' 'Version', $Line) > 0 Then Do            00170612
            $Version = overlay(' 'subword($Line,2,4)' ', $Version, 16)  00170715
            $Version = left($Version, 67)                               00170817
            Leave                                                       00170915
            End                                                         00171015
         End                                                            00171115
      Say '---- Start of' Src.Exec $Version                             00171215
      End                                                               00171315
   RC = trace($TR)                                                      00171415
   End                                                                  00172006
/* End of  AO$TRACE                                                */   00180006
