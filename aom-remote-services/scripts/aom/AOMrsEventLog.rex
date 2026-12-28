
evl = .WindowsEventLog~new

if evl~InitCode \= 0 then exit


/* If Application1 should be written to the System log the registry key must be added:
HKEY_LOCAL_MACHINE
	  System
	    CurrentControlSet
	      Services
        	EventLog
	          System
							Application1
	          Security
        	  System
						
If the key does not exists, the Application Log is used !
So if the proram runs without changing the registry, all records arw written into the
Application Log !
*/
/******************************************************************************/
say "Press Enter to continue"
pull

Application = "AOM Remote Services"

rc = evl~Write(,Application,,,1,"01 1a ff 4b 0C"x,"String1","String2")
rc = evl~Write(,Application,,,2,"01 1a ff 4b 0C"x,"String1","String2")
rc = evl~Write(,Application,,,3,"01 1a ff 4b 0C"x,"String1","String2")
rc = evl~Write(,Application,,,4,"01 1a ff 4b 0C"x,"String1","String2")
RC = evl~Write(,Application,,,,"1A 1B 1C 0000 00"x,"First String", "Second String")

/* Example to clear the Application Log                                       */
/* To avoid unintentional clearing of the log, the code is commented          */
/* To try it please uncomment it                                              */
/******************************************************************************/
--say "=============================================================================="
--say "Clearing the Application Event log "
--say
/******************************************************************************/
/*
say "Press Enter to continue"
pull

rc = evl~Clear(,,"e:\temp\application_1.evt")
say rc
*/


evl~deinstall

exit 0   /* leave program */



/* Routine to display the event log records */
DisplayRecords:

say evl~Events~items "records read"

do i=1 to evl~Events~items
  say "====================================================================================="
  temp = evl~Events[i]
  parse var temp type date time "'" sourcename"'" id userid computer "'" string "'" "'" data "'"
  say 'Type     : 'type
  say 'Date     : 'date
  say 'Time     : 'time
  say 'Source   : 'sourcename
  say 'ID       : 'id
  say 'UserId   : 'userid
  say 'Computer : 'computer
  say 'Detail   : 'string
  say 'Data     : 'data
end

return

::requires "winsystm.cls"
