      Select                                                            00010005
         When activity = 'START SUCCESS' Then Nop                       00020005
         When activity = 'START FAILURE' Then Nop                       00030005
         When activity = 'STOP SUCCESS'  Then Nop                       00040005
         When activity = 'STOP FAILURE'  Then Nop                       00050005
         When activity = 'EVENT START'   Then Nop                       00060005
         When activity = 'EVENT STOP'    Then Nop                       00070005
         Otherwise                                                      00080005
         Src.BadEvent = activity                                        00090005
         activity = 'BAD'                                               00100005
         Queue " EXEC" Src.Exec "does not support activity",            00101011
                Src.BadEvent                                            00102011
         RC = SHARVGET("SYSTEM","AOM.WTO.")                             00110005
         "WTO ' EXEC" Src.Exec "does not support activity",             00120009
               Src.BadEvent"'",                                         00121009
              "MSGID("AOM.Wto.MsgPrefix"0000)",                         00130004
              "ROUT("AOM.Wto.Rout")",                                   00140004
              "DESC("AOM.Wto.Desc")"                                    00150004
         End /* Select */                                               00160005
                                                                        00170001
      End /* previous Select */                                         00180005
                                                                        00190000
   RC = SHARVGET("SYSTEM","AOM.WTO.")                                   00200005
   msgid = AOM.Wto.MsgPrefix                                            00210000
                                                                        00220000
   Select                                                               00230005
      When activity = 'START SUCCESS' Then msgid = msgid'403I'          00240005
      When activity = 'START FAILURE' Then msgid = msgid'403E'          00250005
      When activity = 'STOP SUCCESS'  Then msgid = msgid'404I'          00260005
      When activity = 'STOP FAILURE'  Then msgid = msgid'404E'          00270005
      When activity = 'EVENT START'   Then msgid = msgid'403I'          00280005
      When activity = 'EVENT STOP'    Then msgid = msgid'404I'          00290005
      When activity = 'BAD'           Then msgid = ''                   00300005
      Otherwise                                                         00310005
      msgid = ''                                                        00320005
      End                                                               00330005
                                                                        00340005
   If msgid >< '' Then Do                                               00350005
      msgtext = 'RCFEVENT' Src.Resource activity                        00360005
      Say msgid"  "msgtext                                              00370005
      "WTO ' "msgtext"'",                                               00380005
           "MSGID("msgid")",                                            00390005
           "ROUT("AOM.Wto.Rout")",                                      00400005
           "DESC("AOM.Wto.Desc")"                                       00410005
      End                                                               00420005
                                                                        00430005
    Do  /* Placebo */                                                   00440005
