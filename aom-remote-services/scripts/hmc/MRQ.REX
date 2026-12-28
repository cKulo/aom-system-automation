/* REXX */

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

parse arg MaxDelay mrqFile

mrqStream = .stream~new('C:\Program Files\AOM Remote Services\Logs\'mrqFile)~~command('OPEN READ SHARED')

read = 0
linein = 0
queued. = 0
Delay = 0
StartTime = 0

do forever
	QueueMsg = mrqStream~linein()
	if QueueMsg = '' then leave
	read = read + 1
	linein = linein + 1
   parse var QueueMsg HT +1,
   				  QueueName (HT),
   				  AOMSGID   (HT),
                 AOTTYPE   (HT),
                 AOREPID   (HT),
                 AODATE    (HT),
                 AOTIME    (HT),
                 AOOBJNM   (HT),
                 AOOBJID   (HT),
                 AOOBJTYP  (HT),
                 AOALARM   (HT),
                 AOPRTY    (HT),
                 AOHELD    (HT),
                 AOPROMPT  (HT),
                 AOSYSID   (HT),
                 AOREFRSH  (HT),
                 AOTEXT.0  (HT),
                 AOTEXT    (HT)
   QueueMsg = substr(QueueMsg,length(QueueName)+2)

	do AOTEXT.0
		QueueMsg = QueueMsg || '0D0A'x || mrqStream~linein()
		linein = linein + 1
		end

	if arg(1,'Exists') then do
		if verify(MaxDelay, '0123456789') > 0 then raise syntax 40.12 array (TRXid~Exec, 'MaxDelay', MaxDelay)
		end
	else MaxDelay = 20
	
	if StartTime = 0 then StartTime = time('S', AOTIME, 'N')
	MsgTime = time('S', AOTIME, 'N')
	Delay = MsgTime - StartTime
	StartTime = MsgTime
	Delay = min(max(Delay, 0), MaxDelay)
	if Delay > 0 then call SysSleep Delay

   curQueueName = rxqueue("Get")
	if curQueueName \= QueueName then do 
	   setQueueName = rxqueue("Set", QueueName)
	   curQueueName = rxqueue("Get")
		end
	if curQueueName = QueueName then do
		queue QueueMsg
		queued.QueueName = queued.QueueName + 1
		end

	end

say left('Records from Input:',35)  read 
say left('Lines from Input:',35)  linein 
do i over queued.
	say left('Messages queued to' i || ':',35) queued.i 
	end 	

return


::REQUIRES 'AOMRS.CLS'