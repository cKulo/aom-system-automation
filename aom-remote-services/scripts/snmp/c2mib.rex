numeric DIGITS 12
x = '2B0601040102062A020086998eef39'x

	octet = x~substr(1,1)~c2d
	select 
		when octet <= 39 then MIB = '0.'octet
		when octet <= 79 then MIB = '1.'octet-40
		when octet >= 80 then MIB = '2.'octet-80
		otherwise
		end

	integer = ''
	do i = 2 to x~length
		octet = x~substr(i,1)~c2d
		if octet < 128 then do
			if integer = '' then MIB = MIB'.'octet
   		else do
   			integer = integer || octet~d2x(2)~x2b~substr(2)
   			MIB = MIB'.'integer~b2x~x2d
   			integer = ''
   			end
			end
		else do
			integer = integer || octet~d2x(2)~x2b~substr(2)
			end
		end

say MIB