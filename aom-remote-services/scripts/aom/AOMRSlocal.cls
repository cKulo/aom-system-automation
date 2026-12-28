::ROUTINE GetSysName PUBLIC

	use arg ObjectName
	OBJNM = ObjectName~translate
	select
		when OBJNM = 'CPCB PRODB'	then SysName = 'SY1'
		when OBJNM = 'CPCB TESTB'	then SysName = 'SY3'

		when OBJNM = 'PRODB'			then SysName = 'SY1'
		when OBJNM = 'TESTB'			then SysName = 'SY3'

		when OBJNM = 'SYSA'			then SysName = 'SY1'
		when OBJNM = 'SYSB'			then SysName = 'SY2'
		when OBJNM = 'SYSC'			then SysName = 'SY3'
		when OBJNM = 'SYSD'			then SysName = 'SY4'
		when OBJNM = 'SYSE'			then SysName = 'SY5'
		when OBJNM = 'SYSF'			then SysName = 'SY6'

		when OBJNM = 'CPCA PRODA1'	then SysName = 'SY1'
		when OBJNM = 'CPCA PRODA2'	then SysName = 'SY2'
		when OBJNM = 'CPCA TESTA1'	then SysName = 'SY3'
		when OBJNM = 'CPCA TESTA2'	then SysName = 'SY4'

		when OBJNM = 'PRODA1'		then SysName = 'SY1'
		when OBJNM = 'PRODA2'		then SysName = 'SY2'
		when OBJNM = 'TESTA1'		then SysName = 'SY3'
		when OBJNM = 'TESTA2'		then SysName = 'SY4'

		otherwise
		say '+++ Cannot convert Object Name to SysName'
		say '+++ Object Name =' OBJNM
		signal error
		exit
		end
	return SysName
