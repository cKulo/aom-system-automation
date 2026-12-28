/*         AO$BTCH - Subroutines for execs running in the               00010001
                     AO/BATCH environment                               00011001
*/                                                                      00012001
                                                                        00020001
CopyWaitVars: Procedure expose Msg.                                     01029400
                                                                        01029500
   If GLBVGET('AOWTX#') Then Do                                         01029800
      Do i = 1 to AOWTX#                                                01030100
         RC = GLBVGET('AOWTX'i)                                         01030200
         Call qMsg value('AOWTX'i)                                      01030300
         End                                                            01030400
      End                                                               01030500
   Else Do                                                              01030600
      RC = GLBVGET('AOWTTEXT')                                          01030700
      Call qMsg AOWTTEXT                                                01030900
      End                                                               01031100
   Return                                                               01031200
                                                                        01031300
                                                                        01031400
qMsg: Procedure Expose Msg.                                             01031500
   m = Msg.0 + 1                                                        01031600
   Msg.m = arg(1)                                                       01031700
   Msg.0 = m                                                            01031800
   Return                                                               01031900
                                                                        01032000
                                                                        01032100
qBuffer: Procedure Expose Msg.                                          01032200
   Address MVS "NEWSTACK"                                               01032300
   Call ZRESPBUF 0, 'FIFO NOEMPTY'                                      01032400
   Do i = 1 To queued()                                                 01032500
      Parse pull qElement                                               01032600
      Call qMsg qElement                                                01032700
      End                                                               01032800
   Address MVS "DELSTACK"                                               01032900
   Return                                                               01033000
                                                                        01033100
                                                                        01033200
WriteMsg: Procedure Expose Msg.                                         01033300
                                                                        01033400
   Do m = 1 to Msg.0                                                    01033500
      Queue Msg.m                                                       01033600
      End                                                               01034000
   Return                                                               01270000
                                                                        01280000
                                                                        01560000
WriteErrorMsg:                                                          01561000
                                                                        01562000
   AOUSERID = 'n/a'                                                     01567000
   Call GLBVGET 'AOTEXT', 'AOTRAP', 'AOGDATE4', 'AOTIME', 'AOUSERID',,  01568003
                'AOMATNUM'                                              01568103
                                                                        01569000
   Address MVS "NEWSTACK"                                               01569109
   Queue 'Trapped by 'AOTRAP 'Match number' AOMATNUM                    01569203
   Queue 'at 'AOGDATE4'  'AOTIME' 'AOUSERID                             01569300
   Queue ' '                                                            01569400
   Call GLBVGET 'AOTTYPE'                                               01569500
   If AOTTYPE = 'WTO' ! AOTTYPE = 'CMD' Then Do                         01569600
      Queue AOTEXT                                                      01569700
      mlwto = GLBVGET('AOTXT#')                                         01569800
      If mlwto = 1 Then Do i = 2 to AOTXT#                              01569900
         ret = GLBVGET('AOTXT'i)                                        01570000
         Queue value('AOTXT'i)                                          01570100
         End                                                            01570200
      Queue ' '                                                         01570300
      End                                                               01570400
   Call WriteMsg                                                        01570500
   m = Msg.0                                                            01570900
   Call aom$smtp '',,                                                   01571000
                 'eMail(ONCALL-MVS)',,                                  01571105
                 'eMail(KUL)',,                                         01571200
                 '',,                                                   01571310
                  Msg.m,,                                               01571400
                 'QUEUE'                                                01571500
   Address MVS "DELSTACK"                                               01571609
   Return                                                               01571700
                                                                        01571800
                                                                        01571900
WriteSM7Msg:                                                            01572006
                                                                        01572106
   Parse Arg Urgency, AffectedCI                                        01572206
                                                                        01572306
   AOUSERID = 'n/a'                                                     01573006
   Call GLBVGET 'AOTEXT', 'AOTRAP', 'AOGDATE4', 'AOTIME', 'AOUSERID',,  01574006
                'AOMATNUM'                                              01575006
                                                                        01576006
   Address MVS "NEWSTACK"                                               01577006
   Queue 'Urgency:' Urgency                                             01577106
   Queue 'Affected CI:' AffectedCI                                      01577206
   Queue ' '                                                            01577306
   Queue 'Trapped by 'AOTRAP 'Match number' AOMATNUM                    01578006
   Queue 'at 'AOGDATE4'  'AOTIME' 'AOUSERID                             01579006
   Queue ' '                                                            01580006
   Call GLBVGET 'AOTTYPE'                                               01590006
   If AOTTYPE = 'WTO' ! AOTTYPE = 'CMD' Then Do                         01600006
      Queue AOTEXT                                                      01610006
      mlwto = GLBVGET('AOTXT#')                                         01620006
      If mlwto = 1 Then Do i = 2 to AOTXT#                              01630006
         ret = GLBVGET('AOTXT'i)                                        01640006
         Queue value('AOTXT'i)                                          01650006
         End                                                            01660006
      Queue ' '                                                         01670006
      End                                                               01680006
   Call WriteMsg                                                        01690006
   m = Msg.0                                                            01700006
   Call aom$smtp '',,                                                   01710006
                 'sm7.incidents@austrian.com',,                         01720006
                 ,,                                                     01720107
                 'eMail(ONCALL-MVS, KUL)',,                             01721006
                  Msg.m,,                                               01740006
                 'QUEUE'                                                01750006
   Address MVS "DELSTACK"                                               01760006
   Return                                                               01770006
                                                                        01780006
                                                                        01790006
