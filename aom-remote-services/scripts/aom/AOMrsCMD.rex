/* REXX */

parse source Src
TRXid = .AOMrsTRX~new(Src,)
rc = trace(TRXid~TraceOpt)
MyQueue = .AOMrsQueue~new(TRXid,)

if RequestDispMutexSem() = 0 then do
  	say 'Monitored Process already dispatched'
  	call SysSleep(10)
  	exit
   end

ESC = d2c(27)
if RxFuncQuery('SysLoadFuncs') then
   if RxFuncAdd('SysLoadFuncs',,
                'REXXUTIL',,
                'SysLoadFuncs') then
   Call SysLoadFuncs 

RxqPrefix = GetSettings('RexxQueuePrefix')
Input = ''
call on halt

do forever
	parse value SysTextScreensize() with rows cols

	header    = 'AOM Remote Services  Command Shell'
	copyright = 'Copyright (c) 1998-2002. Christian Kulovits '
	if length(header copyright) < cols then do
   	header.1 = right(copyright, cols)
   	header.1 = overlay(header, header.1, 1)
   	header.2 = copies('_',cols)
   	header.0 = 2
   	end
	else do
	   header.1 = header
	   header.2 = copyright
	   header.3 = copies('_',cols)
	   header.0 = 3
	   end

   rc = SysCls()
   do i = 1 to header.0
      rc = charout(,header.i)
      end
   say 
   rc = charout(,'Command ====> ')

   parse pull Input
   parse var Input Cmd Parms
   Cmd = translate(Cmd)

   select
      when Cmd = '' then iterate
      when Cmd = '?' | Cmd = 'HELP' then call HELP
      when Cmd = 'EXIT' then leave
      when Cmd = 'INI' then do
         call 'ini' Parms
         end
      when Cmd = 'TRACE' then do
         call 'trace' Parms
         end
      when Cmd = 'TRAP' then do
         call 'trap' Parms
         end
/*    when Cmd = 'SHOW' then do
         rc = SysCls()
         call 'show' Parms
         end */
      when Cmd = 'VLIST' then do
         call 'shrvlst' Parms
         end
      when Cmd = 'INTERPRET' then do
         OldTrace = trace('i')
         interpret Parms
         rc = trace(OldTrace)
         end
      when Cmd = 'EXEC' then do
        	Parms
--         say
--         do while QUEUED() > 0
--         	parse pull Line
--         	say Line
--         	end
         end
		when Cmd = 'REXX' then do
			"REXX" Parms
--         say
--         do while QUEUED() > 0
--         	parse pull Line
--         	say Line
--         	end
         end
		when Cmd~left(5)~translate = 'AOMRS' then do
			"REXX" Cmd Parms
         end
		when Input~left(1) = '/' then do
--			do i = 1 to 5
			do i = 2 to 3
				MyQueue~QueueAOMrsQueue(RxqPrefix'P2P_SY'i, 0, MyQueue~Name,,'PING')
				q. = MyQueue~PullAOMrsQueue(1, 'TIMEOUT')
				if q.AOQLINE.0 = 1 then if q.AOQLINE.1 = 'PONG' then do
               MyQueue~QueueAOMrsQueue(RxqPrefix'P2P_SY'i, 0, MyQueue~Name, 'CMDRSP .' Input~substr(2))
               q. = MyQueue~PullAOMrsQueue(30, 'A Timeout has occurred !')
					leave
					end
				end
         say
         do i = 1 to q.AOQLINE.0
         	say q.AOQLINE.i
         	end
         end
      otherwise
     	Input
--    say 'Command' Cmd 'not supported'
      end
   rc =  charout(,'***')
   parse pull
   end
exit

Halt:
	say 'Command terminated due to attention ...'
--	call SysSleep(1)
--	RC =SysCls()
	return


Help: procedure expose rows cols

   queue 'Available Commands:'
   queue ''
   queue 'EXEC cmdline'
   queue 'REXX cmdline'
   queue ''
   queue '/oscommand'
   queue ''
   queue 'EXIT'
   queue ''
   queue 'INI LIST/CLEAR'
   queue ''
   queue 'TRACE sample.rex traceopt'
   queue ''
   queue 'TRAP SHOW ID(trapid) ENABLE/DISABLE'
   queue '     ADD ID(trapid) ACTION(....) MASK(....) ENABLE/DISABLE'
   queue '     DELETE ID(trapid) ENABLE/DISABLE'
   queue ''
   queue 'VLIST application key'
   queue ''
   queue 'INTERPRET rexx statement'

   line.0 = queued()
   do i = 1 to line.0
      pull line.i
      end

   say
   do i = 1 to line.0
      say line.i
      if i // rows = 0 then do
         rc = charout(,'***')
         parse pull
         rc = SysCls()
         end
      end

   return

::REQUIRES 'AOMRS.CLS'
