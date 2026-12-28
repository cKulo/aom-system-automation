/* Rexx

*/
parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

call RxHwmcaDefineVars

parse arg argHMC

HMC. = GetHMCConfig(argHMC)

hmc = .hwmca~new(HMC.HostName,,
                 HMC.CommunityName,,
                 "HWMCA_EVENT_COMMAND_RESPONSE HWMCA_SNMP_VERSION_2",,
                 HMC.ApiTimeOut,,
                 'NOTRACE NOLOG')
rc = hmc~initialize

if RC = HWMCA_DE_NO_ERROR  then do
	OUTPUT.1.DATA = 0
   do 10 until OUTPUT.0 = 0
   	OUTPUT. = hmc~getnext(OUTPUT.1.DATA, 10000)
   	if OUTPUT.0 > 0 then do
   		select 
   			when OUTPUT.2.TYPE = d2x(HWMCA_TYPE_IPADDRESS) then do
               ABCD  = d2x(OUTPUT.2.DATA,8)
               A = x2d(substr(ABCD,1,2))
               B = x2d(substr(ABCD,3,2))
               C = x2d(substr(ABCD,5,2))
               D = x2d(substr(ABCD,7,2))   
               OUTPUT.2.DATA.CONV  = space(A B C D,1,'.')
   				end
   			when OUTPUT.2.TYPE = d2x(HWMCA_TYPE_OBJECTID) then do
   				OUTPUT.2.DATA.CONV = ''
   				do i = 1 to length(OUTPUT.2.DATA)
   					OUTPUT.2.DATA.CONV = OUTPUT.2.DATA.CONV x2d(c2x(substr(OUTPUT.2.DATA,i,1)))
   					end
               OUTPUT.2.DATA.CONV  = space(OUTPUT.2.DATA.CONV,1,'.')
   				end
   			otherwise
   			OUTPUT.2.DATA.CONV = ''
   			end
   --		if length(OUTPUT.1.DATA) > 60 then cont = '..'
   --		                              else cont = '  '
   --		say left(OUTPUT.1.DATA,60)cont left(hmc~GetMIBDescription(OUTPUT.1.DATA),50) right(OUTPUT.2.TYPE,2) OUTPUT.2.DATA OUTPUT.2.DATA.CONV
   		say '++' OUTPUT.1.DATA
   		say '  ' left(hmc~GetMIBDescription(OUTPUT.1.DATA, OUTPUT.2.DATA),60) right(OUTPUT.2.TYPE,2) OUTPUT.2.DATA OUTPUT.2.DATA.CONV
   		
   		MIBid = OUTPUT.1.DATA
   		MIB.MIBid = OUTPUT.2.TYPE || '00'x || OUTPUT.2.DATA || '00'X || OUTPUT.2.DATA.CONV
   		end
   	end
   	
   RC = hmc~terminate
   
   do MIBid over MIB.
   	say MIBid MIB.MIBid
   	end
   	
   call SetMIBs argHMC, MIB.
	end
else do
	say 'HwmcaInitialize failed with RC 'RC
	end
	
	
::REQUIRES 'HWMCA.CLS'
::REQUIRES 'AOMRS.CLS'