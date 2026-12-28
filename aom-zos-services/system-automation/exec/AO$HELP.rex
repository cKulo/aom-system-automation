/*         AO$HELP - Scan REXX source for help                     */   00010006
                                                                        00020006
      When activity = '?',                                              00030008
         ! activity = 'HELP' Then Do                                    00030108
         HelpLine = 0                                                   00040006
         Do i = 1 To sourceline()                                       00050006
            Line = sourceline(i)                                        00060006
            If pos('/*%Copyright' 'Version', Line) > 0 Then             00061011
               Queue subword(Line,2,4)                                  00062011
            If HelpLine = 1 Then Do                                     00070006
               If wordpos('</help>', Line) > 0 Then Leave               00080006
               Queue strip(Line, 'Trailing')                            00090006
               End                                                      00100006
            Else Do                                                     00110006
               If wordpos('<help>', Line) > 0 Then Do                   00120006
                  HelpLine = 1                                          00130006
                  Iterate                                               00140006
                  End                                                   00150006
               End                                                      00160006
            End                                                         00170006
         If queued() = 0 Then Queue 'Sorry, no Help available !'        00180006
                         Else Push 'Help for REXX Exec' Src.Exec        00190006
         End                                                            00200006
/* End of  AO$HELP                                                 */   00210006
