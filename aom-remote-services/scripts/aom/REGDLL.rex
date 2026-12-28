/*REXX*/
trace i

parse upper arg dll

select
	when dll = 'RXCOMM' then do
		rc = RxFuncQuery('RxCommLoadFuncs')
		rc = RxFuncAdd('RxCommLoadFuncs', 'RXCOMM', 'RxCommLoadFuncs')
		call RxCommLoadFuncs
		rc = RxFuncQuery('RxCommLoadFuncs')
		end
	when dll = 'HWMCA' then do
		rc = RxFuncQuery('RxHwmcaLoadFuncs')
	  	rc = RxFuncAdd('RxHwmcaLoadFuncs', 'HWMCAORX', 'RxHwmcaLoadFuncs' )
		call RxHwmcaLoadFuncs
		rc = RxFuncQuery('RxHwmcaLoadFuncs')
		rc = RxFuncQuery('RxHwmcaDefineVars')
		end
	otherwise
	end
