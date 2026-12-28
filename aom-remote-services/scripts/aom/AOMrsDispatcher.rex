/* REXX 

*/
parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

call SysCls
say ""
say "AOM Remote Services, Dispatcher started at" time() "on" GetDate()
say "(c) Copyright 2002, Christian Kulovits"
say ""

MutexSemHandle = SysCreateMutexSem('AOMRS Dispatcher')

RC = SysRequestMutexSem(MutexSemHandle,1)
if RC \= 0 & RC \= 128 then do
	say TRXid~Exec 'is already active'
	call SysSleep(5)
	return
	end

Registry = .AOMrsRegistry~new
if Registry~InitCode \= 0 then do
	say 'Initialization of WindowsRegistry Class failed'
	call SysSleep(10)
	return
	end


do forever
	TASK. = Registry~GetTaskList
	c = 0
	do i = 1 to TASK.0
		if TASK.i.DESIREDSTATE~left(1) = 'R' then do
			TASK.i.MUTEXSEM = SysOpenMutexSem(TASK.i.TASKNAME)
			if TASK.i.MUTEXSEM = 0 then do
				TASK.i.MUTEXSEM = SysCreateMutexSem(TASK.i.TASKNAME)
				end
			RC = SysRequestMutexSem(TASK.i.MUTEXSEM,1)
			if RC = 0 | RC = 128 then do
				if RC = 0 then say GetDate() time()'    Starting' TASK.i.TASKNAME
							 else say GetDate() time()'  Restarting' TASK.i.TASKNAME
				RC = SysReleaseMutexSem(TASK.i.MUTEXSEM)
				'START "'TASK.i.TASKNAME'" 'TASK.i.OPTIONS' /D "'TASK.i.STARTDIRECTORY'" 'TASK.i.STARTCOMMAND
				c = c + 1
				end
			RC = SysCloseMutexSem(TASK.i.MUTEXSEM)
			TASK.i.MUTEXSEM = 0
			end
		end
	drop TASK.
	parse value Registry~GetRunTimeOptions(TRXid~Exec, 'Interval') with RC Interval
	if RC \= 0 then Interval = 5
--	Interval = 5
	call SysSleep(Interval)
	end
	
return


::REQUIRES 'AOMRS.CLS'
