/* REXX 

*/
parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

If RxFuncQuery('SysLoadFuncs') then do
   RxFuncAdd('SysLoadFuncs', 'REXXUTIL', 'SysLoadFuncs')
   call SysLoadFuncs
   end

--If RxFuncQuery('RxHwmcaLoadFuncs') Then
--   If RxFuncAdd('RxHwmcaLoadFuncs',,
--                'HWMCAORX',,
--                'RxHwmcaLoadFuncs' ) Then
--   Call RxHwmcaLoadFuncs

PathName = TRXid~Path
RXQ = GetSettings('RexxQueuePrefix')

'START "AOMrs System Logger" /REALTIME /D "'PathName'" rexx AOMrsLogger.rex'
'START "AOMrs HMC Console HMC1" /HIGH /D "'PathName'\HMC" rexx HWMCCONS.rex HMC1'
--'START "AOMrs HMC Console HMC2" /HIGH /D "'PathName'\HMC" rexx HWMCCONS.rex HMC2'
--'START "AOMrs HMC Console CPCA" /HIGH /D "'PathName'\HMC" rexx HWMCCONS.rex CPCA'
--'START "AOMrs HMC Console CPCB" /HIGH /D "'PathName'\HMC" rexx HWMCCONS.rex CPCB'

'START "AOMrs Shell" /MIN /D "'PathName'" rexx AOMrsCMD.rex'

'START "AOMrs EVENTS" /HIGH /D "'PathName'" rexx TRAPRXQ.rex 'RXQ'EVENTS'

'START "AOMrs PRODA" /HIGH /D "'PathName'" rexx TRAPRXQ.rex 'RXQ'IMAGE_CPCA_PRODA'
'START "AOMrs TESTA" /HIGH /D "'PathName'" rexx TRAPRXQ.rex 'RXQ'IMAGE_CPCA_TESTA'
'START "AOMrs R3A"   /HIGH /D "'PathName'" rexx TRAPRXQ.rex 'RXQ'IMAGE_CPCA_R3A'
'START "AOMrs CFA1"  /HIGH /D "'PathName'" rexx TRAPRXQ.rex 'RXQ'IMAGE_CPCA_CFA1'
'START "AOMrs CFA2"  /HIGH /D "'PathName'" rexx TRAPRXQ.rex 'RXQ'IMAGE_CPCA_CFA2'
'START "AOMrs PRODB" /HIGH /D "'PathName'" rexx TRAPRXQ.rex 'RXQ'IMAGE_CPCB_PRODB'
--'START "AOMrs TESTB" /HIGH /D "'PathName'" rexx TRAPRXQ.rex 'RXQ'IMAGE_CPCB_TESTB'
--'START "AOMrs R3B"   /HIGH /D "'PathName'" rexx TRAPRXQ.rex 'RXQ'IMAGE_CPCB_R3B'
--'START "AOMrs CFB1"  /HIGH /D "'PathName'" rexx TRAPRXQ.rex 'RXQ'IMAGE_CPCB_CFB1'
--'START "AOMrs CFB2"  /HIGH /D "'PathName'" rexx TRAPRXQ.rex 'RXQ'IMAGE_CPCB_CFB2'

'START "AOMrs Peer to Peer Connection Server" /MIN /HIGH /D "'PathName'\SMSTP" rexx AOMrsP2P.rex'
'START "AOMrs Peer to Peer Connection Client, SY1" /MIN /HIGH /D "'PathName'\SMSTP" rexx AOMrsP2Pc.rex SY1 sy1.s390.vie.aua.com'
'START "AOMrs Peer to Peer Connection Client, SY2" /MIN /HIGH /D "'PathName'\SMSTP" rexx AOMrsP2Pc.rex SY2 sy2.s390.vie.aua.com'
'START "AOMrs Peer to Peer Connection Client, SY3" /MIN /HIGH /D "'PathName'\SMSTP" rexx AOMrsP2Pc.rex SY3 sy3.s390.vie.aua.com'
--'START "AOMrs Peer to Peer Connection Client, SY4" /MIN /HIGH /D "'PathName'\SMSTP" rexx AOMrsP2Pc.rex SY4 sy4.s390.vie.aua.com'
'START "AOMrs Peer to Peer Connection Client, SY5" /MIN /HIGH /D "'PathName'\SMSTP" rexx AOMrsP2Pc.rex SY5 sy5.s390.vie.aua.com'

'START "SMTP Client" /MIN /HIGH /D "'PathName'\SMSTP" rexx SMTPc.rex START HOST(smtp-relay.vie.aua.com)'

'START "SM(S)TP Server" /MIN /HIGH /D "'PathName'\SMSTP" rexx SMSTPd.rex'
'START "SNPP Server" /MIN /HIGH /D "'PathName'\SMSTP" rexx SNPPd.rex'
'START "SMS Server" /MIN /HIGH /D "'PathName'\SMSTP" rexx SMSSRV.rex'

return

::REQUIRES 'AOMRS.CLS'
