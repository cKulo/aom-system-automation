hwmc = .hwmca~new("", "", "", "")
MSG. = hwmc~GetMessageText("134610954")
do i = 1 to MSG.0
	say MSG.i
	end

return

GetMessageText: procedure

	use arg ReturnCode
	
   RCX = ReturnCode~d2x~right(8,'0')
   signal on error name Goon
   signal Goon
   
Goon: 
	do l = sigl to sourceline()
		Line = sourceline(l)
		if Line~pos("<"||"msgs>") > 0 then m1 = l
		if Line~pos("<"||"/msgs>") > 0 then leave
		end
	m2 = l - 1

	MSG.0 = 1
	MSG.1 = "Unknown return code"
	do l = m1 to m2 
		Line = sourceline(l)
		if Line~pos("<"||"msg>") > 0 then do
		   Line = sourceline(l+1)
		   if Line~word(2) = RCX then do 
		   	m = 0
		   	do l = l + 1 to m2
					Line = sourceline(l)
		   		if Line~pos("<"||"/msg>") > 0 then leave
		   		m = m + 1
		   		MSG.m = Line~subword(2)
		   		end
		   	MSG.0 = m
		   	leave
		   	end
			end
		end
  	return MSG.
   
--	<msgs>
--  <msg>
--   0806000A (134610954) Resource unknown.
--   Explanation: The profile name specified in an operations command is not
--   recognized by the receiving node.
--   Programmer Response: Correct the configuration identifier and resend the
--   request.
--  </msg>
--    
--  <msg>
--   08090000 (134807552) Mode inconsistency: The requested function cannot be
--   performed in the present state of the receiver.
--   Explanation: This command is prohibited because the target is in an
--   incompatible mode. For example, an ITIMER request is not accepted when the
--   system is power-on reset in LPAR mode.
--   Programmer Response: This function cannot be performed in the present state
--   of the receiver. Retry the request after the target mode status has
--   changed.
--  </msg>
--    
--  <msg>
--   08090001 (134807553) Mode inconsistency: The requested function cannot be
--   performed in the present state of the receiver.
--   Explanation: Acceptance of the command is prohibited because the target is
--   in an incompatible mode.  For example, an ITIMER request is not accepted
--   when the system is power-on reset in LPAR mode.
--   Programmer Response: None.  This function cannot be performed in the
--   present state of the receiver.
--  </msg>
--    
--  <msg>
--   080A000A (134873098) Permission rejected: The receiver had denied an
--   implicit or explicit request of the sender.
--   Explanation: A STATLEV request was rejected because it was not compatible
--   with the status reporting values set in the receiver.
--   Programmer Response:  Correct the STATLEV value and resend the request.
--  </msg>
--    
--  <msg>
--   080C0005 (135004165) Procedure not supported: A procedure specified is not
--   supported in the receiver.
--   Explanation: The command is not supported.
--   Programmer Response: Resend the request using a supported command, if
--   possible.
--  </msg>
--    
--  <msg>
--   080C0007 (135004167) Procedure not supported: A procedure specified is not
--   supported in the receiver.
--   Explanation: A request for a function is supported by the receiver, but the
--   resource identified in the request does not support that function.
--   Programmer Response: None. This function cannot be canceled.
--  </msg>
--    
--  <msg>
--   08120000 (135397376) Insufficient resource: The receiver cannot act on the
--   request because of a temporary lack of resource.
--   Explanation: System resources are temporarily busy.
--   Programmer Response:  Resend command if required.
--  </msg>
--    
--  <msg>
--   08120011 (135397393) Insufficient resource: The receiver cannot act on the
--   request because of a temporary lack of resource.
--   Explanation: Insufficient storage is available to the target component to
--   satisfy the request.
--   Programmer Response: Resend command.
--  </msg>
--    
--  <msg>
--   08150001 (135593985) Function active: A request to activate an element or
--   procedure was received, but the element or procedure was already active.
--   Explanation: Unable to perform the command because the target CPC Subset or
--   CPC Image is operational and the force operand has not indicated the
--   override selection.
--   Programmer Response: Put the system in the appropriate state and resend the
--   command.
--  </msg>
--    
--  <msg>
--   081A0000 (135921664) Request sequence error.
--   Explanation: Unable to perform the command because the target partition is
--   in the deactivated state.
--   Programmer Response: Activate the logical partition, then resend the
--   original request.
--  </msg>
--    
--  <msg>
--   081A0009 (135921673) Request sequence error.
--   Explanation: Unable to perform command because power is not on.
--   Programmer Response: Send a POWERON or ACTIVATE command, then resend the
--   original request.
--  </msg>
--    
--  <msg>
--   081A000A (135921674) Request sequence error.
--   Explanation: Unable to perform command because power-on reset is not
--   complete.
--   Programmer Response: Send a POWERON or ACTIVATE command, then resend the
--   original request.
--  </msg>
--    
--  <msg>
--   081A000B (135921675) Request sequence error.
--   Explanation: Unable to perform command because the targeted CPU is not in
--   the stopped state.
--   Programmer Response: Send a STOP command, then resend the original request.
--  </msg>
--    
--  <msg>
--   081A000E (135921678) Request sequence error.
--   Explanation: Unable to perform command because the interval timer is
--   present only when the CPC Image is operating in S/370™ mode.
--   Programmer Response: None. The requested command cannot be performed when
--   the system is power-on reset in either ESA/390 mode or LPAR mode.
--  </msg>
--    
--  <msg>
--   081A0010 (135921680) Request sequence error.
--   Explanation: The request is rejected or failed because the target resource
--   is already in the state or condition that the request would have provided.
--   Programmer Response: None. The requested command has already been
--   performed.
--  </msg>
--    
--  <msg>
--   081C0005 (136052741) Request not executable: The requested function cannot
--   be executed because of a permanent error condition in the receiver.
--   Explanation: A power-on request failed.
--   Programmer Response: Verify power is available and resend the command.
--  </msg>
--    
--  <msg>
--   081C0006 (136052742) Request not executable: The requested function cannot
--   be executed because of a permanent error condition in the receiver.
--   Explanation: A POR(YES) or POR(IML) failed. This may be accompanied by a
--   hardware alert.
--   Programmer Response: Retry operation. Contact the IBM Service Support
--   System if the problem persists.
--  </msg>
--    
--  <msg>
--   081C0007 (136052743) Request not executable: The requested function cannot
--   be executed because of a permanent error condition in the receiver.
--   Explanation: An operating system load request (for example, LOAD) failed.
--   Programmer Response: Retry operation. Contact the IBM Service Support
--   System if the problem persists.
--  </msg>
--    
--  <msg>
--   081C000A (136052746) Request not executable: A POWEROFF request cannot be
--   performed because of a permanent error condition in the receiver.
--   Explanation: A power off request failed due to an unexpected power status.
--   Programmer Response: Reset any abnormal power conditions at the receiver,
--   such as tripped CBs, and retry the power off command. Call for service if
--   the problem persists.
--  </msg>
--    
--  <msg>
--   081C00BA (136052922) Request not executable:  The requested function cannot
--   be executed because of a permanent error condition in the receiver.
--   Explanation: The receiver has an error resulting from licensed internal
--   code problem that prevents execution of the request.
--   Programmer Response:  Retry operation. Contact the IBM Service Support
--   System if the problem persists.
--  </msg>
--    
--  <msg>
--   082D0001 (137166849) Busy.
--   Explanation: Resources needed to process the request are being used.
--   Programmer Response: Wait for the resources to be released, then resend the
--   request.
--  </msg>
--    
--  <msg>
--   08380000 (137887744) Request not executable because of resource or
--   component state incompatibility: The request is not executable because it
--   is not compatible with the state of a resource or component in the
--   receiver.
--   Explanation: Unable to perform the command because the system is in an
--   invalid state.
--   Programmer Response: Put the system in a state that is compatible with the
--   requested command and resend the request.
--  </msg>
--    
--  <msg>
--   0838001B (137887771) Request not executable because of resource or
--   component state incompatibility: The request is not executable because it
--   is not compatible with the state of a resource or component in the
--   receiver.
--   Explanation: Request will not be honored because it was submitted to a node
--   at a time when a local operator or other application reserved control of
--   the node.
--   Programmer Response: Request the local operator to release control (log
--   off), or retry later.
--  </msg>
--    
--  <msg>
--   08380037 (137887799) MVS is not receiving. The request is not executable
--   because the MVS operating system is not able to respond because it is in an
--   inactive or quiesced state.
--   Explanation: Request will not be honored because it requires that the
--   resource that the resource operating system is in an active state.
--   Programmer Response: Reissue the command after the operating system has
--   been reactivated.
--  </msg>
--    
--  <msg>
--   084F0000 (139395072) Resource not available: A requested resource is not
--   available to service the given request.
--   Explanation: A resource error exits which may indicate a configuration
--   problem or insufficient resource execute the command.
--   Programmer Response:  Retry operation. Contact the IBM Service Support
--   System if the problem persists.
--  </msg>
--    
--  <msg>
--   085B0000 (140181504) Unknown resource name:  The identified resource
--   required to complete the requested command is not known.
--   Explanation: The profile name specified in the AUTOACT operand of the RESET
--   profile is not recognized by the receiving node.
--   Programmer Response:  Correct the profile name and resend the request.
--  </msg>
--    
--  <msg>
--   085C0000 (140247040) System exception. The node experiences an exception
--   condition within a resident system or subsystem that inhibits further
--   processing by the component.
--   Explanation: An internal error has occurred with the processing of this
--   request. This may be accompanied by a hardware alert.
--   Programmer Response:  Retry operation. Contact the IBM Service SUpport
--   System if the problem persists.
--  </msg>
--    
--  <msg>
--   085C0001 (140247041) System exception: The node experiences an exception
--   condition within a resident system or subsystem that inhibits further
--   processing by the component.
--   Explanation: The exception is identifiable as a system-related problem.
--   This may be accompanied by a hardware alert.
--   Programmer Response: Retry operation. Contact the IBM Service Support
--   System if the problem persists.
--  </msg>
--    
--  <msg>
--   085C0002 (140247042) System exception: The node experiences an exception
--   condition within a resident system or subsystem that inhibits further
--   processing by the component.
--   Explanation: The exception is identified as a permanent system-related
--   problem. This may be accompanied by a hardware alert.
--   Programmer Response:  If the code is returned for an ACTIVATE request, to
--   complete activation, send another ACTIVATE request to complete the initial
--   program load.  For all other requests, retry the operation.  Contact the
--   IBM Service Support System if the problem persists.
--  </msg>
--    
--  <msg>
--   08B20002 (145883138) Data transmission failure:  The data transmission
--   between an application in the support element and an application in the
--   processor was incomplete, causing abnormal termination of the function.
--   Explanation: A time-out has occurred while waiting for transmission of data
--   between two applications.
--   Programmer Response: Retry operation. Contact the IBM Service Support
--   System if the problem persists.
--  </msg>
--    
--  <msg>
--   100B0001 (269156353) Required structure absent.
--   Explanation: An operand required by the command was not found in the
--   command string.
--   Programmer Response: Enter the required operand and resend the request.
--  </msg>
--    
--  <msg>
--   100B0003 (269156355) Multiple occurrences of a nonrepeatable structure.
--   Explanation: A value that cannot be repeated was detected in the command
--   string.
--   Programmer Response: Change the duplicate value(s) to unique value(s) and
--   resend the request.
--  </msg>
--    
--  <msg>
--   100B0006 (269156358) Length outside specified range.
--   Explanation: The length of the operand indicated in SDATA is outside the
--   allowable range.
--   Programmer Response: Correct the operand data value and resend the request.
--  </msg>
--    
--  <msg>
--   100B000B (269156363) Precluded combination of structures and data values
--   present.
--   Explanation: One command operand or data value is in conflict with one or
--   more other operands or data values.
--   Programmer Response:  Remove the precluded operand(s) or correct the
--   command and resend the request. Also check the activation profile(s) used
--   for activation, as the error may be the result of incorrect profile data.
--  </msg>
--    
--  <msg>
--   100B000C (269156364) Unknown or unsupported data value.
--   Explanation: The data value in the operand indicated by SDATA is either
--   unknown or unsupported.
--   Programmer Response: Correct the operand data value and resend the request.
--  </msg>
--    
--  <msg>
--   100B000D (269156365) Incompatible data values.
--   Explanation: The data value in the operand indicated by SDATA is not
--   compatible with this or other values.
--   Programmer Response: Correct the conflicting operand data value and resend
--   the request.
--  </msg>
--    
--  <msg>
--   100B0012 (269156370) Recognized but unsupported structure.
--   Explanation:  The operand indicated by SDATA is recognized but not
--   supported by the target support element.
--   Programmer Response: Remove the unsupported operand and resend the request.
--  </msg>
--    
--  <msg>
--   80180002 (2149056514) Resource unknown.
--   Explanation: The secondary OCR specified in the OCFNAME operand is not
--   recognized.
--   Programmer Response: Ensure the system is power-on reset in LPAR mode and
--   the secondary name in the OCFNAME operand matches a logical partition name
--   in the active IOCDS.
--  </msg>
--	</msgs>

::REQUIRES "HWMCA.CLS"