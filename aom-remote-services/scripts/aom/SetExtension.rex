/*REXX*/

parse source Src
TRXid = .AOMrsTRX~new(Src)
rc = trace(TRXid~TraceOpt)

Registry = .AOMrsRegistry~new
if Registry~InitCode \= 0 then do
	say 'ERROR  Initialization of WindowsRegistry Class failed'
	return 'ERROR'  -- End of SetExtension
	end

parse arg Group Number

FromNumber = "n/a"
ToNumber = Number~changestr('+43','00')

select 
	when Group = 'ONCALL-AV'   then variableID = '1205'
	when Group = 'ONCALL-MVS'  then variableID = '1201'
	when Group = 'ONCALL-UNIX' then variableID = '1202'
	otherwise
	variableID = .NIL
	end
	
if variableID = .NIL then do
	SetRC = -1
	Msg = 'Extension for Group' Group 'not defined in' Src
	end
else do
   Userid = Registry~GetSettings("Userid")
   Password = Registry~GetSettings("Password")
   SetRC = -1
   
   myIE = .controlledIE~new("InternetExplorer.Application","WITHEVENTS")
   if trace()~pos("I") > 0 then myIE~visible = .true
--   								else myIE~visible = .true
--	myIE~navigate("http://svieipcchds01:8880/AuaAdmin")
-- myIE~navigate("http://svieipcchds01:8880/AuaAdmin/VariablesManager")
	myIE~navigate("http://svieccaws01:8880/AuaAdmin/VariablesManager")
   myIE~wait
   doc = myIE~document
   collFrm = doc~getElementsByName("loginForm")
   frm = collFrm[0]
   if frm = .NIL then do
   	call HttpLogOut
   	collFrm = doc~getElementsByName("loginForm")
   	frm = collFrm[0]
   	end
   if frm >< .NIL then do
   	usr = doc~getElementById("username")
   	pw = doc~getElementById("password")
   	collFrm = doc~getElementsByName("loginForm")
   	usr~value = Userid
   	pw~value = Password
   	collFrm[0]~submit
   	myIE~wait
   	doc = myIE~document
   	end
   
   grpId = doc~getElementById("groupId")
   if grpId >< .NIL then do
   	Frm = doc~getElementById("changeGroupForm")
   	if Frm >< .NIL then do
   		grpId~value = "5017" /*"5001"*/
   		Frm~submit
   		myIE~wait
    
   		doc = myIE~document
   		Frm = doc~getElementById("variablesForm")
   		if Frm >< .NIL then do
   			doc~getElementById('variableID')~value = variableID
   			doc~getElementById('operationParam')~value = 'nav_edit_variable'
   			Frm~submit
   			myIE~wait
   		  
   			doc = myIE~document
   			Frm = doc~getElementById("modifyVariableForm")
   			if Frm >< .NIL then do
   				FromNumber = doc~getElementById('focus')~value
   --					doc~getElementById('focus')~value = ToNumber
   				doc~getElementById('focus')~value = ''
   				do i = 1 to ToNumber~length
   					doc~getElementById('focus')~InsertAdjacentText("beforeEnd", ToNumber~substr(i,1))
   					end
   				doc~getElementById('operationParam')~value = 'nav_ok'
   				Frm~submit
   				myIE~wait
   				
   				Frm = doc~getElementById("variablesForm")
   				if Frm >< .NIL then do
   					doc~getElementById('variableID')~value = variableID
   					doc~getElementById('operationParam')~value = 'nav_view_variable'
   					Frm~submit
   					myIE~wait
   				  
   					doc = myIE~document
   					Frm = doc~getElementById("modifyVariableForm")
   					if Frm >< .NIL then do
   						CurrentNumber = doc~getElementById('focus')~value
   						if ToNumber == CurrentNumber then do
   							SetRC = 1
  							   Msg = 'Extension for Group' Group 'set from' '+43'FromNumber~substr(3) 'to' '+43'ToNumber~substr(3)
   							end 
   						collFrm = doc~getElementsByName("logout")
   						collFrm[0]~submit
   						myIE~wait
   						end
   					end
   				end
   			end
   		end
   	end
   myIE~quit
   end

drop myIE

if TRXid~Mode = 'COMMAND' then do
	say Msg
	return  -- End of SetExtension
	end

return SetRC Msg -- End of SetExtension
  

HttpLogOut:
	collFrm = doc~getElementsByName("logout")
	collFrm[0]~submit
	myIE~wait
	doc = myIE~document

	return

::REQUIRES "AOMRS.CLS"
::REQUIRES "orexxole.cls"
::REQUIRES "oodplain.cls"

::CLASS controlledIE SUBCLASS OLEObject
::METHOD init
  self~block = .true
  forward class(super)
::METHOD block ATTRIBUTE
::METHOD wait
  do until self~block == .false
    call SysSleep 0.2
  end
  return
::METHOD BeforeNavigate2
  self~block = .true
::METHOD DocumentComplete
  self~block = .false

