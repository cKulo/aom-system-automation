/* Rexx */

parse Arg QueueName .

parse source Src
TRXid = .AOMrsTRX~new(Src, '_'QueueName)
rc = trace(TRXid~TraceOpt)

--signal on halt
--signal on syntax

say ""
say "AOM Remote Services, Pipe Manager for" QueueName "started at" time() "on" GetDate()
say "(c) Copyright 2002, Christian Kulovits"
say ""

assignedQueueName = CreateQueue(QueueName)
previousQueueName = RxQueue('Set', QueueName)

numeric digits 12

do forever

   Msg = linein("QUEUE:")
	say Msg

   end

return


Halt:
Syntax:
 	Say 'Terminated by user interrupt'
	Condition.Type        = condition("c")                               
	Condition.Description = condition("d")                               
	Condition.State       = condition("s")                               
	Condition.Location    = SIGL                                         
	Condition.Source      = strip(sourceline(SIGL),"t")                  
                                                                     
	Say 'Invocation Mode' Mode                         
	Say 'Exception type' Condition.Type                
	Say 'Exception state' Condition.State              
	Say 'Source line #' Condition.Location             
	Say 'Source' Condition.Source                      

	return

::REQUIRES 'WINSYSTM.CLS'
::REQUIRES 'AOMRS.CLS'
