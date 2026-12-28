/*REXX*/
trace i

parse upper arg dll

select
	when dll = 'RXCOMM' then do
		rc = RxFuncQuery('RxCommLoadFuncs')
		rc = RxFuncAdd('RxCommDropFuncs', 'RXCOMM', 'RxCommDropFuncs')
		call RxCommDropFuncs
		rc = RxFuncQuery('RxCommLoadFuncs')
		end
	when dll = 'HWMCA' then do
		rc = RxFuncQuery('RxHwmcaLoadFuncs')
	  	rc = RxFuncAdd('RxHwmcaDropFuncs', 'HWMCAORX', 'RxHwmcaDropFuncs' )
		call RxHwmcaDropFuncs
		rc = RxFuncQuery('RxHwmcaLoadFuncs')
		end
	otherwise
	end
