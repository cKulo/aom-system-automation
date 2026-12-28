/* REXX */

parse source Src
TRXid = .AOMrsTRX~new(Src,)
RC = trace(TRXid~TraceOpt)

parse arg System Command
MyQueue = .AOMrsQueue~new(TRXid,)

--Data.1 = 'CMDRSP . 'Command
Data.1 = KAORORSM Command~translate

MyQueue~QueueAOMrsQueue('RXQ_AOMRS_P2P_'System~translate, 0,MyQueue~Name, Data.)
q. = MyQueue~PullAOMrsQueue(30, 'A Timeout has occurred !')

parse value SysTextScreensize() with rows cols

say copies('_', cols)
do i = 1 to q.AOQLINE.0
	say q.AOQLINE.i
	end
say copies('_', cols)
	 
::REQUIRES 'AOMRS.CLS'

