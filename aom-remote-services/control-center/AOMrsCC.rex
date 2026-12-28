 /* REXX */

parse source Src
--TRXid = .AOMrsTRX~new(Src,,"NOTRACE")
TRXid = .AOMrsTRX~new(Src)
RC = trace(TRXid~TraceOpt)

call SysCls
say ""
say "AOM Remote Services, Control Center started at" time() "on" GetDate()
say "(c) Copyright 2004, Christian Kulovits"
say ""

AOMRS_SemName = 'AOMrs Control Center'
AOMRS_SemHandle = SysCreateMutexSem(AOMRS_SemName)
RC = SysRequestMutexSem(AOMRS_SemHandle,1)
if RC \= 0 then do
	--	Button = RxMessageBox(TRXid~Exec 'is already active',,
	--								 "AOM Remote Services, Control Center", "OK", "ERROR")
  	say 'Monitored Process already dispatched'
  	call SysSleep(10)
  	exit
	end

--signal on any name CleanUp

.LOCAL["ControlCenter.Config"] = .directory~new
.LOCAL["ControlCenter.Config"]["TRXid"] = TRXid
.LOCAL["ControlCenter.Config"]["RXQ"] = GetSettings('RexxQueuePrefix')
.LOCAL["ControlCenter.Config"]["SmallIcons"] = "AOMrsCCs.bmp"
.LOCAL["ControlCenter.Config"]["SmallIconX"] = 16
.LOCAL["ControlCenter.Config"]["SmallIconY"] = 16
.LOCAL["ControlCenter.Config"]["EntityHeader"] = '1d'x 'Header'
.LOCAL["ControlCenter.Config"]["Token"] = GetUniqueToken('Initialize')
.LOCAL["ControlCenter.Config"]["TreeIndex"] = .directory~new

.LOCAL["ControlCenter.Config"]["ViewToolBar"] = .TRUE
.LOCAL["ControlCenter.Config"]["ViewStatusBar"] = .TRUE
.LOCAL["ControlCenter.Config"]["ViewTree"] = .TRUE
.LOCAL["ControlCenter.Config"]["AdvancedRexxTrace"] = .FALSE
.LOCAL["ControlCenter.Config"]["AdvancedSmsReceive"] = .TRUE
.LOCAL["ControlCenter.Config"]["AdvancedSmsSend"] = .TRUE
.LOCAL["ControlCenter.Config"]["TimeZone"] = '+08'

.LOCAL["AlarmManager.Mobile"] = .directory~new
.LOCAL["Contacts.Users"] = .directory~new
.LOCAL["Contacts.Groups"] = .directory~new
.LOCAL["AlarmManager.Alarms"] = .directory~new
.LOCAL["AlarmManager.Messages"] = .directory~new
.LOCAL["AlarmManager.Policies"] = .directory~new

.LOCAL["ControlCenter.HMCs"] = .directory~new

.LOCAL["ControlCenter.Threads"] = .directory~new

.LOCAL["ControlCenter.iIconFolder"] = 0
.LOCAL["ControlCenter.iIconFolderSelected"] = .LOCAL["ControlCenter.iIconFolder"] + 1
.LOCAL["ControlCenter.iIconUser"] = 5
.LOCAL["ControlCenter.iIconUserSelected"] = .LOCAL["ControlCenter.iIconUser"]
.LOCAL["ControlCenter.iIconUserOnDuty"] = 21
.LOCAL["ControlCenter.iIconGroup"] = 4
.LOCAL["ControlCenter.iIconGroupSelected"] = .LOCAL["ControlCenter.iIconGroup"]
.LOCAL["ControlCenter.iIconGroupOnDuty"] = 22
.LOCAL["ControlCenter.iIconAlarm"] = 6
.LOCAL["ControlCenter.iIconAlarmSelected"] = .LOCAL["ControlCenter.iIconAlarm"]
.LOCAL["ControlCenter.iIconPolicy"] = 6
.LOCAL["ControlCenter.iIconPolicySelected"] = .LOCAL["ControlCenter.iIconPolicy"]
.LOCAL["ControlCenter.iIconHmc"] = 2
.LOCAL["ControlCenter.iIconHmcSelected"] = .LOCAL["ControlCenter.iIconHmc"]
.LOCAL["ControlCenter.iIconContacts"] = 7
.LOCAL["ControlCenter.iIconContactsSelected"] = .LOCAL["ControlCenter.iIconContacts"]+1
.LOCAL["ControlCenter.iIconSeverity"] = 9
.LOCAL["ControlCenter.iIconMessageStatus"] = 14
.LOCAL["ControlCenter.iIconMobile"] = 20
.LOCAL["ControlCenter.iIconMobileSelected"] = .LOCAL["ControlCenter.iIconMobile"]


if stream(.LOCAL["ControlCenter.Config"]["SmallIcons"], "C", "QUERY EXISTS") = "" then do
	call RxFuncAdd InfoMessage, "OODialog", InfoMessage
	call InfoMessage("Data file " .LOCAL["ControlCenter.Config"]["SmallIcons"] " does not exist")
	end

use arg ConfigFile

if arg(1, 'Exists') then do
	c = ConfigFile~left(1)
	if c = '"' | c = "'" then do
		ConfigFile = ConfigFile~substr(2)
		if ConfigFile~right(1) = c then ConfigFile = ConfigFile~left(ConfigFile~length-1)
		end
	if filespec("Name", ConfigFile)~lastpos('.') = 0 then ConfigFile = ConfigFile || '.ccc'
	end
else ConfigFile = ""


MyDialog = .ControlCenterDialog~new(ConfigFile)
if MyDialog~InitCode = 0 then do
--	dlg~LoadItems("AOMrsCC.res", 100)
--	dlg~Execute("SHOWTOP", 100)

	.LOCAL["ControlCenter.Config"]["GSM"] = .MyGSM~new
	GSM = .LOCAL["ControlCenter.Config"]["GSM"]
    
	MyDialog~Execute("SHOWTOP")
	end

MyDialog~deinstall
--ExitProcess(0)

exit 0


CleanUp:

	Button = RxMessageBox("Error" rc "occurred at line" sigl":" errortext(rc) || "a"x || condition("o")~message,,
								 "AOM Remote Services, Control Center", "OK", "ERROR")
	if MyDialog~IsDialogActive then MyDialog~StopIt
	exit


::REQUIRES 'AOMRS.CLS'
::REQUIRES 'GSM.CLS'
--::REQUIRES 'kernel32.cls'

::REQUIRES "RXREGEXP.CLS"
::REQUIRES "OODIALOG.CLS"
::REQUIRES "OODWIN32.CLS"
::REQUIRES "WINSYSTM.CLS"
--::REQUIRES "orexxole.cls" -- required for SetExtension
::REQUIRES "oodplain.cls" -- required for SetExtension



::ROUTINE ExpandContacts

	use arg String, Field, Option   -- ExpandContacts

	TAB = '09'x
	s = 0

	do while String \= ''
		parse var String Key . (TAB) String
		if Key~left(1) = "G" then do
			gStem. = ExpandGroup(Key, Field, Option)
			do g over gStem.
				s = s + 1
				Stem.s = gStem.g
				end
			end
		if Key~left(1) = "U" then do
			Data = GetUserField(Key, Field)
			if Data~length > 0 then do
				s = s + 1
				Stem.s = Data
				end
			end
		end

	return Stem.


::ROUTINE ExpandContactsFromList

	use arg hList, Field, Option   -- ExpandContactsFromList

	TAB = '09'x
	String = ''
	s = 0
	do Item = 0 to hList~Items - 1
		ItemInfo. = hList~ItemInfo(Item, 1)
		String = String || ItemInfo.!TEXT || TAB
		end

	return ExpandContacts(String, Field, Option)


::ROUTINE GetUserField

	use arg Key, Field    -- GetUserField

	Data = ""
	Entity = .LOCAL["Contacts.Users"][Key]
	if Entity \= .NIL then do
		if Entity[Field] \= .NIL then do
			Data = Entity[Field]
			end
		end
 	return Data
 	

::ROUTINE ExpandGroup

	use arg Key, Field, Option   -- ExpandGroup

	Entity = .LOCAL["Contacts.Groups"][Key]
	if Entity \= .NIL then do
   	Members = Entity["!MEMBERS"]
   
   	TAB = '09'x
   	s = 0
   	do while Members \= ''
   		parse var Members MemberKey MemberData (TAB) Members
   		if Entity["!CHECKONDUTY"] = 1 then if MemberData~translate~wordpos("ONDUTY") = 0 then iterate
   		if MemberKey~left(1) = "G" then do
   			gStem. = ExpandGroup(MemberKey, Field, Option)
   			do g over gStem.
   				s = s + 1
   				Stem.s = gStem.g
   				end
   			end
   		if MemberKey~left(1) = "U" then do
   			Data = GetUserField(MemberKey, Field)
   			if Data~length > 0 then do
   				s = s + 1
   				Stem.s = Data
   				end
   			end
   		end
   	end
	
	return Stem.


::ROUTINE Key2Num

	parse arg String

	NumPad = '11222233334444555566667777788889999900'
	KeyPad = '1.2ABC3DEF4GHI5JKL6MNO7PQRS8TUV9WXYZ0 '
	TAB = '09'x

	return String~translate~translate(NumPad, KeyPad)


::ROUTINE GetUserKeyByNumber

	use arg !OA

	Collections = .LOCAL["Contacts.Users"]
	do Key over Collections
		Entity = Collections[Key]
		if Entity["!HOMEMOBILE"]~space(0) == !OA,
		 | Entity["!BUSINESSMOBILE"]~space(0) == !OA then return Key
		end
 	
 	return .NIL
 	

::ROUTINE GetUserKeyByName

	use arg UserName

	Collections = .LOCAL["Contacts.Users"]
	do Key over Collections
		Entity = Collections[Key]
		if Entity["!NICKNAME"] = UserName then return Key
		end
 	
 	return .NIL
 	

::ROUTINE GetGroupKeyByName

	use arg GroupName

	Collections = .LOCAL["Contacts.Groups"]
	do Key over Collections
		Entity = Collections[Key]
		if Entity["!NAME"] = GroupName then return Key
		end
 	
 	return .NIL
 	

::ROUTINE GetCmdFromMessage

	use arg MSG.

	ValidCmds = "ACK ACQ ALARM CHG CMD END EQC NAK PIN PING RESUME SUSPEND"
	
	MSG.!PIN = ''
	MSG.!PIN2 = ''
	MSG.!CMD = ''

	if MSG.!UD~word(1)~left(1) = "(" & MSG.!UD~word(1)~right(1) = ")" then do
  		-- remove PIN code from message
		MSG.!PIN = MSG.!UD~word(1)~substr(2)
		MSG.!PIN = MSG.!PIN~left(MSG.!PIN~length-1)
		MSG.!UD = "(pin)" MSG.!UD~subword(2)
		
     	if ValidCmds~wordpos(MSG.!UD~word(2)~translate) > 0 then do
     		MSG.!CMD = MSG.!UD~word(2)~translate
      	if MSG.!CMD = "PIN" then do
      		MSG.!PIN2 = MSG.!UD~word(3)
      		MSG.!UD = MSG.!UD~subword(1,2) '(pin2)' MSG.!UD~subword(4)
      		end
      	end
		end
		
 	return MSG.
 	

::ROUTINE AddSmsStatusReport

	use arg MSG.

	Collection =.LOCAL["AlarmManager.Messages"]
	
	do Entity over Collection
		if Collection[Entity]["!QTYPE"] \= "Sent" then iterate
		if Collection[Entity]["!MR"] = MSG.!MR then do
			Collection[Entity]["!CDS"] = MSG.!STRING
			Collection[Entity]["!STATUS"] = "Delivered"
			return 1
			end
		end
		
 	return 0
 	

::ROUTINE GetUniqueToken

	use arg Option
	
	numeric digits 12
	
	if Option~translate~wordpos('INITIALIZE') > 0 then do
		days = date('B')
		days = days - date('B','20040101','S')
		seconds = days*24*60*60
		Token = (seconds + time('S')) * 100
		
		end
	else do
		.LOCAL["ControlCenter.Config"]["Token"] = .LOCAL["ControlCenter.Config"]["Token"] + 1
		Token = .LOCAL["ControlCenter.Config"]["Token"]
		end
	
	return Token


::ROUTINE GetTimeStamp

	return date("O")", "time("L")~left(8).LOCAL["ControlCenter.Config"]["TimeZone"]



::ROUTINE SortListByColumn

	use arg cList, SortByCol, SortDirection


	cList~Deselect(cList~Selected)
	Columns = -1
	do until ColumnInfo. = -1 | ColumnInfo.!TEXT = "INTERNALLVCOLINFO.!TEXT"
		Columns = Columns + 1
		ColumnInfo. = cList~ColumnInfo(Columns)
		end

	ListItem.0 = cList~Items
	ListItem.0.0 = Columns

	do i = 1 to ListItem.0
		do c = 1 to Columns
			if c > 1 then ListItem.i.c.!TEXT = cList~ItemText(i-1, c-1)
			else do
				ItemInfo. = cList~ItemInfo(i-1, c-1)
				ListItem.i.c.!IMAGE = ItemInfo.!IMAGE
				ListItem.i.c.!TEXT = ItemInfo.!TEXT
				end
			if c = SortByCol + 1 then do
				Stem.i.!KEY = ListItem.i.c.!TEXT
				Stem.i.!ITEM = i
				end
			if Stem.i.!TEXT~length = 0 then Stem.i.!TEXT = " "
			end
		end

	Stem.0 = ListItem.0

	do i = Stem.0 - 1 to 1 by -1 until ok
		ok = 1
		do j = 1 to i
			k = j + 1
			if Stem.j.!KEY > Stem.k.!KEY then do
				ok=0
				Stem.0.!KEY = Stem.j.!KEY
				Stem.0.!ITEM = Stem.j.!ITEM
				Stem.j.!KEY = Stem.k.!KEY
				Stem.j.!ITEM = Stem.k.!ITEM
				Stem.k.!KEY = Stem.0.!KEY
				Stem.k.!ITEM = Stem.0.!ITEM
				end
			end
		end

	if SortDirection~left(1)~translate = "A" then do
		first = 1
		last = Stem.0
		step = 1
--		ColumnText = '30'x
		end
	else do
		first = Stem.0
		last = 1
		step = -1
--		ColumnText = '31'x
		end


	i = 0
	do s = first to last by step
		l = Stem.s.!ITEM
		cList~Modify(i, 0, ListItem.l.1.!TEXT, ListItem.l.1.!IMAGE)
		do c = 2 to ListItem.0.0
			cList~SetItemText(i, c-1, ListItem.l.c.!TEXT)
			end
		i = i + 1
		end

	return 0


::ROUTINE QueryProcess

	return SysQueryProcess("PID") SysQueryProcess("PPRIO") SysQueryProcess("PTIME") SysQueryProcess("TID") SysQueryProcess("TPRIO") SysQueryProcess("TTIME")


::ROUTINE AddThreadToDirectory

	parse arg MethodName
	Collection = .LOCAL["ControlCenter.Threads"]
	Key = SysQueryProcess("TID")
	if \Collection~HasEntry(Key) then Collection[Key] = .directory~new
	Entity = Collection[Key]
	
	Entity["Method"] = MethodName
	Entity["PID"] = SysQueryProcess("PID")
	Entity["PPRIO"] = SysQueryProcess("PPRIO")
	Entity["PTIME"] = SysQueryProcess("PTIME")
	Entity["TID"] = Key
	Entity["TPRIO"] = SysQueryProcess("TPRIO")
	Entity["TTIME"] = SysQueryProcess("TTIME")
	

::ROUTINE RemoveThreadFromDirectory

	Collection = .LOCAL["ControlCenter.Threads"]
	Key = SysQueryProcess("TID")
	if Collection~HasEntry(Key) then Collection~Remove(Key)


::ROUTINE SetTimer

-- This routine is only required due to memory leaks i cannot fix!! whenever a subdialog was
-- started or a GSM message is received, the number of handles is increased but never decreased.

	use arg target
	
	qCMD = .message~new(target, 'SaveAndExit', 'I')
	return .alarm~new('23:59:59', qCMD)


::ROUTINE SetExtension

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
      SetRC = -1
      
      myIE = .controlledIE~new("InternetExplorer.Application","WITHEVENTS")
      if trace()~pos("I") > 0 then myIE~visible = .true
   --   								else myIE~visible = .true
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
      	usr~value = GetSettings("Userid")
      	pw~value = GetSettings("Password")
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
     							   Msg = '+43'FromNumber~substr(3) '+43'ToNumber~substr(3)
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
   
   return SetRC Msg -- End of SetExtension
     

HttpLogOut:
	
	collFrm = doc~getElementsByName("logout")
	collFrm[0]~submit
	myIE~wait
	doc = myIE~document

	return

::CLASS controlledIE SUBCLASS OLEObject -- required for SetExtension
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


::CLASS ControlCenterDialog SUBCLASS UserDialog INHERIT AdvancedControls MessageExtensions VirtualKeyCodes

::METHOD DefaultName ATTRIBUTE
::METHOD CursorShape ATTRIBUTE
::METHOD CurrentControl ATTRIBUTE
::METHOD SelectedTreeItemType ATTRIBUTE
::METHOD ConfigFile ATTRIBUTE


::METHOD Init

	expose GLB. dlg.

	self~DefaultName = 'The ControlCenterDialog class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

--	self~Cursor_AppStarting
	parse source Src
	parse var Src Environment Mode Path

	use arg ConfigFile

	if ConfigFile \= "" then do
		self~ConfigFile = ConfigFile
		GLB.ReadConfigfile = .TRUE
		end
	else do
		self~ConfigFile = filespec('Drive',Path) || filespec('Path',Path) || '*.CCC'
		GLB.ReadConfigfile = .FALSE
		end

	GLB.DataHasChanged = .FALSE
	GLB.DialogTitle = "AOM Remote Services, Control Center"
	GLB.MobileIsAvailable = .FALSE

	GLB.Registry = .WindowsRegistry~new
	if GLB.Registry~InitCode \= 0 then do
		say 'Windows Registry services failed'
		return 8
		end
	GLB.RegistryRoot = "SOFTWARE\AOM Remote Services"
	GLB.EntityHeader = .LOCAL["ControlCenter.Config"]["EntityHeader"]

	.LOCAL["ControlCenter.Config"]["MainDialog"] = self

	GLB.StopActivities = .FALSE
	GLB.StopReceiveMessages = .FALSE
	GLB.StopSendMessages = .FALSE
	GLB.SendMessagesIsActive = .FALSE
	GLB.ReadMessagesIsActive = .FALSE
	GLB.MonitorModemIsActive = .FALSE

	self~CurrentControl = .Nil
	self~SelectedTreeItemType = .Nil


	self~init:super()

	dlg.x = 10
	dlg.y = 35
	dlg.cx = 520
	dlg.cy = 300

	InitRet = self~Create(dlg.x, dlg.x, dlg.cx, dlg.cy,,
								GLB.DialogTitle,,
								"VISIBLE THICKFRAME NOTMODAL MINIMIZEBOX MAXIMIZEBOX",,
								,,
								 "ARIAL", 8)


--	self~ConnectTreeNotify(dlg.idTree, "EXPANDING","OnTreeExpanding")
	self~ConnectTreeNotify(dlg.idTree, "DEFAULTEDIT")
	self~ConnectTreeNotify(dlg.idTree, "BEGINDRAG", "DefTreeDragHandler")
	self~ConnectTreeNotify(dlg.idTree, "SELCHANGING","OnTreeSelChanging")
	self~ConnectTreeNotify(dlg.idTree, "KEYDOWN","OnTreeKeyDown")
	self~ConnectCommonNotify(dlg.idTree, "DBLCLK", "OnTreeDoubleClick")
	self~ConnectCommonNotify(dlg.idTree, "RCLICK", "OnTreeRightClick")

--	self~ConnectCommonNotify(dlg.idSeparatorY, "GOTFOCUS", "OnSeparatorGotFocus")
--	self~ConnectCommonNotify(dlg.idSeparatorY, "LOSTFOCUS", "OnSeparatorLostFocus")
--	self~ConnectCommonNotify(dlg.idSeparatorY, "CLICK", "OnSeparatorClick")

	Lists = .array~of(dlg.idMobileList,,
							dlg.idUserList,,
							dlg.idUserDetailList,,
							dlg.idGroupList,,
							dlg.idGroupDetailList,,
							dlg.idAlarmList,,
							dlg.idMessageList,,
							dlg.idInboxList,,
							dlg.idOutboxList,,
							dlg.idSentList,,
							dlg.idDeletedList,,
							dlg.idPolicyList,,
							dlg.idHmcList)

	do idList over Lists
		self~ConnectListNotify(idList, 	"COLUMNCLICK", "OnListColumnClick")
		self~ConnectListNotify(idList, 	"KEYDOWN", 		"OnListKeyDown")
		self~ConnectCommonNotify(idList, "DBLCLK", 		"OnListDoubleClick")
		self~ConnectCommonNotify(idList, "RCLICK", 		"OnListRightClick")
		end

	self~ConnectResize('OnSize')
	self~Cursor_Arrow

	return InitRet


::METHOD CheckMenuItem
	use arg id
	mb = .LOCAL["ControlCenter.Config"]["MenuBar"]
	if mb \= .nil then rc = mb~check(id)
	return 0

::METHOD UncheckMenuItem
	use arg id
	mb = .LOCAL["ControlCenter.Config"]["MenuBar"]
	if mb \= .nil then rc = mb~uncheck(id)
	return 0

::METHOD GetMenuItemState
	use arg id
	mb = .LOCAL["ControlCenter.Config"]["MenuBar"]
	if mb \= .nil then do
		if mb~isChecked(id) then return "CHECKED"
		end
	return "UNCHECKED"

::METHOD IsMenuItemChecked
	use arg id
	mb = .LOCAL["ControlCenter.Config"]["MenuBar"]
	if mb \= .nil then do
		if mb~isChecked(id) == .true then return 1
		end
	return 0


::METHOD SetMenuItemRadio
	use arg idStart, idEnd, idCheck
	mb = .LOCAL["ControlCenter.Config"]["MenuBar"]
	if mb \= .nil then mb~checkRadio(idStart, idEnd, idCheck)
	return 0

::METHOD EnableMenuItem
	use arg id
	mb = .LOCAL["ControlCenter.Config"]["MenuBar"]
	if mb \= .nil then mb~enable(id)
	return 0

::METHOD DisableMenuItem
	use arg id
	mb = .LOCAL["ControlCenter.Config"]["MenuBar"]
	if mb \= .nil then mb~disable(id)
	return 0



::METHOD uninit

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)


::METHOD DefineDialog

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	forward class(super) continue

	dlg.idOK = 1
	dlg.idCancel = 2

	dlg.idFileNew =					1001
	dlg.idFileOpen =					1002
	dlg.idFileClose =					1018
	dlg.idFileSave =					1003
	dlg.idFileSaveAs =				1004
	dlg.idFileAddMobile =			1005
	dlg.idFileAddAlarm =				1006
	dlg.idFileAddUser =				1007
	dlg.idFileAddGroup =				1008
	dlg.idFileAddMessage =			1009
	dlg.idHoldMessage =				1010
	dlg.idReleaseMessage =			1011
	dlg.idUndeleteMessage =			1012
	dlg.idEmptyDeletedFolder =		1013
	dlg.idFileAddPolicy =			1014
	dlg.idFileAddTrap =				1015
	dlg.idFileAddHmc =				1016
	dlg.idFileExit =					1017
	dlg.idViewToolBar =				1200
	dlg.idViewStatusBar =			1201
	dlg.idViewTree =					1202
	dlg.idViewLargeIcon =			1203
	dlg.idViewSmallIcon =			1204
	dlg.idViewList =					1205
	dlg.idViewDetails =				1206
	dlg.idViewRefresh =				1207
	dlg.idAdvancedRexxTrace	=		1300
	dlg.idAdvancedGSMSettings =	1301
	dlg.idAdvancedSendSMS =			1302
	dlg.idAdvancedAtCommand =		1303
	dlg.idAdvancedShowDirectory =	1304
	dlg.idAdvancedSmsSend =			1305
	dlg.idAdvancedSmsReceive =		1306
	dlg.idHelpIndex =					1990
	dlg.idHelpContent =				1991
	dlg.idHelpAbout =					1992

	dlg.idSeparatorX =				298
	dlg.idSeparatorY =				299
	dlg.idTree  =						300
--	dlg.idList  =						400
	dlg.idUserList  =					401
	dlg.idGroupList  =				402
	dlg.idPolicyList  =				403
	dlg.idHmcList  =					404
	dlg.idQueueList  =				405
	dlg.idThreadList  =				406
	dlg.idPoolList  =					407
	dlg.idGroupDetailList =			408
	dlg.idUserDetailList =			409
	dlg.idAlarmList =					410
	dlg.idMessageList =				411
	dlg.idInboxList =					412
	dlg.idOutboxList =				413
	dlg.idSentList =					414
	dlg.idDeletedList =				415
	dlg.idLog =							416
	dlg.idMobileList =				417

	dlg.idStatusPortName =			500
	dlg.idStatusDTR =					501
	dlg.idStatusDSR =					502
	dlg.idStatusCTS =					503
	dlg.idStatusRLSD =				504
	dlg.idStatusERR =					505
	dlg.idStatusRING =				506
	
	dlg.idStatusRSS0 = 				510
	dlg.idStatusRSS1 = 				511
	dlg.idStatusRSS2 = 				512
	dlg.idStatusRSS3 = 				513
	dlg.idStatusRSS4 = 				514
	dlg.idStatusRSS5 = 				515

	--    self~DefineDialog:super








	self~AddGrayRect(0, 0, dlg.cx, 1,, dlg.idSeparatorX)
	self~AddTreeControl(dlg.idTree, "Tree", 0, 5, dlg.cx/4, dlg.cy-5, "ATROOT BUTTONS LINES HSCROLL SHOWSELALWAYS")
--	self~AddListControl(dlg.idSeparatorY,, dlg.cx/4-5, 5, 4, dlg.cy-5, "BORDER", )
--	self~AddGrayRect(dlg.cx/4-5, 5, 4, dlg.cy-5, "BORDER", dlg.idSeparatorY)

--	self~AddListControl(dlg.idUserList,,	dlg.cx/3, 5, dlg.cx/3*2, dlg.cy-5,"HIDDEN REPORT HSCROLL VSCROLL SHOWSELALWAYS")

	self~AddListControl(dlg.idMobileList,,	0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idUserList,,	0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idGroupList,,	0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idAlarmList,,	0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idPolicyList,,	0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idHmcList,,		0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idQueueList,,	0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idThreadList,,	0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idPoolList,,	0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idUserDetailList,,	0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idGroupDetailList,,	0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idMessageList,,		0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idInboxList,,			0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idOutboxList,,			0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idSentList,,		0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idDeletedList,,		0,0,0,0,"HIDDEN ASCENDING REPORT HSCROLL VSCROLL SHOWSELALWAYS")

	self~AddEntryLine(dlg.idLog,,	 0, 0, 0, 0, "MULTILINE READONLY AUTOSCROLLH HSCROLL AUTOSCROLLV VSCROLL")

--	self~AddBlackRect( 60, dlg.cy-10, 12, 8,, dlg.idStatusDTR)
--	self~AddBlackRect( 80, dlg.cy-10, 12, 8,, dlg.idStatusDSR)
--	self~AddBlackRect(100, dlg.cy-10, 12, 8,, dlg.idStatusCTS)
--	self~AddBlackRect(120, dlg.cy-10, 12, 8,, dlg.idStatusRLSD)
--	self~AddBlackRect(140, dlg.cy-10, 12, 8,, dlg.idStatusERR)
--	self~AddBlackRect(160, dlg.cy-10, 12, 8,, dlg.idStatusRING)
	
	self~AddText( 60, dlg.cy-10, 18, 8,"DTR", "CENTER", dlg.idStatusDTR)
	self~AddText( 80, dlg.cy-10, 18, 8,"DSR", "CENTER", dlg.idStatusDSR)
	self~AddText(100, dlg.cy-10, 18, 8,"CTS", "CENTER", dlg.idStatusCTS)
	self~AddText(120, dlg.cy-10, 18, 8,"RLSD", "CENTER", dlg.idStatusRLSD)
	self~AddText(140, dlg.cy-10, 18, 8,"ERR", "CENTER", dlg.idStatusERR)
	self~AddText(160, dlg.cy-10, 18, 8,"RING", "CENTER", dlg.idStatusRING)

	self~AddText(10, dlg.cy-10, 8, 4,"0", "BORDER", dlg.idStatusRSS0)
	self~AddText(15, dlg.cy-10, 8, 4,"1", "BORDER", dlg.idStatusRSS1)
	self~AddText(20, dlg.cy-10, 8, 4,"2", "BORDER", dlg.idStatusRSS2)
	self~AddText(25, dlg.cy-10, 8, 4,"3", "BORDER", dlg.idStatusRSS3)
	self~AddText(30, dlg.cy-10, 8, 4,"4", "BORDER", dlg.idStatusRSS4)
	self~AddText(35, dlg.cy-10, 8, 4,"5", "BORDER", dlg.idStatusRSS5)


::METHOD InitDialog

	expose GLB. dlg.

	RC = trace(GLB.TraceOpt)

	InitDlgRet = self~InitDialog:super
	
	menuBar = .UserMenuBar~new(100, , , .false)

	menuBar~addPopup(9001, "&File")
		menuBar~addItem(dlg.idFileNew, "&New")
		menuBar~addItem(dlg.idFileOpen, "&Open...")
		menuBar~addItem(dlg.idFileClose, "&Close...")
		menuBar~addItem(dlg.idFileSave, "&Save")
		menuBar~addItem(dlg.idFileSaveAs, "Save &As...")
		menuBar~addSeparator(9201)
		menuBar~addPopup(9101, "&Settings")
			menuBar~addItem(dlg.idFileAddMobile, "Add &Mobile...", "END")
		menuBar~addPopup(9103, "Alarm &Manager")
			menuBar~addItem(dlg.idFileAddAlarm, "Add &Alarm...")
			menuBar~addPopup(9102, "Add &Contacts")
				menuBar~addItem(dlg.idFileAddUser, "Add &User...")
				menuBar~addItem(dlg.idFileAddGroup, "Add &Group...", "END")
			menuBar~addItem(dlg.idFileAddMessage, "Add &Message...")
			menuBar~addItem(dlg.idFileAddPolicy, "Add &Policy...")
			menuBar~addSeparator(9202)
			menuBar~addItem(dlg.idHoldMessage, "&Hold Message")
			menuBar~addItem(dlg.idReleaseMessage, "&Release Message")
			menuBar~addItem(dlg.idUndeleteMessage, "&Undeleted Message")
			menuBar~addItem(dlg.idEmptyDeletedFolder, "&Empty ""Deleted Message"" Folder", "END")
		menuBar~addItem(dlg.idFileAddTrap, "Add &Trap...")
		menuBar~addItem(dlg.idFileAddHmc, "Add &HMC...")
		menuBar~addSeparator(9203)
		menuBar~addItem(dlg.idFileExit, "E&xit", "END")

	menuBar~addPopup(9002, "&View")
		menuBar~addItem(dlg.idViewToolBar, "&Tool Bar", "CHECK")
		menuBar~addItem(dlg.idViewStatusBar, "&Status Bar", "CHECK")
		menuBar~addItem(dlg.idViewTree, "&Tree", "CHECK")
		menuBar~addSeparator(9204)
		menuBar~addItem(dlg.idViewLargeIcon, "Large Icon", "CHECK RADIO")
		menuBar~addItem(dlg.idViewSmallIcon, "Small Icon", "CHECK RADIO")
		menuBar~addItem(dlg.idViewList, "List", "CHECK RADIO")
		menuBar~addItem(dlg.idViewDetails, "Details", "CHECK RADIO")
		menuBar~addSeparator(9205)
		menuBar~addItem(dlg.idViewRefresh, "Refresh", "END")

	menuBar~addPopup(9003, "&Advanced")
		menuBar~addItem(dlg.idAdvancedRexxTrace, "REXX &Trace", "CHECK")
		menuBar~addItem(dlg.idAdvancedSmsSend, "SMS &Send", "CHECK")
		menuBar~addItem(dlg.idAdvancedSmsReceive, "SMS &Receive", "CHECK")
		menuBar~addSeparator(9206)
		menuBar~addItem(dlg.idAdvancedGSMSettings, "&GSM Settings...")
		menuBar~addItem(dlg.idAdvancedSendSMS, "Send SMS...")
		menuBar~addItem(dlg.idAdvancedAtCommand, "Issue AT Commands...")
		menuBar~addItem(dlg.idAdvancedShowDirectory, "Show Directory...", "END")

	menuBar~addPopup(9004, "&Help", "END")
		menuBar~addItem(dlg.idHelpIndex, "&Index...")
		menuBar~addItem(dlg.idHelpContent, "&Content...")
		menuBar~addSeparator(9207)
		menuBar~addItem(dlg.idHelpAbout, "&About", "END")

	if \ menuBar~complete then
		say 'Menu error:' .SystemErrorCode SysGetErrortext(.SystemErrorCode)
	else do
		.LOCAL["ControlCenter.Config"]["MenuBar"] = menuBar
		end

	
	self~ViewDetails

--	if trace()~pos("O") = 0 then self~CheckMenuItem(dlg.idAdvancedRexxTrace)

	cTree = self~GetTreeControl(dlg.idTree)
	if cTree \= .Nil then do

		cTree~SetImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
							 .LOCAL["ControlCenter.Config"]["SmallIconX"],,
							 .LOCAL["ControlCenter.Config"]["SmallIconY"])
		dlg.hTreeRoot 				= cTree~Add("Automated Operation Methods, Remote Services", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "EXPANDED", 1)
		dlg.hTreeSettings 		= cTree~Add(, "Settings", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 1)
		dlg.hTreeMobile	 		= cTree~Add(, , "GSM Modem", .LOCAL["ControlCenter.iIconMobile"], .LOCAL["ControlCenter.iIconMobileSelected"], "", 0)
		dlg.hTreeAlarmManager 	= cTree~Add(, "Alarm Manager", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeAlarm		 		= cTree~Add(, , "Alarms", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeContacts 		= cTree~Add(, , "Contacts", .LOCAL["ControlCenter.iIconContacts"], .LOCAL["ControlCenter.iIconContactsSelected"], "", 1)
		dlg.hTreeUser 				= cTree~Add(, , , "Users", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeGroup 			= cTree~Add(, , , "Groups", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeLog				= cTree~Add(, , "Log", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeMessage			= cTree~Add(, , "Messages", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 1)
		dlg.hTreeInbox				= cTree~Add(, , , "Inbox", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeOutbox			= cTree~Add(, , , "Outbox", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeSent				= cTree~Add(, , , "Sent Items", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeDeleted			= cTree~Add(, , , "Deleted Items", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreePolicy 			= cTree~Add(, , "Policies", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeTraps 			= cTree~Add(, "Automation Traps", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 1)
		dlg.hTreeCommandTraps 	= cTree~Add(, , "Command Traps", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeMessageTraps 	= cTree~Add(, , "Message Traps", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeTimedTraps 		= cTree~Add(, , "Timed Traps", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeHMC 				= cTree~Add(, "Hardware Management Consoles", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeQueues 			= cTree~Add(, "REXX Queues", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeThreads 			= cTree~Add(, "Threads", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 1)
		dlg.hTreeControlCenter	= cTree~Add(, , "ControlCenter", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeDispatcher 		= cTree~Add(, , "Dispatcher", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreeLogger 			= cTree~Add(, , "Logger", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)
		dlg.hTreePools 			= cTree~Add(, "Variable Pools", .LOCAL["ControlCenter.iIconFolder"], .LOCAL["ControlCenter.iIconFolderSelected"], "", 0)

		end

	self~GetEditControl(dlg.idLog)~Hide

	cTree = self~GetTreeControl(dlg.idTree)
	cTree~select(cTree~Root)

	self~InitDirectories
	self~GetThreadsFromWinMgmt

	if GLB.ReadConfigfile then do
		self~ReadConfigFile
		GLB.ReadConfigfile = .FALSE
		end
	self~ApplySettings

	RXQ = GetSettings('RexxQueuePrefix')

	GLB.ExternalQueue = .AOMrsQueue~new(.LOCAL["ControlCenter.Config"]["TRXid"], RXQ"CC")
	self~ManageExternalQueue

--	GLB.Timer = SetTimer(self)

--	self~SetMenuItemRadio(dlg.idViewLargeIcon, dlg.idViewDetails, dlg.idViewDetails)
	
	return InitDlgRet


::METHOD OnInitMenuOnce
	self~KillTimer(9999)
	.LOCAL["ControlCenter.Config"]["MenuBar"]~attachTo(self)


::METHOD AttachMenuAsync unguarded
	reply
	call SysSleep 0.5
	menuBar = .ScriptMenuBar~new("AOMrsCC.rc", 100)
	call Win32SetMenu self~hwnd, menuBar~handle
	call Win32DrawMenuBar self~hwnd
	self~menuBar = menuBar
--	self~SetMenuItemRadio(dlg.idViewLargeIcon, dlg.idViewDetails, dlg.idViewDetails)



::METHOD ApplySettings UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	reply
	call AddThreadtoDirectory "ApplySettings"
	
	Collection = .LOCAL["ControlCenter.Config"]
	
	self~ViewToolBar(dlg.idViewToolBar,,Collection["ViewToolBar"])
	self~ViewStatusBar(dlg.idViewStatusBar,,Collection["ViewStatusBar"])
	self~ViewTree(dlg.idViewTree,,Collection["ViewTree"])
	self~AdvancedRexxTrace(dlg.idAdvancedRexxTrace,,Collection["AdvancedRexxTrace"])
	self~AdvancedSmsReceive(dlg.idAdvancedSmsReceive,,Collection["AdvancedSmsReceive"])
	self~AdvancedSmsSend(dlg.idAdvancedSmsSend,,Collection["AdvancedSmsSend"])

	if GLB.MobileIsAvailable then self~InitGsmModem

	call RemoveThreadFromDirectory
	mb = .LOCAL["ControlCenter.Config"]["MenuBar"]
	mb~attachTo(self)

	/* File Menu */
	mb~connectCommandEvent(dlg.idFileNew, "FileNew")
	mb~connectCommandEvent(dlg.idFileOpen, "FileOpen")
	mb~connectCommandEvent(dlg.idFileClose, "FileClose")
	mb~connectCommandEvent(dlg.idFileSave, "FileSave")
	mb~connectCommandEvent(dlg.idFileSaveAs, "FileSaveAs")
	mb~connectCommandEvent(dlg.idFileAddMobile, "AddMobile")
	mb~connectCommandEvent(dlg.idFileAddAlarm, "AddAlarm")
	mb~connectCommandEvent(dlg.idFileAddUser, "AddUser")
	mb~connectCommandEvent(dlg.idFileAddGroup, "AddGroup")
	mb~connectCommandEvent(dlg.idFileAddMessage, "AddMessage")
	mb~connectCommandEvent(dlg.idFileAddPolicy, "AddPolicy")
	mb~connectCommandEvent(dlg.idHoldMessage, "HoldMessage")
	mb~connectCommandEvent(dlg.idReleaseMessage, "ReleaseMessage")
	mb~connectCommandEvent(dlg.idUndeleteMessage, "UndeleteMessage")
	mb~connectCommandEvent(dlg.idEmptyDeletedFolder, "EmptyDeletedFolder")
	mb~connectCommandEvent(dlg.idFileAddTrap, "AddTrap")
	mb~connectCommandEvent(dlg.idFileAddHmc, "AddHmc")
	mb~connectCommandEvent(dlg.idFileExit, "OK")

	/* View Menu */
	mb~connectCommandEvent(dlg.idViewToolBar, "ViewToolBar")
	mb~connectCommandEvent(dlg.idViewStatusBar, "ViewStatusBar")
	mb~connectCommandEvent(dlg.idViewTree, "ViewTree")
	mb~connectCommandEvent(dlg.idViewLargeIcon, "ViewLargeIcon")
	mb~connectCommandEvent(dlg.idViewSmallIcon, "ViewSmallIcon")
	mb~connectCommandEvent(dlg.idViewList, "ViewList")
	mb~connectCommandEvent(dlg.idViewDetails, "ViewDetails")
	mb~connectCommandEvent(dlg.idViewRefresh, "ViewRefresh")

	/* Advanced Menu */
	mb~connectCommandEvent(dlg.idAdvancedRexxTrace, "AdvancedRexxTrace")
	mb~connectCommandEvent(dlg.idAdvancedSmsSend, "AdvancedSmsSend")
	mb~connectCommandEvent(dlg.idAdvancedSmsReceive, "AdvancedSmsReceive")
	mb~connectCommandEvent(dlg.idAdvancedGSMSettings, "AdvancedGSMSettings")
	mb~connectCommandEvent(dlg.idAdvancedSendSMS, "AdvancedSendSms")
	mb~connectCommandEvent(dlg.idAdvancedAtCommand, "AdvancedAtCommand")
	mb~connectCommandEvent(dlg.idAdvancedShowDirectory, "AdvancedShowDirectory")

	/* Help Menu */
	mb~connectCommandEvent(dlg.idHelpIndex, "HelpIndex")
	mb~connectCommandEvent(dlg.idHelpContent, "HelpContent")
	mb~connectCommandEvent(dlg.idHelpAbout, "HelpAbout")




/* track and display the notification messages */
/* uncomment this if you want to get the notification messages and their parameters displayed */

::METHOD HandleMessages
  msg = self~PeekDialogMessage
  if msg \= "" then say msg
  forward class(super)


::METHOD OK

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg id

	self~OK:super()

	if GLB.DataHasChanged then do
		Button = self~FileHasChanged
		select
			when Button = 6 then do    -- Yes Button
				RC = self~FileSave
				self~finished = RC
				end
			when Button = 7 then do    -- No Button
				self~finished = 1
				end
			otherwise
			self~finished = 0
			end
		end

	return self~finished


::METHOD CANCEL

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg id

	self~CANCEL:super()
	self~finished = self~OK

	return self~finished


::METHOD Leaving

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	GLB.StopActivities = .TRUE
	GLB.DataHasChanged = .FALSE

	GSM = .LOCAL["ControlCenter.Config"]["GSM"]
	GSM~Terminate
	GLB.MobileIsAvailable = .FALSE
	
	Data.1 = ''
	GLB.ExternalQueue~QueueAOMrsQueue(, 0,, Data., 'STOP')
--	GLB.Timer~cancel



::METHOD SaveAndExit

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~FileSave
	self~OK
	
	
::METHOD FileNew

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	if GLB.DataHasChanged then do
		if self~FileHasChanged = 6 then do    -- Yes Button
			if \self~FileSave then return
			end
		end

	ConfigFile = filespec('path',self~ConfigFile) || '*.CCC'
	self~SetTitle(GLB.DialogTitle ||  "  -  [" || self~ConfigFile || "]")

	GLB.StopActivities = .FALSE


::METHOD FileOpen

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	if GLB.DataHasChanged then do
		if self~FileHasChanged = 6 then do    -- Yes Button
			if \self~FileSave then return
			end
		end

	ConfigFile = filespec('path',self~ConfigFile) || '*.CCC'
	ConfigFile = self~FileNameDialog(self~ConfigFile, 'LOAD')
	if ConfigFile \= '' then do
		self~ConfigFile = ConfigFile
		self~ReadConfigFile
		self~ApplySettings
		end

	GLB.StopActivities = .FALSE


::METHOD FileClose

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	GLB.StopActivities = .TRUE

	GSM = .LOCAL["ControlCenter.Config"]["GSM"]
	GSM~Terminate
	GLB.MobileIsAvailable = .FALSE
	
	if GLB.DataHasChanged then do
		if self~FileHasChanged = 6 then do    -- Yes Button
			if \self~FileSave then return
			end
		GLB.DataHasChanged = .FALSE
		end

	self~Reset


::METHOD FileSave

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	FileSave = 0
	Name = filespec('name',self~ConfigFile)
	if Name = "" | Name = '*.CCC' then do 
		FileSaved = self~FileSaveAs
		end

	else do
		FileSaved = self~WriteConfigFile
		GLB.DataHasChanged = .FALSE
		end
	
	return FileSaved


::METHOD FileSaveAs

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	ConfigFile = filespec('path',self~ConfigFile) || '*.CCC'

	ConfigFile = self~FileNameDialog(self~ConfigFile, 'SAVE')
	if ConfigFile \= '' & ConfigFile \= 0 then do
		self~ConfigFile = ConfigFile
		FileSaved = self~WriteConfigFile
		GLB.DataHasChanged = .FALSE
		self~SetTitle(GLB.DialogTitle ||  "  -  [" || self~ConfigFile || "]")
		end
	else FileSaved = 0
	
	return FileSaved



::METHOD ViewToolBar

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)
	
	use arg dlgId, void, Checked

--	if arg(3, "Exists") then do
--		if Checked = .TRUE | Checked = .FALSE then Checked = \Checked
--														  else Checked = .TRUE
--		end
	if arg(3, "Exists") & datatype(Checked, "O") then Checked = \Checked
	else Checked = self~GetMenuItemState(dlgId)~wordpos("CHECKED") > 0

	if Checked then do
		self~UncheckMenuItem(dlgId)
		end
	else do
		self~CheckMenuItem(dlgId)
		end
	
	.LOCAL["ControlCenter.Config"]["ViewToolBar"] = \Checked


::METHOD ViewStatusBar

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg dlgId, void, Checked
	
--	if arg(3, "Exists") then do
--		if Checked = .TRUE | Checked = .FALSE then Checked = \Checked
--														  else Checked = .TRUE
--		end
--	else Checked = self~GetMenuItemState(dlgId)~wordpos("CHECKED") > 0

	if arg(3, "Exists") & datatype(Checked, "O") then Checked = \Checked
	else Checked = self~GetMenuItemState(dlgId)~wordpos("CHECKED") > 0


	Lights = .array~of(dlg.idStatusRSS0,,
							 dlg.idStatusRSS1,,
							 dlg.idStatusRSS2,,
							 dlg.idStatusRSS3,,
							 dlg.idStatusRSS4,,
							 dlg.idStatusRSS5,,
							 dlg.idStatusDTR,,
							 dlg.idStatusDSR,,
							 dlg.idStatusCTS,,
							 dlg.idStatusRLSD,,
							 dlg.idStatusERR,,
							 dlg.idStatusRING)
	
	if Checked then do
		self~UncheckMenuItem(dlgId)
		do Light over Lights
			hLight = self~GetStaticControl(Light)
			hLight~Hide
			hLight~Update
			end
		end
	else do
		self~CheckMenuItem(dlgId)
		do Light over Lights
			hLight = self~GetStaticControl(Light)
			hLight~Show
			hLight~Update
			end
		end

	.LOCAL["ControlCenter.Config"]["ViewStatusBar"] = \Checked

	self~ResizeTree
	self~ResizeList


::METHOD ViewTree

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg dlgId, void, Checked

--	if arg(3, "Exists") then do
--		if Checked = .TRUE | Checked = .FALSE then Checked = \Checked
--														  else Checked = .TRUE
--		end
--	else Checked = self~GetMenuItemState(dlgId)~wordpos("CHECKED") > 0

	if arg(3, "Exists") & datatype(Checked, "O") then Checked = \Checked
	else Checked = self~GetMenuItemState(dlgId)~wordpos("CHECKED") > 0

	cTree = self~GetTreeControl(dlg.idTree)
	if Checked then do
		self~UncheckMenuItem(dlgId)
		cTree~Hide
		end
	else do
		self~CheckMenuItem(dlgId)
		cTree~Show
		end

	.LOCAL["ControlCenter.Config"]["ViewTree"] = \Checked

	self~ResizeList
	cTree~Update



::METHOD ViewLargeIcon

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~SetMenuItemRadio(dlg.idViewLargeIcon, dlg.idViewDetails, dlg.idViewLargeIcon)
	hList = self~CurrentControl
	if hList \= .Nil then do
		hList~RemoveStyle("REPORT")
		hList~RemoveStyle("LIST")
		hList~ReplaceStyle("SMALLICON", "ICON")
		end


::METHOD ViewSmallIcon

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~SetMenuItemRadio(dlg.idViewLargeIcon, dlg.idViewDetails, dlg.idViewSmallIcon)
	hList = self~CurrentControl
	if hList \= .Nil then do
		hList~RemoveStyle("REPORT")
		hList~RemoveStyle("LIST")
		hList~ReplaceStyle("ICON", "SMALLICON")
		end


::METHOD ViewList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~SetMenuItemRadio(dlg.idViewLargeIcon, dlg.idViewDetails, dlg.idViewList)
	hList = self~CurrentControl
	if hList \= .Nil then do
		hList~RemoveStyle("ICON")
		hList~RemoveStyle("SMALLICON")
		hList~ReplaceStyle("REPORT", "LIST")
		end


::METHOD ViewDetails

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~SetMenuItemRadio(dlg.idViewLargeIcon, dlg.idViewDetails, dlg.idViewDetails)
	hList = self~CurrentControl
	if hList \= .Nil then do
		hList~RemoveStyle("ICON")
		hList~RemoveStyle("SMALLICON")
		hList~ReplaceStyle("LIST", "REPORT")
		end


::METHOD ViewRefresh

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~RefreshMobileList
	self~RefreshUserList
	self~RefreshGroupList
	self~RefreshAlarmList
	self~RefreshMessageList
	self~RefreshPolicyList
	self~RefreshHmcList


::METHOD AdvancedRexxTrace

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg dlgId, void, Checked
	
/* 	if arg(3, "Exists") then do
		if Checked = .TRUE | Checked = .FALSE then Checked = \Checked
														  else Checked = .TRUE
		end
	else Checked = self~GetMenuItemState(dlgId)~wordpos("CHECKED") > 0
 */
	if arg(3, "Exists") & datatype(Checked, "O") then Checked = \Checked
	else Checked = self~GetMenuItemState(dlgId)~wordpos("CHECKED") > 0

	if Checked then do
		self~UncheckMenuItem(dlgId)
		GLB.TraceOpt = 'O'
		end
	else do
		self~CheckMenuItem(dlgId)
		GLB.TraceOpt = 'I'
		call SysCls
		end

--	GSM = .LOCAL["ControlCenter.Config"]["GSM"]
--	GSM~SetTraceOpt(GLB.TraceOpt)

	.LOCAL["ControlCenter.Config"]["AdvancedRexxTrace"] = \Checked


::METHOD AdvancedSmsReceive

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg dlgId, void, Checked
	
	/* if arg(3, "Exists") then do
		if Checked = .TRUE | Checked = .FALSE then Checked = \Checked
														  else Checked = .TRUE
		end
	else Checked = self~GetMenuItemState(dlgId)~wordpos("CHECKED") > 0 */

	if arg(3, "Exists") & datatype(Checked, "O") then Checked = \Checked
	else Checked = self~GetMenuItemState(dlgId)~wordpos("CHECKED") > 0

	GSM = .LOCAL["ControlCenter.Config"]["GSM"]

	if Checked then do
		self~UncheckMenuItem(dlgId)
		GLB.StopReceiveMessages = .TRUE
		--TODO dont ~Initialize, only verify if GSM is active
		if GSM~PortHandle > 0 then do
			GSM~SetNewMessageIndications(0,0,0,0,1)
			end
		end
	else do
		self~CheckMenuItem(dlgId)
		GLB.StopReceiveMessages = .FALSE
		if GSM~PortHandle > 0 then do
			GSM~SetNewMessageIndications(2,2,2,1,1) -- CBM indication, SMS-STATUS-REPORTS, get delivery report
--			GSM~SetNewMessageIndications(2,2,0,0,1) -- no CBM indication, no SMS-STATUS-REPORTS
			end
		end

	.LOCAL["ControlCenter.Config"]["AdvancedSmsReceive"] = \Checked


::METHOD AdvancedSmsSend

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg dlgId, void, Checked
	
/* 	if arg(3, "Exists") then do
		if Checked = .TRUE | Checked = .FALSE then Checked = \Checked
														  else Checked = .TRUE
		end
	else Checked = self~GetMenuItemState(dlgId)~wordpos("CHECKED") > 0
 */
	
	if arg(3, "Exists") & datatype(Checked, "O") then Checked = \Checked
	else Checked = self~GetMenuItemState(dlgId)~wordpos("CHECKED") > 0

	if Checked then do
		self~UncheckMenuItem(dlgId)
		GLB.StopSendMessages = .TRUE
		end
	else do
		self~CheckMenuItem(dlgId)
		GLB.StopSendMessages = .FALSE
		self~SendMessages
		end

	.LOCAL["ControlCenter.Config"]["AdvancedSmsSend"] = \Checked


::METHOD AdvancedGSMSettings

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)


::METHOD AdvancedSendSMS UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	reply 0

	dlg = .SMSDlg~new(self)
	if dlg~InitCode <> 0 then do; say "Dialog init did not work"; exit; end
	dlg~Execute("SHOWTOP")
	dlg~deinstall


::METHOD AdvancedAtCommand UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	dlg = .AT_Command~new(self)
	if dlg~InitCode <> 0 then do; say "Dialog init did not work"; exit; end
	dlg~Execute("SHOWTOP")
	dlg~deinstall


::METHOD AdvancedShowDirectory UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	dlg = .ShowDirectory~new(self)
	if dlg~InitCode <> 0 then do; say "Dialog init did not work"; exit; end
	dlg~Execute("SHOWTOP")
	dlg~deinstall



::METHOD HelpIndex

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	call InfoMessage "Help Index."


::METHOD HelpContent

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	call InfoMessage "Help Content"


::METHOD HelpAbout

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	call InfoMessage "Help About."



::METHOD FileNameDialog

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg PreSelectedFile, LoadOrSave

	if LoadorSave = "LOAD" then title = "Load a Control Center Configuration file"
								  else title = "Load a Control Center Configuration file as"
	do forever
		File = FileNameDialog(PreSelectedFile,,
									 self~DlgHandle,,
									'Control Center Configuration File (*.CCC)'||'0'x||'*.CCC'||'0'x||'All Files (*.*)'||'0'x||'*.*'||'0'x,,
									 LoadOrSave,,
									 title,,
									'CCC')
		if File = 0 then do  -- user pressed cancel button 
			leave
			end
		if File~verify(xrange('A','Z') || xrange('a','z') || xrange('0','9') || " !_?.&*()-+=�'"";:<,>/\|%~[]") = 0 then do
--			File = "'"File"'"
			leave
			end
		Button = RxMessageBox(File || '0d0a'x || "The above file name is invalid", "AOM Remote Services, Control Center", "OK", "EXCLAMATION")
		end
	return File


::METHOD FileHasChanged

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	return RxMessageBox("Save Changes to" self~ConfigFile"?", "AOM Remote Services, Control Center", "YesNoCancel", "Question")



::METHOD ReadConfigFile

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~Reset
	
	strConfigFile = .stream~new(self~ConfigFile)

	FileStatus = strConfigFile~open("READ")
	if FileStatus \= "READY:" then do
		Button = RxMessageBox("Unable to open configuration file" self~ConfigFile '0d0a'x FileStatus,,
									 "AOM Remote Services, ControlCenter", "OK", "EXCLAMATION")
		return
		end

	dlm ='1d'x

ConfigFileType = "NEW"

if ConfigFileType = "NEW" then do
   do while strConfigFile~chars > 0
   	lRecl = strConfigFile~charin(,2)~c2d
   	Line = strConfigFile~charin(,lRecl)
   	void = strConfigFile~charin(,2) -- skip over CRLF
   	parse var Line Type (dlm) .
   	select
   		when Type = "Settings"	then self~AddSettingsFromConfig(Line, dlm)
   		when Type = "Mobile"		then self~AddMobileFromConfig(Line, dlm)
   		when Type = "User" 		then self~AddUserFromConfig(Line, dlm)
   		when Type = "Group" 		then self~AddGroupFromConfig(Line, dlm)
   		when Type = "Alarm" 		then self~AddAlarmFromConfig(Line, dlm)
   		when Type = "Message"	then self~AddMessageFromConfig(Line, dlm)
   		when Type = "Policy" 	then self~AddPolicyFromConfig(Line, dlm)
   		when Type = "Hmc" 		then self~AddHmcFromConfig(Line, dlm)
   		otherwise
   		say 'Invalid input found in Config, line' i
   		say Line
   		say Line~c2x
   		end
      end
   	strConfigFile~Close
	end


if ConfigFileType = "OLD" then do
	Input = strConfigFile~MakeArray
	strConfigFile~Close

	do i = 1 to Input~Items
		Line = Input[i]
		parse var Line Type (dlm) .
		select
			when Type = "Settings"	then nop
			when Type = "Mobile"		then nop
			when Type = "User" 		then nop
			when Type = "Group" 		then nop
			when Type = "Alarm" 		then nop
			when Type = "Message"	then nop
			when Type = "Policy" 	then nop
			when Type = "Hmc" 		then nop
			otherwise
			Input[i-1] = Input[i-1] || Input[i]
			Input[i] = ''
			end
		end

	do i = 1 to Input~Items
		Line = Input[i]
		parse var Line Type (dlm) .
		select
			when Type = "Settings"	then self~AddSettingsFromConfig(Input[i], dlm)
			when Type = "Mobile"		then self~AddMobileFromConfig(Input[i], dlm)
			when Type = "User" 		then self~AddUserFromConfig(Input[i], dlm)
			when Type = "Group" 		then self~AddGroupFromConfig(Input[i], dlm)
			when Type = "Alarm" 		then self~AddAlarmFromConfig(Input[i], dlm)
			when Type = "Message"	then self~AddMessageFromConfig(Input[i], dlm)
			when Type = "Policy" 	then self~AddPolicyFromConfig(Input[i], dlm)
			when Type = "Hmc" 		then self~AddHmcFromConfig(Input[i], dlm)
			when Type = "" then nop
			otherwise
			say 'Invalid input found in Config, line' i
			say Line
			say Line~c2x
			end
		end
	end

	self~SetTitle(GLB.DialogTitle ||  "  -  [" || self~ConfigFile || "]")

	RC = SortListByColumn(self~GetListControl(dlg.idInboxList), 4, "DESCENDING")
	RC = SortListByColumn(self~GetListControl(dlg.idOutboxList), 2, "ASCENDING")
	RC = SortListByColumn(self~GetListControl(dlg.idSentList), 4, "DESCENDING")

	return 1


::METHOD Reset

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~ResetDirectories
	self~ViewRefresh
	
	cTree = self~GetTreeControl(dlg.idTree)
	cTree~CollapseAndReset(dlg.hTreeUser)
	cTree~CollapseAndReset(dlg.hTreeGroup)
	cTree~CollapseAndReset(dlg.hTreePolicy)
	cTree~CollapseAndReset(dlg.hTreeHMC)



::METHOD ResetDirectories

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Collections = .array~of(.LOCAL["AlarmManager.Mobile"],,
									.LOCAL["Contacts.Users"],,
									.LOCAL["Contacts.Groups"],,
									.LOCAL["AlarmManager.Alarms"],,
									.LOCAL["AlarmManager.Messages"],,
									.LOCAL["AlarmManager.Policies"],,
									.LOCAL["ControlCenter.HMCs"])
	do Collection over Collections
		do Entity over Collection
			if Entity \= GLB.EntityHeader then Collection~remove(Entity)
			end
		end
	
	return


::METHOD InitDirectories

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)


	self~InitMobileDirectory
	self~InitUserDirectory
	self~InitGroupDirectory
	self~InitAlarmDirectory
	self~InitMessageDirectory
	self~InitPolicyDirectory
	self~InitHmcDirectory



::METHOD AddSettingsFromConfig

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg String, dlm

	parse var String . (dlm) Category (dlm) String
	
	select
		when Category = "Menu" then
			parse var String ViewToolBar (dlm),
								  ViewStatusBar (dlm),
								  ViewTree (dlm),
								  AdvancedRexxTrace (dlm),
								  AdvancedSmsReceive (dlm),
								  AdvancedSmsSend (dlm)
		otherwise
		end
	
	Collection = .LOCAL["ControlCenter.Config"]
	Collection["ViewToolBar"] = ViewToolBar
	Collection["ViewStatusBar"] = ViewStatusBar
	Collection["ViewTree"] = ViewTree
	Collection["AdvancedRexxTrace"] = AdvancedRexxTrace
	Collection["AdvancedSmsReceive"] = AdvancedSmsReceive
	Collection["AdvancedSmsSend"] = AdvancedSmsSend



::METHOD AddMobileFromConfig

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg String, dlm

	Collection = .LOCAL["AlarmManager.Mobile"]

	parse var String . (dlm),
							 Mobile.!TOKEN (dlm),
							 Mobile.!PORT (dlm),
							 Mobile.!DEFAULT (dlm),
							 Mobile.!BAUDRATE (dlm),
							 Mobile.!INITSTRING (dlm),
							 Mobile.!PIN1 (dlm),
							 Mobile.!PIN2 (dlm),
							 Mobile.!PUK1 (dlm),
							 Mobile.!PUK2 (dlm),
							 Mobile.!PINDATE (dlm),
							 Mobile.!NOTE (dlm)

	Key = Mobile.!TOKEN
	self~SetProperties(Collection, Key, Mobile.)
	self~AddMobileToList(, Key)
	self~CheckAndSetDefaultMobile(Key)


::METHOD AddUserFromConfig

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg String, dlm

	Collection = .LOCAL["Contacts.Users"]

	parse var String . (dlm),
							 User.!TOKEN (dlm),
							 User.!FIRSTNAME (dlm),
							 User.!LASTNAME (dlm),
							 User.!NICKNAME (dlm),
							 User.!DISPLAYAS (dlm),
							 User.!EMAILADDR (dlm),
							 User.!HOMEADDRESS (dlm),
							 User.!HOMECITY (dlm),
							 User.!HOMESTATE (dlm),
							 User.!HOMEZIP (dlm),
							 User.!HOMECOUNTRY (dlm),
							 User.!HOMEPHONE (dlm),
							 User.!HOMEFAX (dlm),
							 User.!HOMEMOBILE (dlm),
							 User.!BUSINESSCOMPANY (dlm),
							 User.!BUSINESSADDRESS (dlm),
							 User.!BUSINESSCITY (dlm),
							 User.!BUSINESSSTATE (dlm),
							 User.!BUSINESSZIP (dlm),
							 User.!BUSINESSCOUNTRY (dlm),
							 User.!BUSINESSJOBTITLE (dlm),
							 User.!BUSINESSDEPARTMENT (dlm),
							 User.!BUSINESSOFFICE (dlm),
							 User.!BUSINESSPHONE (dlm),
							 User.!BUSINESSFAX (dlm),
							 User.!BUSINESSMOBILE (dlm),
							 User.!PIN (dlm),
							 User.!PINDATE (dlm),
							 User.!NOTES (dlm),
							 User.!MEMBEROFGROUP (dlm)

	Key = User.!TOKEN

	self~SetProperties(Collection, Key, User.)
	self~AddUserToList(, Key)
	Collection[Key]["hTreeItem"] = self~AddItemToTree(, dlg.hTreeUser, Collection[Key], "!DISPLAYAS", .LOCAL["ControlCenter.iIconUser"], .LOCAL["ControlCenter.iIconUserSelected"])


::METHOD AddGroupFromConfig

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg String, dlm

	Collection = .LOCAL["Contacts.Groups"]

	parse var String . (dlm),
							 Group.!TOKEN (dlm),
							 Group.!NAME (dlm),
							 Group.!DESCRIPTION (dlm),
							 Group.!MEMBERS (dlm),
							 Group.!ADDRESS (dlm),
							 Group.!CITY (dlm),
							 Group.!STATE (dlm),
							 Group.!ZIP (dlm),
							 Group.!COUNTRY (dlm),
							 Group.!PHONE (dlm),
							 Group.!FAX (dlm),
							 Group.!CHECKONDUTY (dlm),
							 Group.!CHECKASSIGN (dlm),
							 Group.!NOTES (dlm)

	Key = Group.!TOKEN

	self~SetProperties(Collection, Key, Group.)
	self~AddGroupToList(, Key)
	Collection[Key]["hTreeItem"] = self~AddItemToTree(, dlg.hTreeGroup, Collection[Key], "!NAME", .LOCAL["ControlCenter.iIconGroup"], .LOCAL["ControlCenter.iIconGroupSelected"])


::METHOD AddAlarmFromConfig

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg String, dlm

	Collection = .LOCAL["AlarmManager.Alarms"]

	parse var String . (dlm) String
	do until String~length = 0
		parse var String "!" VarName ":" VarValue (dlm) String
		void = value("Alarm.!"VarName, VarValue)
		end
--	parse var String . (dlm) String
--							 Alarm.!TOKEN (dlm),
--							 Alarm.!CATEGORY (dlm),
--							 Alarm.!SEVERITY (dlm),
--							 Alarm.!ACTION (dlm),
--							 Alarm.!STATE (dlm),
--							 Alarm.!MESSAGE (dlm),
--							 Alarm.!STARTTIME (dlm),
--							 Alarm.!ENDTIME (dlm),
--							 Alarm.!ACKNOWLEDGETIME (dlm),
--							 Alarm.!ACKNOWLEDGED (dlm),
--							 Alarm.!ACKNOWLEDGEDBY (dlm),
--							 Alarm.!NOTES (dlm)


	Key = Alarm.!TOKEN

	self~SetProperties(Collection, Key, Alarm.)
	self~AddAlarmToList(, Key)
--	Collection[Key]["hTreeItem"] = self~AddItemToTree(, dlg.hTreeAlarm, Collection[Key], "!TOKEN", .LOCAL["ControlCenter.iIconAlarm"], .LOCAL["ControlCenter.iIconAlarmSelected"])


::METHOD AddMessageFromConfig

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg String, dlm

	String = String~translate('0d0a'x, 'fdfa'x)
	parse var String . (dlm) String
	do until String~length = 0
		parse var String "!" VarName ":" VarValue (dlm) String
		void = value("MSG.!"VarName, VarValue)
		end

--	parse var String . (dlm) MSG.!TOKEN (dlm) MSG.!QTYPE (dlm) String
--	
--	select
--		when MSG.!QTYPE = 'Inbox' then
--			parse var String MSG.!MEM (dlm),
--							 	  MSG.!INDEX (dlm),
--							 	  MSG.!MR (dlm),
--							 	  MSG.!STAT (dlm),
--							 	  MSG.!OA (dlm),
--							 	  MSG.!ALPHA (dlm),
--							 	  MSG.!SCTS (dlm),
--							 	  MSG.!TOOA (dlm),
--							 	  MSG.!UDL (dlm),
--							 	  MSG.!UD (dlm)
--
--		when MSG.!QTYPE = 'Outbox' then
--			parse var String MSG.!QSTATUS (dlm),
--							 	  MSG.!DA (dlm),
--							 	  MSG.!TIQ (dlm),
--							 	  MSG.!TTS (dlm),
--							 	  MSG.!SCTS (dlm),
--							 	  MSG.!UDL (dlm),
--							 	  MSG.!UD (dlm)
--
--		when MSG.!QTYPE = 'Sent' then
--			parse var String MSG.!DA (dlm),
--							 	  MSG.!TIQ (dlm),
--							 	  MSG.!TTS (dlm),
--							 	  MSG.!SCTS (dlm),
--							 	  MSG.!MR (dlm),
--							 	  MSG.!RESULT (dlm),
--							 	  MSG.!UDL (dlm),
--							 	  MSG.!UD (dlm)
--
--		when MSG.!QTYPE = 'Deleted' then
--			parse var String MSG.!QTYPE2 (dlm),
--							 	  MSG.!MEM (dlm),
--							 	  MSG.!INDEX (dlm),
--							 	  MSG.!MR (dlm),
--							 	  MSG.!STAT (dlm),
--							 	  MSG.!OA (dlm),
--							 	  MSG.!ALPHA (dlm),
--							 	  MSG.!SCTS (dlm),
--							 	  MSG.!TOOA (dlm),
--							 	  MSG.!UDL (dlm),
--							 	  MSG.!UD (dlm)
--		otherwise
--		end

	Key = MSG.!TOKEN

	Collection = .LOCAL["AlarmManager.Messages"]
	self~SetProperties(Collection, Key, MSG.)
	self~AddMessageToList(Key)


::METHOD AddPolicyFromConfig

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg String, dlm

	Collection = .LOCAL["AlarmManager.Policies"]

	parse var String . (dlm),
							 Policy.!TOKEN (dlm),
							 Policy.!NAME (dlm),
							 Policy.!DESCRIPTION (dlm),
							 Policy.!SEVERITY (dlm),
							 Policy.!CATEGORY (dlm),
							 Policy.!MESSAGE (dlm),
							 Policy.!DUPLICATE (dlm),
							 Policy.!UNIQUE (dlm),
							 Policy.!CONTACT (dlm),
							 Policy.!ACKANY (dlm),
							 Policy.!ACKALL (dlm),
							 Policy.!ACKNONE (dlm),
							 Policy.!ACKTIMEOUT (dlm),
							 Policy.!ACKRETRIES (dlm),
							 Policy.!ACKESCALATION (dlm),
							 Policy.!ESCALATION (dlm),
							 Policy.!TIMEOUT (dlm),
							 Policy.!NOTES (dlm)

	Key = Policy.!TOKEN

	self~SetProperties(Collection, Key, Policy.)
	self~AddPolicyToList(, Key)
--	Collection[Key]["hTreeItem"] = self~AddItemToTree(, dlg.hTreePolicy, Collection[Key], "!TOKEN", .LOCAL["ControlCenter.iIconPolicy"], .LOCAL["ControlCenter.iIconPolicySelected"])


::METHOD AddHmcFromConfig

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg String, dlm

	Collection = .LOCAL["ControlCenter.HMCs"]

	parse var String . (dlm),
							 Hmc.!TOKEN (dlm),
							 Hmc.!NAME (dlm),
							 Hmc.!HOSTNAME (dlm),
							 Hmc.!COMMUNITYNAME (dlm),
							 Hmc.!APITIMEOUT (dlm),
							 Hmc.!NOTES (dlm)

	Key = Hmc.!TOKEN

	self~SetProperties(Collection, Key, Hmc.)
	self~AddHmcToList(, Key)
	Collection[Key]["hTreeItem"] = self~AddItemToTree(, dlg.hTreeHmc, Collection[Key], "!NAME", .LOCAL["ControlCenter.iIconHmc"], .LOCAL["ControlCenter.iIconHmcSelected"])



::METHOD WriteConfigFile

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	strConfigFile = .stream~new(self~ConfigFile)

	RC = strConfigFile~open("WRITE REPLACE")
	if RC \= "READY:" then do
		Button = RxMessageBox("Unable to write configuration file" self~ConfigFile '0d0a'x RC,,
									 "AOM Remote Services, Control Center", "OK", "EXCLAMATION")
		return 0
		end
	
	dlm ='1d'x
	Output = .array~new
	i = 1
	
	Collection = .LOCAL["ControlCenter.Config"]
	Output[i] = "Settings" || dlm || "Menu" || dlm ||,
					Collection["ViewToolBar"] || dlm ||,
					Collection["ViewStatusBar"] || dlm ||,
					Collection["ViewTree"] || dlm ||,
					Collection["AdvancedRexxTrace"] || dlm ||,
					Collection["AdvancedSmsReceive"] || dlm ||,
					Collection["AdvancedSmsSend"] || dlm 
	Output[i] = Output[i]~length~d2x(4)~x2c || Output[i]
	i = i + 1

	Collection = .LOCAL["AlarmManager.Mobile"]
	do Key over Collection
		if Key = GLB.EntityHeader then iterate
		if Key = "Default" then do
			-- TODO
			iterate
			end

		Entity = Collection[Key]
		Output[i] = "Mobile" || dlm ||,
						Entity["!TOKEN"] || dlm ||,
						Entity["!PORT"] || dlm ||,
						Entity["!DEFAULT"] || dlm ||,
						Entity["!BAUDRATE"] || dlm ||,
						Entity["!INITSTRING"] || dlm ||,
						Entity["!PIN1"] || dlm ||,
						Entity["!PIN2"] || dlm ||,
						Entity["!PUK1"] || dlm ||,
						Entity["!PUK2"] || dlm ||,
						Entity["!PINDATE"] || dlm ||,
						Entity["!NOTE"] || dlm
		Output[i] = Output[i]~length~d2x(4)~x2c || Output[i]
		i = i + 1
		end

	Collection = .LOCAL["Contacts.Users"]
	do Key over Collection
		if Key = GLB.EntityHeader then iterate
		Entity = Collection[Key]
		Output[i] = "User" || dlm ||,
						Entity["!TOKEN"] || dlm ||,
						Entity["!FIRSTNAME"] || dlm ||,
						Entity["!LASTNAME"] || dlm ||,
						Entity["!NICKNAME"] || dlm ||,
						Entity["!DISPLAYAS"] || dlm ||,
						Entity["!EMAILADDR"] || dlm ||,
						Entity["!HOMEADDRESS"] || dlm ||,
						Entity["!HOMECITY"] || dlm ||,
						Entity["!HOMESTATE"] || dlm ||,
						Entity["!HOMEZIP"] || dlm ||,
						Entity["!HOMECOUNTRY"] || dlm ||,
						Entity["!HOMEPHONE"] || dlm ||,
						Entity["!HOMEFAX"] || dlm ||,
						Entity["!HOMEMOBILE"] || dlm ||,
						Entity["!BUSINESSCOMPANY"] || dlm ||,
						Entity["!BUSINESSADDRESS"] || dlm ||,
						Entity["!BUSINESSCITY"] || dlm ||,
						Entity["!BUSINESSSTATE"] || dlm ||,
						Entity["!BUSINESSZIP"] || dlm ||,
						Entity["!BUSINESSCOUNTRY"] || dlm ||,
						Entity["!BUSINESSJOBTITLE"] || dlm ||,
						Entity["!BUSINESSDEPARTMENT"] || dlm ||,
						Entity["!BUSINESSOFFICE"] || dlm ||,
						Entity["!BUSINESSPHONE"] || dlm ||,
						Entity["!BUSINESSFAX"] || dlm ||,
						Entity["!BUSINESSMOBILE"] || dlm ||,
						Entity["!PIN"] || dlm ||,
						Entity["!PINDATE"] || dlm ||,
						Entity["!NOTES"] || dlm ||,
						Entity["!MEMBEROFGROUP"] || dlm
		Output[i] = Output[i]~length~d2x(4)~x2c || Output[i]
		i = i + 1
		end

	Collection = .LOCAL["Contacts.Groups"]
	do Key over Collection
		if Key = GLB.EntityHeader then iterate
		Entity = Collection[Key]
		Output[i] = "Group" || dlm ||,
						Entity["!TOKEN"] || dlm ||,
						Entity["!NAME"] || dlm ||,
						Entity["!DESCRIPTION"] || dlm ||,
						Entity["!MEMBERS"] || dlm ||,
						Entity["!ADDRESS"] || dlm ||,
						Entity["!CITY"] || dlm ||,
						Entity["!STATE"] || dlm ||,
						Entity["!ZIP"] || dlm ||,
						Entity["!COUNTRY"] || dlm ||,
						Entity["!PHONE"] || dlm ||,
						Entity["!FAX"] || dlm ||,
						Entity["!CHECKONDUTY"] || dlm ||,
						Entity["!CHECKASSIGN"] || dlm ||,
						Entity["!NOTES"] || dlm
		Output[i] = Output[i]~length~d2x(4)~x2c || Output[i]
		i = i + 1
		end

	Collection = .LOCAL["AlarmManager.Alarms"]
	do Key over Collection
		if Key = GLB.EntityHeader then iterate
		Entity = Collection[Key]
		Line = "Alarm" || dlm
		do VarName over Entity
			if VarName = "!TIMER" | Varname = "!ACKTIMER" then VarValue = .NIL
			else VarValue = Entity[VarName]
			Line = Line || VarName":"VarValue || dlm
			end
		Output[i] = Line
--		Output[i] = "Alarm" || dlm ||,
--						Entity["!TOKEN"] || dlm ||,
--						Entity["!CATEGORY"] || dlm ||,
--						Entity["!SEVERITY"] || dlm ||,
--						Entity["!ACTION"] || dlm ||,
--						Entity["!STATE"] || dlm ||,
--						Entity["!MESSAGE"] || dlm ||,
--						Entity["!STARTTIME"] || dlm ||,
--						Entity["!ENDTIME"] || dlm ||,
--						Entity["!ACKNOWLEDGETIME"] || dlm ||,
--						Entity["!ACKNOWLEDGED"] || dlm ||,
--						Entity["!ACKNOWLEDGEDBY"] || dlm ||,
--						Entity["!NOTES"] || dlm
		Output[i] = Output[i]~length~d2x(4)~x2c || Output[i]
		i = i + 1
		end

	Collection = .LOCAL["AlarmManager.Messages"]
	do Key over Collection
		if Key = GLB.EntityHeader then iterate
		Entity = Collection[Key]
		Line = "Message" || dlm
		do VarName over Entity
			if Entity[VarName]~pos('0d0a'x) > 0 then VarValue = Entity[VarName]~translate('fdfa'x, '0d0a'x)
															else VarValue = Entity[VarName]
			Line = Line || VarName":"VarValue || dlm
			end
		Output[i] = Line
--		select 
--			when Entity["!QTYPE"] = "Inbox" then
--      		Output[i] = "Message" || dlm ||,
--      						Entity["!TOKEN"] || dlm ||,
--      						Entity["!QTYPE"] || dlm ||,
--      						Entity["!MEM"] || dlm ||,
--      						Entity["!INDEX"] || dlm ||,
--      						Entity["!MR"] || dlm ||,
--      						Entity["!STAT"] || dlm ||,
--      						Entity["!OA"] || dlm ||,
--      						Entity["!ALPHA"] || dlm ||,
--      						Entity["!SCTS"] || dlm ||,
--      						Entity["!TOOA"] || dlm ||,
--      						Entity["!UDL"] || dlm ||,
--      						Entity["!UD"]~translate('fdfa'x, '0d0a'x) || dlm
--
--			when Entity["!QTYPE"] = "Outbox" then
--      		Output[i] = "Message" || dlm ||,
--      						Entity["!TOKEN"] || dlm ||,
--      						Entity["!QTYPE"] || dlm ||,
--      						Entity["!QSTATUS"] || dlm ||,
--      						Entity["!DA"] || dlm ||,
--      						Entity["!TIQ"] || dlm ||,
--      						Entity["!TTS"] || dlm ||,
--      						Entity["!SCTS"] || dlm ||,
--      						Entity["!UDL"] || dlm ||,
--      						Entity["!UD"]~translate('fdfa'x, '0d0a'x) || dlm
--
--			when Entity["!QTYPE"] = "Sent" then
--      		Output[i] = "Message" || dlm ||,
--      						Entity["!TOKEN"] || dlm ||,
--      						Entity["!QTYPE"] || dlm ||,
--      						Entity["!DA"] || dlm ||,
--      						Entity["!TIQ"] || dlm ||,
--      						Entity["!TTS"] || dlm ||,
--      						Entity["!SCTS"] || dlm ||,
--      						Entity["!MR"] || dlm ||,
--      						Entity["!RESULT"]~translate('fdfa20'x, '0d0a1d'x) || dlm || dlm ||,
--      						Entity["!UDL"] || dlm ||,
--      						Entity["!UD"]~translate('fdfa'x, '0d0a'x) || dlm
--
--			when Entity["!QTYPE"] = "Deleted" then
--      		Output[i] = "Message" || dlm ||,
--      						Entity["!TOKEN"] || dlm ||,
--      						Entity["!QTYPE"] || dlm ||,
--      						Entity["!QTYPE2"] || dlm ||,
--      						Entity["!MEM"] || dlm ||,
--      						Entity["!INDEX"] || dlm ||,
--      						Entity["!MR"] || dlm ||,
--      						Entity["!STAT"] || dlm ||,
--      						Entity["!OA"] || dlm ||,
--      						Entity["!ALPHA"] || dlm ||,
--      						Entity["!SCTS"] || dlm ||,
--      						Entity["!TOOA"] || dlm ||,
--      						Entity["!UDL"] || dlm ||,
--      						Entity["!UD"]~translate('fdfa'x, '0d0a'x) || dlm
--			otherwise
--			end
		Output[i] = Output[i]~length~d2x(4)~x2c || Output[i]
		i = i + 1
		end

	Collection = .LOCAL["AlarmManager.Policies"]
	do Key over Collection
		if Key = GLB.EntityHeader then iterate
		Entity = Collection[Key]
		Output[i] = "Policy" || dlm ||,
						Entity["!TOKEN"] || dlm ||,
						Entity["!NAME"] || dlm ||,
						Entity["!DESCRIPTION"] || dlm ||,
						Entity["!SEVERITY"] || dlm ||,
						Entity["!CATEGORY"] || dlm ||,
						Entity["!MESSAGE"] || dlm ||,
						Entity["!DUPLICATE"] || dlm ||,
						Entity["!UNIQUE"] || dlm ||,
						Entity["!CONTACT"] || dlm ||,
						Entity["!ACKANY"] || dlm ||,
						Entity["!ACKALL"] || dlm ||,
						Entity["!ACKNONE"] || dlm ||,
						Entity["!ACKTIMEOUT"] || dlm ||,
						Entity["!ACKRETRIES"] || dlm ||,
						Entity["!ACKESCALATION"] || dlm ||,
						Entity["!ESCALATION"] || dlm ||,
						Entity["!TIMEOUT"] || dlm ||,
						Entity["!NOTES"] || dlm
		Output[i] = Output[i]~length~d2x(4)~x2c || Output[i]
		i = i + 1
		end

	Collection = .LOCAL["ControlCenter.HMCs"]
	do Key over Collection
		if Key = GLB.EntityHeader then iterate
		Entity = Collection[Key]
		Output[i] = "Hmc" || dlm ||,
						Entity["!TOKEN"] || dlm ||,
						Entity["!NAME"] || dlm ||,
						Entity["!HOSTNAME"] || dlm ||,
						Entity["!COMMUNITYNAME"] || dlm ||,
						Entity["!APITIMEOUT"] || dlm ||,
						Entity["!NOTES"] || dlm
		Output[i] = Output[i]~length~d2x(4)~x2c || Output[i]
		i = i + 1
		end

	if Output~Items > 0 then strConfigFile~lineout(Output~makestring)
	strConfigFile~close
	GLB.DataHasChanged = .FALSE
	
	return 1

::METHOD InitGsmModem UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	reply

	call AddThreadtoDirectory "InitGsmModem"
	Mobile = .LOCAL["ControlCenter.Config"]["Mobile"]
	
	GSM = .LOCAL["ControlCenter.Config"]["GSM"]
	GSM~SetPortName(Mobile["!PORT"])
	self~MonitorModem

	if GSM~Initialize > 0 then do
		self~ReadMessages
		self~AdvancedSmsReceive(dlg.idAdvancedSmsReceive,,.LOCAL["ControlCenter.Config"]["AdvancedSmsReceive"])
		self~AdvancedSmsSend(dlg.idAdvancedSmsSend,,.LOCAL["ControlCenter.Config"]["AdvancedSmsSend"])
		end
	
	GSM~MobileIsAvailable = .TRUE
	call RemoveThreadFromDirectory



::METHOD MonitorModem UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	if GLB.MonitorModemIsActive then return -1
	GLB.MonitorModemIsActive = .TRUE

	reply 0

	call AddThreadtoDirectory "MonitorModem"

	
	say " Started MonitorModem:" QueryProcess()
	
	Black = 0
	Red = 13
	Green = 14
	Grey = 11
	
	GSM = .LOCAL["ControlCenter.Config"]["GSM"]
	SetWaitEventMask = .TRUE

	CTS = .FALSE
	DSR = .FALSE
	RING = .FALSE
	RLSD = .FALSE
	DTR = .FALSE
	ERR = .FALSE

	cf = Black Black
	cb = Grey Green

	do until GLB.StopActivities
   	Lights = .array~of(dlg.idStatusDSR,,
								 dlg.idStatusCTS,,
								 dlg.idStatusRLSD,,
								 dlg.idStatusERR,,
								 dlg.idStatusRING)
		do Light over Lights
			hLight = self~GetStaticControl(Light)
			hLight~SetColor(Grey, Black)
			hLight~Update
			end

		guard off when GLB.StopActivities | GLB.MobileIsAvailable
		Event = 'EV_DSR EV_RLSD'
		do while GSM~PortHandle > 0
			if SetWaitEventMask then do
				RC = RxCommSetMask(GSM~PortHandle, "EV_BREAK EV_CTS EV_DSR EV_ERR EV_RING EV_RLSD")
				SetWaitEventMask = .FALSE
				CIND. = GSM~GetIndicatorControls
				if CIND. = "OK" then do
  					self~SetReceivedSignal(CIND.!RSSI)
  					end
				end
			RC = RxCommGetModemStatus(GSM~PortHandle)
			if RC = 0 then do -- TODO
   		   CTS =  MS_CTS_ON
   	   	DSR =  MS_DSR_ON
   	   	RING = MS_RING_ON
   		   RLSD = MS_RLSD_ON
say "CTS="CTS", DSR="DSR", RLSD="RLSD", RING="RING 

  				self~FlashLight(self~GetStaticControl(dlg.idStatusCTS), cb, cf, CTS, 0)
   			if Event~wordpos("EV_CTS") > 0 then do
--  					RC = RxCommEscapeFunction(GSM~PortHandle, "RESETDEV")
--					RC = RxCommClearBreak(GSM~PortHandle)
--					RC = RxCommClearError(GSM~PortHandle, "!", "!")
--					RC = RxCommPurge(GSM~PortHandle, "PURGE_TXABORT PURGE_RXABORT PURGE_TXCLEAR PURGE_RXCLEAR")
   				if CTS = 0 then do
  						GLB.MobileIsConnected = .FALSE
  						self~SetReceivedSignal(-1)
   					end
   				else do
   					GLB.MobileIsConnected = .TRUE
   					end
   				end
   
  				self~FlashLight(self~GetStaticControl(dlg.idStatusDSR), cb, cf, DSR, 0)
   --			if Event~wordpos("EV_DSR") > 0 then do
   --				end
   
  				self~FlashLight(self~GetStaticControl(dlg.idStatusRLSD), cb, cf, RLSD, 0)
   			if Event~wordpos("EV_RLSD") > 0 then do
   				end

   			if Event~wordpos("EV_RING") > 0 then do
   				self~FlashLight(self~GetStaticControl(dlg.idStatusRING), cb, cf, 1, 1000)
					RB. = GSM~ReadURC
					do u = 1 to RB.URC.0
						MSG. = GSM~ParseMsg(RB.URC.u)
						self~ReceiveMessages(MSG.)
--						drop MSG.
						end
--					drop RB.
   				end
   
   			if Event~wordpos("EV_ERR")	> 0 then do
	  				self~FlashLight(self~GetStaticControl(dlg.idStatusERR), Red, Black, 1, 0)
   				RC = RxCommClearBreak(GSM~PortHandle)
   				RC = RxCommClearError(GSM~PortHandle, "Error.!", "Status.!")
               self~WriteToLog("Error Light on " '_'~copies(25))
               do Name over Error.
               	self~WriteToLog(left("  Error."Name, 22) "=" Error.Name)
               	end
               do Name over Status.
               	self~WriteToLog(left("  Status."Name, 22) "=" Status.Name)
               	end
   				RC = RxCommPurge(GSM~PortHandle, "PURGE_TXABORT PURGE_RXABORT PURGE_TXCLEAR PURGE_RXCLEAR")
   				if RC = 0 then do
   					ERR = \ERR
		  				self~FlashLight(self~GetStaticControl(dlg.idStatusERR), Grey, Black, 1, 0)
   					end
   				end
--      		Event = RxCommWaitEvent(GSM~PortHandle, "EV_BREAK EV_CTS EV_DSR EV_ERR EV_RING EV_RLSD")
      		rxEvent = RxCommWaitEvent(GSM~PortHandle)
      		Event = rxEvent
--      		drop rxEvent
say "Event:" Event
   			if Event~length = 0 then leave
   			end
      	else do
      		-- RC \= 0 after RxCommGetModemStatus
				RC = RxCommEscapeFunction(GSM~PortHandle, "RESETDEV")
				SetWaitEventMask = .TRUE
      		end
   		end
   
		SetWaitEventMask = .TRUE
		call SleepMS(1000)
		end

	self~FlashLight(self~GetStaticControl(dlg.idStatusCTS), cb, cf, 0, 0)
	self~FlashLight(self~GetStaticControl(dlg.idStatusDSR), cb, cf, 0, 0)
	self~FlashLight(self~GetStaticControl(dlg.idStatusRLSD), cb, cf, 0, 0)
	self~SetReceivedSignal(-1)

	GLB.MonitorModemIsActive = .False
	call RemoveThreadFromDirectory
	say "   Ended MonitorModem:" QueryProcess()


::METHOD FlashLight UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg argHandle, argColorBackGround, argColorForeGround, argStatus, argDuration

	hControl = argHandle
	ColorBackGround = argColorBackGround
	ColorForeGround = argColorForeGround
	Status = argStatus
	Duration = argDuration
	reply
	
   if hControl \= .NIL then do
   	hControl~SetColor(ColorBackGround~word(Status+1), ColorForeGround~word(Status+1))
   	hControl~Update
   	end

	if Duration > 0 then do
   	call SleepMS(duration)
      hControl~SetColor(ColorBackGround~word(1), ColorForeGround~word(1))
      hControl~Update
	   end

::METHOD SetDTR

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	parse arg Status

  	self~FlashLight(self~GetStaticControl(dlg.idStatusDTR), "11 14", "0 0", Status, 0)


::METHOD SetReceivedSignal

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)
	
	parse arg indValue

	RSSs = dlg.idStatusRSS0,
			 dlg.idStatusRSS1,
			 dlg.idStatusRSS2,
			 dlg.idStatusRSS3,
			 dlg.idStatusRSS4,
			 dlg.idStatusRSS5

	do i = 1 to words(RSSs)
		hRSS = self~GetStaticControl(RSSs~word(i))
		if hRSS \= .NIL then do -- during Shutdown hRSS may be .NIL
			if i-1 <= indValue then hRSS~SetColor(14, 14) -- Green
									 else hRSS~SetColor(11, 11) -- Grey
			hRSS~Update
			end
		end


::METHOD ManageExternalQueue UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	reply

--	rexx aomrsqueue rxq_aomrs_cc status
--	rexx aomrsqueue rxq_aomrs_cc queue cmd(ALARM) data('/5/zOS/KAO04006 The STOP for Resource TIVSMCAD has either timed out or ended unsuccessfully. (KAORREQ5)/KAO04006 The STOP for Resource TIVSMCAD has either timed out or ended unsuccessfully./')

	call AddThreadToDirectory "ManageExternalQueue"

	do forever
		drop Data.
		Key = ''
		q. = GLB.ExternalQueue~PullAOMrsQueue(-1)

		if q.AOQCMD \= '' then do
			self~WriteToLog(q.AOQCMD "command received at" time() "on" GetDate() "from" q.AOQEXEC' ('q.AOQQNAME')' '0d0a'x q.AOQLINE.1 )
			select

				when q.AOQCMD~translate = 'SMS' then do
      	   	parse var q.AOQLINE.1 MSG.!DA MSG.!UD

					if MSG.!DA~verify("+1234567890 ") > 0 then do
						GroupKey = GetGroupKeyByName(MSG.!DA)
						if GroupKey \= .NIL then do
		              	Data.0 = 1
		              	Data.1 = 'Message queued for delivery:' MSG.!DA MSG.!UD
		              	qRC = 0
    				    	Recipients. = ExpandContacts(GroupKey, "!BUSINESSMOBILE")
  			      		do r over Recipients.
        						MSG.!DA = Recipients.r~space(0)
  			      			MSG.!TTS = GetTimeStamp()
  			      			self~AddMessageToOutbox(MSG.)
        						end
							end
						else do
   						UserKey = GetUserKeyByName(MSG.!DA)
   						if UserKey \= .NIL then do
   		              	Data.0 = 1
   		              	Data.1 = 'Message queued for delivery:' MSG.!DA MSG.!UD
   		              	qRC = 0
     							MSG.!DA = .LOCAL["Contacts.Users"][UserKey]["!BUSINESSMOBILE"]~space(0)
		      				MSG.!TTS = GetTimeStamp()
		      				self~AddMessageToOutbox(MSG.)
   							end
   						else do
   		              	Data.0 = 1
   		              	Data.1 = MSG.!DA 'not found in Contacts'
   		              	qRC = 8
   		              	end
							end
						end
					else do
	      			MSG.!TTS = GetTimeStamp()
    		  			self~AddMessageToOutbox(MSG.)
	              	Data.0 = 1
	              	Data.1 = 'Message queued for delivery:' MSG.!DA MSG.!UD
		           	qRC = 0
	              	end
	              	
              	self~WriteToLog(Data.1)
      			if q.AOQQNAME \= '' then do
           			GLB.ExternalQueue~QueueAOMrsQueue(q.AOQQNAME, qRC,, Data.)
           			end
					end

				when q.AOQCMD~translate = 'ACQ' then do
      			Data = q.AOQLINE.1
      			parse var Data dlm 2 GroupName (dlm) ,
      										Number (dlm),
      										Options (dlm)

					UserKey = GetUserKeyByNumber(Number)
					if UserKey \= .NIL then do
	              	Data.0 = 1
						Data.1 = self~ProcessACQ(GroupName, UserKey, Options)
						end
					else do
	              	Data.0 = 1
   	           	Data.1 = 'AOMrsCC ACQ failed, no User found for' Number
   	           	end
						
              	self~WriteToLog(Data.1)
      			if q.AOQQNAME \= '' then do
           			GLB.ExternalQueue~QueueAOMrsQueue(q.AOQQNAME, 0,, Data.)
           			end
					end

				when q.AOQCMD~translate = 'CONTACTS' then do
					dlm = '1D'x   -- GS ... Group Seperator
              	d = 0
            	Collection = .LOCAL["Contacts.Users"]
            	do Key over Collection
            		if Key = GLB.EntityHeader then iterate
            		Entity = Collection[Key]
            		d = d + 1
            		Data.d = dlm || "User" || dlm ||,
            					Entity["!TOKEN"] || dlm ||,
            					Entity["!FIRSTNAME"] || dlm ||,
            					Entity["!LASTNAME"] || dlm ||,
            					Entity["!NICKNAME"] || dlm ||,
            					Entity["!DISPLAYAS"] || dlm ||,
            					Entity["!EMAILADDR"] || dlm ||,
            					Entity["!HOMEADDRESS"] || dlm ||,
            					Entity["!HOMECITY"] || dlm ||,
            					Entity["!HOMESTATE"] || dlm ||,
            					Entity["!HOMEZIP"] || dlm ||,
            					Entity["!HOMECOUNTRY"] || dlm ||,
            					Entity["!HOMEPHONE"] || dlm ||,
            					Entity["!HOMEFAX"] || dlm ||,
            					Entity["!HOMEMOBILE"] || dlm ||,
            					Entity["!BUSINESSCOMPANY"] || dlm ||,
            					Entity["!BUSINESSADDRESS"] || dlm ||,
            					Entity["!BUSINESSCITY"] || dlm ||,
            					Entity["!BUSINESSSTATE"] || dlm ||,
            					Entity["!BUSINESSZIP"] || dlm ||,
            					Entity["!BUSINESSCOUNTRY"] || dlm ||,
            					Entity["!BUSINESSJOBTITLE"] || dlm ||,
            					Entity["!BUSINESSDEPARTMENT"] || dlm ||,
            					Entity["!BUSINESSOFFICE"] || dlm ||,
            					Entity["!BUSINESSPHONE"] || dlm ||,
            					Entity["!BUSINESSFAX"] || dlm ||,
            					Entity["!BUSINESSMOBILE"] || dlm ||,
            					Entity["!NOTES"] || dlm ||,
            					Entity["!MEMBEROFGROUP"] || dlm
            		end
            
            	Collection = .LOCAL["Contacts.Groups"]
            	do Key over Collection
            		if Key = GLB.EntityHeader then iterate
            		Entity = Collection[Key]
            		d = d + 1
            		Data.d = dlm || "Group" || dlm ||,
            					Entity["!TOKEN"] || dlm ||,
            					Entity["!NAME"] || dlm ||,
            					Entity["!DESCRIPTION"] || dlm ||,
            					Entity["!MEMBERS"] || dlm ||,
            					Entity["!ADDRESS"] || dlm ||,
            					Entity["!CITY"] || dlm ||,
            					Entity["!STATE"] || dlm ||,
            					Entity["!ZIP"] || dlm ||,
            					Entity["!COUNTRY"] || dlm ||,
            					Entity["!PHONE"] || dlm ||,
            					Entity["!FAX"] || dlm ||,
            					Entity["!CHECKONDUTY"] || dlm ||,
            					Entity["!CHECKASSIGN"] || dlm ||,
            					Entity["!NOTES"] || dlm
            		end

              	Data.0 = d
      			if q.AOQQNAME \= '' then do
           			GLB.ExternalQueue~QueueAOMrsQueue(q.AOQQNAME, 0,, Data.)
           			end
					end

				when q.AOQCMD~translate = 'ALARM' then do
      			Data = q.AOQLINE.1
      			parse var Data dlm 2 Alarm.!SEVERITY (dlm) ,
      										Alarm.!CATEGORY (dlm) ,
      										Alarm.!MESSAGE (dlm),
      										Alarm.!SYMPTOM (dlm)
      										
      			Alarm.!TOKEN = 'A'GetUniqueToken()
      
      			d = 0
      			if Alarm.!SEVERITY~verify(0123456789) > 0 then do
      				-- invalid Severity, 
      				Data.d = "Severity must be a number; found" Alarm.!SEVERITY
      				Alarm.!Severity = 5
      				end
      			if Alarm.!SEVERITY < 0 | Alarm.!SEVERITY > 6 then do
      				d = d + 1
      				Data.d = "Severity must be a number in the range from 1 to 6; found" Alarm.!SEVERITY
      				Alarm.!Severity = 5
      				end
      			if Alarm.!SYMPTOM~length = 0 then Alarm.!SYMPTOM = Alarm.!MESSAGE
      			Alarm.!STARTTIME = GetTimeStamp()
      			Alarm.!STATE = "New"
      			Alarm.!ACTION = "Pending"
      			Alarm.!EVENT = ""
      
      			d = d + 1
      			Data.d = "Alarm" Alarm.!TOKEN "added; Severity:" Alarm.!Severity "Category:" Alarm.!CATEGORY "Message:" Alarm.!MESSAGE "Symptom:" Alarm.!SYMPTOM
      			Data.0 = d
      			do i = 1 to Data.0
      				self~WriteToLog(Data.i)
      				end
      			if q.AOQQNAME \= '' then do
      				GLB.ExternalQueue~QueueAOMrsQueue(q.AOQQNAME, q.AOQRC,, Data.)
      				end
      			
      			Key = Alarm.!TOKEN
      			if Key \= '' then do
      				Entity = self~GetTokenFromId(dlg.idAlarmList)
      				self~SetProperties(.LOCAL[Entity], Key, Alarm.)
      				self~AddAlarmToList(, Key)
      				self~MonitorAlarm(Key, "Select")
      				end
					end

				when q.AOQCMD~translate = 'STOP' then do
					if	GLB.StopActivities then do
						Data.0 = 1
						Data.1 = "ManageExternalQueue is stopping ...."
						if q.AOQQNAME \= '' then do
--							self~WriteToLog("ManageExternalQueue, reply to "q.AOQQNAME":" Data.1)
							GLB.ExternalQueue~QueueAOMrsQueue(q.AOQQNAME, q.AOQRC,, Data.)
							end
						exit
						end
					else do
						self~WriteToLog("ManageExternalQueue, STOP command ignored")
						end
					end

				otherwise
				Data.0 = 1
				Data.1 = "Invalid Queue Command:" q.AOQCMD
				self~WriteToLog(Data.1)
				if q.AOQQNAME \= '' then do
					GLB.ExternalQueue~QueueAOMrsQueue(q.AOQQNAME, q.AOQRC,, Data.)
					end
				end
			end
		end

	call RemoveThreadFromDirectory


::METHOD InitMobileDirectory

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Mobile.!PORT =			1101
	Mobile.!BAUDRATE =	1102
	Mobile.!INITSTRING =	1103
	Mobile.!DEFAULT =		1104

	Mobile.!PIN1 = 		1201
	Mobile.!PIN2 = 		1202
	Mobile.!PUK1 = 		1203
	Mobile.!PUK2 = 		1204
	Mobile.!PINDATE = 	1205

	Mobile.!NOTE = 		1501

	Key = GLB.EntityHeader
	Collection = .LOCAL["AlarmManager.Mobile"]
	self~SetProperties(Collection, Key, Mobile.)

	self~InitMobileList


::METHOD AddMobileToList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hList, Key

	if arg(1,'Omitted') then hList = self~GetListControl(dlg.idMobileList)
	if GLB.MobileListInit \= 1 then self~InitMobileList(hList)

	Entity = .LOCAL["AlarmManager.Mobile"][Key]

	hList~Addrow(, .LOCAL["ControlCenter.iIconMobile"],,
						Entity["!PORT"],,
						Entity["!TOKEN"],,
						Entity["!BAUDRATE"],,
						Entity["!INITSTRING"])


::METHOD InitMobileList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hList

	if GLB.MobileListInit \= 1 then do
		GLB.MobileListInit = 1
		if arg(1,'Omitted') then hList = self~GetListControl(dlg.idMobileList)

		hList~InsertColumn(0,"Port", 40)
		hList~InsertColumn(1,"Token", 0)
		hList~InsertColumn(2,"Baudrate", 35)
		hList~InsertColumn(3,"Init String", 80)

		hList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
									.LOCAL["ControlCenter.Config"]["SmallIconX"],,
									.LOCAL["ControlCenter.Config"]["SmallIconY"])
		end


::METHOD AddMobile UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Mobile. = self~GetProperties(.LOCAL["AlarmManager.Mobile"])
	dlg = .MobileDlg~new(Mobile.,,,,"WIZARD")

	if dlg~InitCode \= 0 then do; say "Dialog init did not work"; exit; end
	dlg~createcenter(320, 200, "Mobile Properties", "VISIBLE NOMENU",,"Arial",8)

	if dlg~Execute("SHOWTOP") = 1 then do
		Mobile.!TOKEN = 'GSM'GetUniqueToken()
		Key = Mobile.!TOKEN
		self~SetProperties(.LOCAL["AlarmManager.Mobile"], Key, Mobile.)
		self~AddMobileToList(, Key)
		self~CheckAndSetDefaultMobile(Key)
		end

	dlg~deinstall
	return Key


::METHOD EditMobile UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key

	Mobile. = self~GetProperties(.LOCAL["AlarmManager.Mobile"], Key)

	dlg = .MobileDlg~new(Mobile.,,,,"WIZARD")
	dlg~CreateCenter(320, 200, "Mobile Properties", "VISIBLE NOMENU",,"Arial",8)

	if dlg~Execute("SHOWTOP") = 1 then do
		self~SetProperties(.LOCAL["AlarmManager.Mobile"], Key, Mobile.)
		self~RefreshMobileList
		self~CheckAndSetDefaultMobile(Key)
		end

	dlg~deinstall


::METHOD CheckAndSetDefaultMobile

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key

	Collection = .LOCAL["AlarmManager.Mobile"]

	if Collection[Key]["!DEFAULT"] = 1 then do
		.LOCAL["ControlCenter.Config"]["Mobile"] = Collection[Key]
		GLB.MobileIsAvailable = .TRUE
		self~InitGsmModem

		do Entity over Collection
			if Entity = GLB.EntityHeader then iterate
			if Entity = Key then iterate
			Collection[Entity]["!DEFAULT"] = 0
			end
		end
		


::METHOD DeleteMobile

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key

	self~DeleteItemFromList(dlg.idMobileList,, Key)
	.LOCAL["AlarmManager.Mobile"]~remove(Key)


::METHOD RefreshMobileList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hList = self~GetListControl(dlg.idMobileList)
	hList~DeleteAll
	do Key over .LOCAL["AlarmManager.Mobile"]
		if Key \= GLB.EntityHeader then self~AddMobileToList(, Key)
		end



::METHOD InitUserDirectory

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Collection = .LOCAL["Contacts.Users"]

	User.!FirstName = 			1201
	User.!LastName = 				1202
	User.!NickName = 				1203
	User.!DisplayAs = 			1204
	User.!eMailAddr = 			1205

	User.!HomeAddress = 			1301
	User.!HomeCity = 				1302
	User.!HomeState = 			1303
	User.!HomeZip = 				1304
	User.!HomeCountry = 			1305
	User.!HomePhone = 			1306
	User.!HomeFax = 				1307
	User.!HomeMobile =			1308

	User.!BusinessCompany = 	1401
	User.!BusinessAddress = 	1402
	User.!BusinessCity = 		1403
	User.!BusinessState = 		1404
	User.!BusinessZip = 			1405
	User.!BusinessCountry = 	1406
	User.!BusinessJobTitle = 	1407
	User.!BusinessDepartment = 1408
	User.!BusinessOffice = 		1409
	User.!BusinessPhone = 		1410
	User.!BusinessFax = 			1411
	User.!BusinessMobile = 		1412

	User.!Pin = 					1601
	User.!PinDate = 				1602

	User.!Notes = 					1701
	User.!MemberOfGroup = 		1702

	Key = GLB.EntityHeader
	self~SetProperties(Collection, Key, User.)

	self~InitUserList



::METHOD AddUserToList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hList, Key

	if arg(1,'Omitted') then hList = self~GetListControl(dlg.idUserList)
	if GLB.UserListInit \= 1 then self~InitUserList(hList)

	Entity = .LOCAL["Contacts.Users"][Key]

	hList~Addrow(, .LOCAL["ControlCenter.iIconUser"],,
						Entity["!DISPLAYAS"],,
						Entity["!TOKEN"],,
						Entity["!EMAILADDR"],,
						Entity["!BUSINESSPHONE"],,
						Entity["!BUSINESSMOBILE"],,
						Entity["!HOMEPHONE"])


::METHOD InitUserList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hList

	if GLB.UserListInit \= 1 then do
		GLB.UserListInit = 1
		if arg(1,'Omitted') then hList = self~GetListControl(dlg.idUserList)

		hList~InsertColumn(0,"Name", 80)
		hList~InsertColumn(1,"Token", 0)
		hList~InsertColumn(2,"e-Mail Address", 80)
		hList~InsertColumn(3,"Business Phone", 50)
		hList~InsertColumn(4,"Business Mobile", 50)
		hList~InsertColumn(5,"Home Phone", 50)

		hList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
									.LOCAL["ControlCenter.Config"]["SmallIconX"],,
									.LOCAL["ControlCenter.Config"]["SmallIconY"])
		end


::METHOD RefreshUserList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hList = self~GetListControl(dlg.idUserList)
	hList~DeleteAll
	do Key over .LOCAL["Contacts.Users"]
		if Key \= GLB.EntityHeader then self~AddUserToList(, Key)
		end


::METHOD AddUser UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	User. = self~GetProperties(.LOCAL["Contacts.Users"])
	dlg = .UserDlg~new(User., "Name Home Business Personal Security Other",,,"WIZARD")

	if dlg~InitCode \= 0 then do; say "Dialog init did not work"; exit; end
	dlg~createcenter(320, 200, "User Properties", "VISIBLE NOMENU",,"Arial",8)

	if dlg~Execute("SHOWTOP") = 1 then do
--		Key = User.1204
		User.!TOKEN = 'U'GetUniqueToken()
		Key = User.!TOKEN
		self~SetProperties(.LOCAL["Contacts.Users"], Key, User.)
		.LOCAL["Contacts.Users"][Key]["hTreeItem"] = self~AddItemToTree(, dlg.hTreeUser, .LOCAL["Contacts.Users"][Key], "!DISPLAYAS", .LOCAL["ControlCenter.iIconUser"], .LOCAL["ControlCenter.iIconUserSelected"], .LOCAL["ControlCenter.iIconUserSelected"])
		self~AddUserToList(, Key)
		end

	dlg~deinstall
	return Key


::METHOD EditUser UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key

	User. = self~GetProperties(.LOCAL["Contacts.Users"], Key)

	dlg = .UserDlg~new(User., "Summary Name Home Business Personal Security Other",,,"WIZARD")
	dlg~CreateCenter(320, 200, "User Properties", "VISIBLE NOMENU",,"Arial",8)

	if dlg~Execute("SHOWTOP") = 1 then do
--		if Key \= User.1204 then do
--			self~DeleteUser(Key)
--			Key = User.1204
--			User.hTreeItem = self~AddItemToTree(, dlg.hTreeUser, Key, .LOCAL["ControlCenter.iIconUser"], .LOCAL["ControlCenter.iIconUserSelected"])
--			self~SetProperties(.LOCAL["Contacts.Users"], Key, User.)
--			self~AddUserToList(, Key)
--			end
--		else self~SetProperties(.LOCAL["Contacts.Users"], Key, User.)
--		self~PutUserToRegistry(Key)
--
--		self~AddUserDetailToList(Key)
		self~SetProperties(.LOCAL["Contacts.Users"], Key, User.)
		cTree = self~GetTreeControl(dlg.idTree)
		cTree~modify(.LOCAL["Contacts.Users"][Key]["hTreeItem"], .LOCAL["Contacts.Users"][Key]["!DISPLAYAS"])
		self~RefreshUserList
		end

	dlg~deinstall
	return Key


::METHOD DeleteUser

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key

	self~DeleteItemFromTree(.LOCAL["Contacts.Users"][Key]["hTreeItem"])
	self~DeleteItemFromList(dlg.idUserList,, Key)
	.LOCAL["Contacts.Users"]~remove(Key)


::METHOD InitUserDetailList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hList

	if arg(1,'Omitted') then hList = self~GetListControl(dlg.idUserDetailList)

	if GLB.UserDetailListInit \= 1 then do
		GLB.UserDetailListInit = 1
		hList~InsertColumn(0,"Key", 80)
		hList~InsertColumn(1,"Value", 120)

--	   hList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
--	   							.LOCAL["ControlCenter.Config"]["SmallIconX"],,
--	   							.LOCAL["ControlCenter.Config"]["SmallIconY"])
		end

	hList~DeleteAll


::METHOD AddUserDetailToList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key, hList

	if arg(2,'Omitted') then hList = self~GetListControl(dlg.idUserDetailList)
	self~InitUserDetailList(hList)

	Entity = .LOCAL["Contacts.Users"][Key]
	do Property over Entity
		select
			when Property = "!TOKEN"				  then iterate
			when Property = "!FIRSTNAME"			  then FieldName = 'First Name'
			when Property = "!LASTNAME"			  then FieldName = 'Last Name'
			when Property = "!NICKNAME"			  then FieldName = 'Nick Name'
			when Property = "!DISPLAYAS"			  then FieldName = 'Display As'
			when Property = "!EMAILADDR"			  then FieldName = 'E-Mail Address'
			when Property = "!HOMEADDRESS"		  then FieldName = 'Home Address'
			when Property = "!HOMECITY"			  then FieldName = 'Home City'
			when Property = "!HOMESTATE"			  then FieldName = 'Home State'
			when Property = "!HOMEZIP"				  then FieldName = 'Home Zip'
			when Property = "!HOMECOUNTRY"		  then FieldName = 'Home Country'
			when Property = "!HOMEPHONE"			  then FieldName = 'Home Phone'
			when Property = "!HOMEFAX"			 	  then FieldName = 'Home Fax'
			when Property = "!HOMEMOBILE"			  then FieldName = 'Home Mobile'
			when Property = "!BUSINESSCOMPANY"	  then FieldName = 'Business Company'
			when Property = "!BUSINESSADDRESS"	  then FieldName = 'Business Address'
			when Property = "!BUSINESSCITY"		  then FieldName = 'Business City'
			when Property = "!BUSINESSSTATE"		  then FieldName = 'Business State'
			when Property = "!BUSINESSZIP"		  then FieldName = 'Business Zip'
			when Property = "!BUSINESSCOUNTRY"	  then FieldName = 'Business Country'
			when Property = "!BUSINESSJOBTITLE"	  then FieldName = 'Business Job Title'
			when Property = "!BUSINESSDEPARTMENT" then FieldName = 'Business Department'
			when Property = "!BUSINESSOFFICE"	  then FieldName = 'Business Office'
			when Property = "!BUSINESSPHONE"		  then FieldName = 'Business Phone'
			when Property = "!BUSINESSFAX"		  then FieldName = 'Business Fax'
			when Property = "!BUSINESSMOBILE"	  then FieldName = 'Business Mobile'
			when Property = "!PIN"			 	 	  then FieldName = 'Pin'
			when Property = "!PINDATE"			 	  then FieldName = 'Pin Change Date'
			when Property = "!NOTES"			 	  then FieldName = 'Notes'
			when Property = "!MEMBEROFGROUP"		  then FieldName = 'Member of Group'
			otherwise
			FieldName = Property
			end
		if FieldName = 'Pin' then hList~Addrow(,, FieldName, "is available")
									else hList~Addrow(,, FieldName, Entity[Property])
		end


::METHOD InitGroupDirectory

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Collection = .LOCAL["Contacts.Groups"]

	Group.!Name = 			1101
	Group.!Description = 1102
	Group.!Members =		1103

	Group.!Address = 		1201
	Group.!City = 			1202
	Group.!State =			1203
	Group.!Zip =			1204
	Group.!Country =		1205
	Group.!Phone =			1206
	Group.!Fax = 			1207

	Group.!CheckOnDuty =	1301
	Group.!CheckAssign =	1302

	Group.!Notes =			1401

	Key = GLB.EntityHeader
	self~SetProperties(Collection, Key, Group.)

	self~InitGroupList


::METHOD AddGroupToList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hList, Key

	if arg(1,'Omitted') then hList = self~GetListControl(dlg.idGroupList)
	if GLB.GroupListInit \= 1 then self~InitGroupList(hList)

	Entity = .LOCAL["Contacts.Groups"][Key]

	hList~Addrow(, .LOCAL["ControlCenter.iIconGroup"],,
						Entity["!NAME"],,
						Entity["!TOKEN"],,
						Entity["!DESCRIPTION"])


::METHOD InitGroupList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hList

	if GLB.GroupListInit \= 1 then do
		GLB.GroupListInit = 1
		if arg(1,'Omitted') then hList = self~GetListControl(dlg.idGroupList)

		hList~InsertColumn(0,"Name", 80)
		hList~InsertColumn(1,"Token", 0)
		hList~InsertColumn(2,"Description", 170)

		hList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
									.LOCAL["ControlCenter.Config"]["SmallIconX"],,
									.LOCAL["ControlCenter.Config"]["SmallIconY"])
		end


::METHOD RefreshGroupList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hList = self~GetListControl(dlg.idGroupList)
	hList~DeleteAll
	do Key over .LOCAL["Contacts.Groups"]
		if Key \= GLB.EntityHeader then self~AddGroupToList(, Key)
		end


::METHOD AddGroup UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Group. = self~GetProperties(.LOCAL["Contacts.Groups"])
	dlg = .GroupDlg~new(Group.,,,,"WIZARD")

	if dlg~InitCode \= 0 then do; say "Dialog init did not work"; exit; end
	dlg~CreateCenter(320, 200, "Group Properties", "VISIBLE NOMENU",,"Arial",8)

	if dlg~Execute("SHOWTOP") = 1 then do
--		Group.!MEMBERS = .LOCAL["Current.Group"]["GroupMembers"]
--		Key = Group.1101
		Group.!TOKEN = 'G'GetUniqueToken()
		Key = Group.!TOKEN
		self~SetProperties(.LOCAL["Contacts.Groups"], Key, Group.)
		self~AddGroupToList(, Key)
		.LOCAL["Contacts.Groups"][Key]["hTreeItem"] = self~AddItemToTree(, dlg.hTreeGroup, .LOCAL["Contacts.Groups"][Key], "!NAME", .LOCAL["ControlCenter.iIconGroup"], .LOCAL["ControlCenter.iIconGroupSelected"])
		end
--	.LOCAL["Current.Group"]["GroupMembers"] = ""
	dlg~deinstall


::METHOD EditGroup UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key

	Group. = self~GetProperties(.LOCAL["Contacts.Groups"], Key)
--	.LOCAL["Current.Group"]["GroupMembers"] = Group.!MEMBERS

	dlg = .GroupDlg~new(Group.,,,,"WIZARD")
	dlg~CreateCenter(320, 200, "Group Properties", "VISIBLE NOMENU",,"Arial",8)

	if dlg~Execute("SHOWTOP") = 1 then do
--		Group.!MEMBERS = .LOCAL["Current.Group"]["GroupMembers"]
--		if Key \= Group.!1101 then do
--			self~DeleteGroup(Key)
--			Key = Group.1101
--			self~SetProperties(.LOCAL["Contacts.Groups"], Key, Group.)
--			self~AddGroupToList(, Key)
--			.LOCAL["Contacts.Groups"][Key]["hTreeItem"] = self~AddItemToTree(, dlg.hTreeGroup, Key, .LOCAL["ControlCenter.iIconGroup"], .LOCAL["ControlCenter.iIconGroupSelected"])
--			end
--		else self~SetProperties(.LOCAL["Contacts.Groups"], Key, Group.)
--		self~PutGroupToRegistry(Key)
--		self~AddGroupDetailToList(.LOCAL["Current.Group"]["GroupMembers"])
--		end
--	.LOCAL["Current.Group"]["GroupMembers"] = ""
		self~SetProperties(.LOCAL["Contacts.Groups"], Key, Group.)
		cTree = self~GetTreeControl(dlg.idTree)
		cTree~modify(.LOCAL["Contacts.Groups"][Key]["hTreeItem"], .LOCAL["Contacts.Groups"][Key]["!NAME"])
		self~RefreshGroupList
		end
	dlg~deinstall


::METHOD DeleteGroup

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key

	self~DeleteItemFromTree(.LOCAL["Contacts.Groups"][Key]["hTreeItem"])
	self~DeleteItemFromList(dlg.idGroupList,, Key)
	.LOCAL["Contacts.Groups"]~remove(Key)


::METHOD InitGroupDetailList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hList

	if arg(1,'Omitted') then hList = self~GetListControl(dlg.idGroupDetailList)

	if GLB.GroupDetailListInit \= 1 then do
		GLB.GroupDetailListInit = 1
		hList~InsertColumn(0,"Members of Group", 120)
		hList~InsertColumn(1,"Token", 0)
		hList~InsertColumn(2,"Connection Data", 60)

		hList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
									.LOCAL["ControlCenter.Config"]["SmallIconX"],,
									.LOCAL["ControlCenter.Config"]["SmallIconY"])
		end

	hList~DeleteAll


::METHOD AddGroupDetailToList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg GroupMembers, hList

	TAB = '09'x
	
	if arg(2,'Omitted') then hList = self~GetListControl(dlg.idGroupDetailList)
	self~InitGroupDetailList(hList)

	do until GroupMembers~length = 0
		parse var GroupMembers Key ConnData(TAB) GroupMembers

		if Key~left(1) = 'U' then do
			if .LOCAL["Contacts.Users"]~HASINDEX(Key) then do
				Entity = .LOCAL["Contacts.Users"][Key]
				hList~Addrow(, .LOCAL["ControlCenter.iIconUser"],,
									Entity["!DISPLAYAS"],,
									Entity["!TOKEN"],,
									ConnData)
									
				end
			end

		if Key~left(1) = 'G' then do
			if .LOCAL["Contacts.Groups"]~HASINDEX(Key) then do
				Entity = .LOCAL["Contacts.Groups"][Key]
				hList~Addrow(, .LOCAL["ControlCenter.iIconGroup"],,
									Entity["!NAME"],,
									Entity["!TOKEN"],,
									ConnData)
				end
			end
		end



::METHOD InitAlarmDirectory

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Collection = .LOCAL["AlarmManager.Alarms"]

	Alarm.!TOKEN = 				1000
	Alarm.!SEVERITY = 			1101
	Alarm.!CATEGORY = 			1102
	Alarm.!MESSAGE = 				1103

	Alarm.!NOTES = 				1301

	Key = GLB.EntityHeader
	self~SetProperties(Collection, Key, Alarm.)

	self~InitAlarmList


::METHOD AddAlarmToList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hList, Key

	if arg(1,'Omitted') then hList = self~GetListControl(dlg.idAlarmList)
	if GLB.AlarmListInit \= 1 then self~InitAlarmList(hList)

	Entity = .LOCAL["AlarmManager.Alarms"][Key]

	hList~Addrow(, .LOCAL["ControlCenter.iIconSeverity"]+Entity["!SEVERITY"]-1,,
						Entity["!SEVERITY"],,
						Entity["!TOKEN"],,
						Entity["!CATEGORY"],,
						Entity["!STARTTIME"],,
						Entity["!STATE"],,
						Entity["!ACTION"],,
						Entity["!EVENT"],,
						Entity["!MESSAGE"])


::METHOD InitAlarmList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hList

	if GLB.AlarmListInit \= 1 then do
		GLB.AlarmListInit = 1
		if arg(1,'Omitted') then hList = self~GetListControl(dlg.idAlarmList)

		hList~InsertColumn(0,"Severity", 30)
		hList~InsertColumn(1,"Token", 0)
		hList~InsertColumn(2,"Category", 35)
		hList~InsertColumn(3,"Start Time", 65)
		hList~InsertColumn(4,"State", 35)
		hList~InsertColumn(5,"Action", 45)
		hList~InsertColumn(6,"Event", 35)
		hList~InsertColumn(7,"Message", 200)

		hList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
									.LOCAL["ControlCenter.Config"]["SmallIconX"],,
									.LOCAL["ControlCenter.Config"]["SmallIconY"])
		end


::METHOD RefreshAlarmList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)
	
	use arg Key
	
	hList = self~GetListControl(dlg.idAlarmList)

	if arg(1,'Omitted') then do
		-- refresh the all items
		hList~DeleteAll
		do Key over .LOCAL["AlarmManager.Alarms"]
			if Key \= GLB.EntityHeader then self~AddAlarmToList(, Key)
			end
		end
	else do
		-- refresh only the specified item
		do sItem = 0 to hList~Items - 1
			ItemInfo. = hList~ItemInfo(sItem,1)
			if ItemInfo.!TEXT = Key then do
				Alarm = .LOCAL["AlarmManager.Alarms"][Key]
				hList~SetItemText(sItem, 4, Alarm["!STATE"])
				hList~SetItemText(sItem, 5, Alarm["!ACTION"])
				hList~SetItemText(sItem, 6, Alarm["!EVENT"])
				hList~UpdateItem(sItem)
				leave
				end
			end
		end



::METHOD AddAlarm UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Alarm. = self~GetProperties(.LOCAL["AlarmManager.Alarms"])
	dlg = .AlarmDlg~new(Alarm.,,,,"WIZARD")

	if dlg~InitCode \= 0 then do; say "Dialog init did not work"; exit; end
	dlg~CreateCenter(320, 200, "Alarm Properties", "VISIBLE NOMENU",,"Arial",8)

	if dlg~Execute("SHOWTOP") = 1 then do
		Alarm.!TOKEN = 'A'GetUniqueToken()
		Alarm.!EVENT = ""
		Key = Alarm.!TOKEN
		self~SetProperties(.LOCAL["AlarmManager.Alarms"], Key, Alarm.)
		self~AddAlarmToList(, Key)
		self~MonitorAlarm(Key, "Select")
		end

	dlg~deinstall


::METHOD EditAlarm UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key

	Alarm. = self~GetProperties(.LOCAL["AlarmManager.Alarms"], Key)

	dlg = .AlarmDlg~new(Alarm.,,,,"WIZARD")
	dlg~CreateCenter(320, 200, "Alarm Properties", "VISIBLE NOMENU",,"Arial",8)

	if dlg~Execute("SHOWTOP") = 1 then do
		self~SetProperties(.LOCAL["AlarmManager.Alarms"], Key, Alarm.)
		self~RefreshAlarmList
		self~MonitorAlarm(Key, "Select")
		end

	dlg~deinstall


::METHOD DeleteAlarm

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key

	self~DeleteItemFromList(dlg.idAlarmList,, Key)
	.LOCAL["AlarmManager.Alarms"]~remove(Key)


::METHOD MonitorAlarm UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)
trace 'I'
	use arg argKey, argEvent, argMsgKey              -- MonitorAlarm

	Key = argKey
	Event = argEvent
	MsgKey = argMsgKey
	
	reply

	call AddThreadToDirectory "MonitorAlarm - "Key

	Alarms = .LOCAL["AlarmManager.Alarms"]
	Alarm = Alarms[Key]
	
	if Alarm = .NIL then leave
	
	if Event = "Select" & Alarm["!STATE"] = "New" then do
		Alarm["!POLICY"] = self~SelectPolicy(Alarm["!SEVERITY"], Alarm["!CATEGORY"], Alarm["!SYMPTOM"])
		Policy = .LOCAL["AlarmManager.Policies"][Alarm["!POLICY"]]
		if Policy \= .NIL then do
      	if Policy["!DUPLICATE"] = 0 then do
      		-- do not allow duplicate alarms
      		-- if category and message already exists, ignore this alarm
      		do Entity over Alarms
      			if Entity = Key then iterate
      			if Entity = GLB.EntityHeader then iterate
      			dAlarm = Alarms[Entity]
      			if dAlarm["!STATE"] = "Duplicate" then iterate
      			if dAlarm["!STATE"] = "Closed" then iterate
     				if dAlarm["!STATE"] = "Open" & dAlarm["!ACTION"] = "Expired" then iterate
      			if dAlarm["!CATEGORY"] = Alarm["!CATEGORY"] & dAlarm["!SYMPTOM"] = Alarm["!SYMPTOM"] then do
      				dAlarm["!OCCURREDLASTAT"] = GetTimeStamp()
      				if dAlarm["!OCCURRENCES"] = .NIL then dAlarm["!OCCURRENCES"] = 2
      															else dAlarm["!OCCURRENCES"] = dAlarm["!OCCURRENCES"] + 1
      				Alarm["!STATE"] = "Duplicate"
      				Alarm["!ACTION"] = "Canceled"
      				Alarm["!PARENT"] = Entity
      				self~RefreshAlarmList(Key)
      				return
      				end
      			end
      		end
			Alarm["!ACTION"] = "Selected"
			Alarm["!SELTIME"] = GetTimeStamp()
			end
		Alarm["!STATE"] = "Open"
		self~RefreshAlarmList(Key)
		Event = "Notify"
		end

	if Event = "Notify" then do
		Policy = .LOCAL["AlarmManager.Policies"][Alarm["!POLICY"]]
		if Policy \= .NIL then do
      	if Policy["!CONTACT"] \= '' then do
      		-- start notification
  		  		Alarm["!CONTACT"] = Policy["!CONTACT"]
  		  		Alarm["!ESCALATION"] = Policy["!ESCALATION"]
		  		Alarm["!TIMEOUT"] = Policy["!TIMEOUT"]
	  			Alarm["!ACKESCALATION"] = Policy["!ACKESCALATION"]
	  			Alarm["!ACKTIMEOUT"] = Policy["!ACKTIMEOUT"]
 	  			Alarm["!ACKRETRIES"] = Policy["!ACKRETRIES"]
 	  			Alarm["!ACKRETRY"] = 0

 		  		if Alarm["!TIMEOUT"] > 0 then do
					TimeOutMessage = .message~new(self, "MonitorAlarm", "I", Key, "Expired")
					Alarm["!TIMER"] = .alarm~new(Alarm["!TIMEOUT"]*60, TimeOutMessage)
					end

      		MSG.!TTS = GetTimeStamp()
      		MSG.!UD = Alarm["!TOKEN"] Alarm["!MESSAGE"]
      		MSG.!ALARM = Key
      		Recipients. = ExpandContacts(Alarm["!CONTACT"], "!BUSINESSMOBILE")
      		do r over Recipients.
      			MSG.!DA = Recipients.r~space(0)
--      			self~AddMessageToOutbox(MSG., "SendToken")
      			self~AddMessageToOutbox(MSG.)
      			end
 		  		if Alarm["!ACKTIMEOUT"] > 0 then do
					ACKTimeOutMessage = .message~new(self, "MonitorAlarm", "I", Key, "ACK Timeout")
					Alarm["!ACKTIMER"] = .alarm~new(Alarm["!ACKTIMEOUT"]*60, ACKTimeOutMessage)
					Alarm["!ACTION"] = "Waiting for ACK"
					end
				else do
					Alarm["!ACKTIMER"] = .NIL
					Alarm["!ACTION"] = "Notified"
					end
 		  		self~RefreshAlarmList(Key)
      		end
   		end
   	else do
   		-- no policy assigned, may be deleted
   		Alarm["!ACTION"] = "Pending"
	  		self~RefreshAlarmList(Key)
   		end
		end

	if Event = "ACK" then do
		-- TODO check for ACK all, any
		if Alarm["!ACKTIMER"] \= .NIL	then do
			Alarm["!ACKTIMER"]~cancel
			Alarm["!ACKTIMER"] = .NIL
			end
		Alarm["!ACTION"] = "Acknowledged"
		Alarm["!ACKTIME"] = GetTimeStamp()
		Message = .LOCAL["AlarmManager.Messages"][MsgKey]
		Alarm["!EVENT"] = Message["!OA"]
 		self~RefreshAlarmList(Key)
		end

	if Event = "ACK Timeout" then do
		if Alarm["!ACKTIMER"] \= .NIL	then  do
			Alarm["!ACKTIMER"]~cancel
			Alarm["!ACKTIMER"] = .NIL
			end
		if Alarm["!ACKRETRY"] < Alarm["!ACKRETRIES"] then do
			-- ACK timeout, retry notification
  			Alarm["!ACKRETRY"] = Alarm["!ACKRETRY"] + 1
   		MSG.!TTS = GetTimeStamp()
   		MSG.!UD = Alarm["!TOKEN"] Alarm["!MESSAGE"]
   		MSG.!ALARM = Key
   		Recipients. = ExpandContacts(Alarm["!CONTACT"], "!BUSINESSMOBILE")
   		do r over Recipients.
   			MSG.!DA = Recipients.r~space(0)
--   			self~AddMessageToOutbox(MSG., "SendToken")
   			self~AddMessageToOutbox(MSG.)
   			end
			TimeOutMessage = .message~new(self, "MonitorAlarm", "I", Key, "ACK Timeout")
			Alarm["!ACKTIMER"] = .alarm~new(Alarm["!ACKTIMEOUT"]*60, TimeOutMessage)
			Alarm["!EVENT"] = Event", Retry" Alarm["!ACKRETRY"]
	  		self~RefreshAlarmList(Key)
			end
		else do
			-- ACK timeout, retry exceeded, escalate notification if specified
			if Alarm["!ACKESCALATION"] \= '' then do
				Alarm["!ACTION"] = "Escalated"
				Alarm["!EVENT"] = ""
		  		self~RefreshAlarmList(Key)
		  		-- TODO 
				end
			else do
				Alarm["!EVENT"] = "Failed"
		  		self~RefreshAlarmList(Key)
				end
			end
		end

	if Event = "ACK Escalate" then do
		end

	if Event = "Expired" then do
		if Alarm["!TIMER"] \= .NIL	then do
			Alarm["!TIMER"]~cancel
			Alarm["!TIMER"] = .NIL
			end
		Alarm["!ACTION"] = "Expired"
  		self~RefreshAlarmList(Key)
		if Alarm["!ESCALATION"] \= '' then do
   		MSG.!TTS = GetTimeStamp()
   		MSG.!UD = "ESC("Key")" Alarm["!MESSAGE"]
   		MSG.!ALARM = Key
   		Recipients. = ExpandContacts(Alarm["!ESCALATION"], "!BUSINESSMOBILE")
   		do r over Recipients.
   			MSG.!DA = Recipients.r~space(0)
   			self~AddMessageToOutbox(MSG.)
   			end
			end
		end

	if Event = "Close" then do
		if Alarm["!TIMER"] \= .NIL	then do
			Alarm["!TIMER"]~cancel
			Alarm["!TIMER"] = .NIL
			end
		if Alarm["!ACKTIMER"] \= .NIL	then do
			Alarm["!ACKTIMER"]~cancel
			Alarm["!ACKTIMER"] = .NIL
			end
		Message = .LOCAL["AlarmManager.Messages"][MsgKey]
  		Alarm["!STATE"] = "Closed"
		Alarm["!ACTION"] = Message["!OA"]
		Alarm["!EVENT"] = Message["!OA"]
  		self~RefreshAlarmList(Key)
		end

	call RemoveThreadFromDirectory

		

::METHOD InitMessageDirectory

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	reply

	MSG.!TOKEN = 	1000
	MSG.!MEM = 		1100
	MSG.!INDEX = 	1101
	MSG.!STAT = 	1102
	MSG.!OA = 		1103
	MSG.!ALPHA = 	1104
	MSG.!SCTS = 	1105
	MSG.!TOOA = 	1106
	MSG.!UDL = 		1107
	MSG.!UD = 		1108
	MSG.!QTYPE = 	1109
	MSG.!QSTATUS = 1110

	MSG.!MR =      9901
	
	Key = GLB.EntityHeader
	self~SetProperties(.LOCAL["AlarmManager.Messages"], Key, MSG.)


::METHOD GetDialogId

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg String

	interpret "id =" String

	return id


::METHOD AddMessageToList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key, idList

	Entity = .LOCAL["AlarmManager.Messages"][Key]

	if arg(2,'Omitted') then do
		Type = Entity["!QTYPE"]
		select
			when Type = "Inbox" then nop
			when Type = "Outbox" then nop
			when Type = "Sent" then nop
			when Type = "Deleted" then nop
			otherwise
			Type = "Inbox"
			end
		idList = value("dlg.id"Type"List")
		end

	hList = self~GetListControl(idList)

	if GLB.MessageListInit.idList \= 1 then self~InitMessageList

	select
		when Type = "Outbox" then do
			Item = hList~Items
   		if Entity["!RETRY"] = .NIL then Entity["!RETRY"] = 0
   		if Entity["!QSTATUS"] = .NIL then Entity["!QSTATUS"] = ""
	  		select
  		 		when Entity["!QSTATUS"]~wordpos("HOLD") > 0 then iIcon = 5
   			otherwise
   			iIcon = 0
   			end
  	   	hList~Addrow(Item, .LOCAL["ControlCenter.iIconMessageStatus"] + iIcon,,
   							Entity["!DA"],,
   							Entity["!TOKEN"],,
   							Entity["!TIQ"],,
   							Entity["!TTS"],,
   							Entity["!UD"],,
   							Entity["!RETRY"])
			end
		when Type = "Sent" then do
  	   	hList~Addrow(, .LOCAL["ControlCenter.iIconMessageStatus"],,
   							Entity["!DA"],,
   							Entity["!TOKEN"],,
   							Entity["!MR"],,
   							Entity["!STATUS"],,
   							Entity["!SCTS"],,
   							Entity["!UD"])
			end
		otherwise
   	select
   		when Entity["!STAT"] = "REC UNREAD" 	then iIcon = 0
   		when Entity["!STAT"] = "REC READ" 		then iIcon = 1
   		when Entity["!STAT"] = "STO UNSENT" 	then iIcon = 2
   		when Entity["!STAT"] = "STO SENT" 		then iIcon = 3
   		when Entity["!STAT"] = "PC READ" 		then iIcon = 4
   		otherwise
   		iIcon = 0
   		end
   
   	hList~Addrow(, .LOCAL["ControlCenter.iIconMessageStatus"] + iIcon,,
   						Entity["!INDEX"],,
   						Entity["!TOKEN"],,
   						Entity["!MEM"],,
   						Entity["!OA"],,
   						Entity["!SCTS"],,
   						Entity["!UD"],,
   						Entity["!STAT"],,
   						Entity["!ALPHA"],,
   						Entity["!TOOA"])

		end

::METHOD InitMessageList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	if GLB.MessageListInit.idList \= 1 then do
		GLB.MessageListInit.idList = 1

		idLists = .array~of(dlg.idInboxList,,
								  dlg.idDeletedList)

		do idList over idLists
   		hList = self~GetListControl(idList)
   
   		hList~InsertColumn(0,"index", 25)
   		hList~InsertColumn(1,"Token", 0)
   		hList~InsertColumn(2,"Memory", 30)
   		hList~InsertColumn(3,"oa", 66)
   		hList~InsertColumn(4,"scts", 65)
   		hList~InsertColumn(5,"data", 200)
   		hList~InsertColumn(6,"stat", 40)
   		hList~InsertColumn(7,"alpha", 65)
   		hList~InsertColumn(8,"tooa", 35)
   
   		hList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
   									.LOCAL["ControlCenter.Config"]["SmallIconX"],,
   									.LOCAL["ControlCenter.Config"]["SmallIconY"])
   		end

		hList = self~GetListControl(dlg.idOutboxList)
		hList~InsertColumn(0,"Destination Address", 80)
		hList~InsertColumn(1,"Token", 0)
		hList~InsertColumn(2,"Time in Queue", 65)
		hList~InsertColumn(3,"Time to Send", 65)
		hList~InsertColumn(4,"Message Text", 200)
		hList~InsertColumn(5,"Retry", 35)

		hList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
									.LOCAL["ControlCenter.Config"]["SmallIconX"],,
									.LOCAL["ControlCenter.Config"]["SmallIconY"])


		hList = self~GetListControl(dlg.idSentList)
		hList~InsertColumn(0,"Destination Address", 80)
		hList~InsertColumn(1,"Token", 0)
		hList~InsertColumn(2,"Msg Id", 45)
		hList~InsertColumn(3,"Send Status", 45)
		hList~InsertColumn(4,"Send Time", 65)
		hList~InsertColumn(5,"Message Text", 200)

		hList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
									.LOCAL["ControlCenter.Config"]["SmallIconX"],,
									.LOCAL["ControlCenter.Config"]["SmallIconY"])
		end


::METHOD RefreshMessageList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idList, sItem

	if arg(1,'Omitted') then idLists = .array~of(dlg.idInboxList, dlg.idOutboxList, dlg.idSentList, dlg.idDeletedList)
							  else idLists = .array~of(idList)

	if arg(2,'Omitted') then do
   	QType = ''
   	do idList over idLists
   		hList = self~GetListControl(idList)
   		hList~DeleteAll
   		QType = QType self~GetTokenFromId(idList)
   		end
   
   	Collection = .LOCAL["AlarmManager.Messages"]
   	do Key over Collection
   		if Key = GLB.EntityHeader then iterate
   		if QType~wordpos(Collection[Key]["!QTYPE"]) > 0 then self~AddMessageToList(Key)
   		end
   	end
   else do
  		hList = self~GetListControl(idList)
  		ItemInfo. = hList~ItemInfo(sItem,1)
  		hList~Delete(sItem)
  		self~AddMessageToList(ItemInfo.!TEXT)
   	end


::METHOD AddMessage UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idList

--	MSG. = self~GetProperties(.LOCAL["AlarmManager.Messages."idList])
	dlg = .SMSDlg~new(self)
	if dlg~InitCode <> 0 then do; say "Dialog init did not work"; exit; end

	if dlg~Execute("SHOWTOP") = 1 then do
--		Key = MSG.1101
--		self~SetProperties(.LOCAL["AlarmManager.Messages."idList], Key, MSG.)
--		self~AddMessageToList(Key)
--		self~PutMessageToRegistry(Key)
		end

	dlg~deinstall


::METHOD EditMessage

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key

	MSG. = self~GetProperties(.LOCAL["AlarmManager.Messages"], Key)

	dlg = .MessageDlg~new(MSG.,,,,"WIZARD")
	dlg~CreateCenter(320, 200, "Message Properties", "VISIBLE NOMENU",,"Arial",8)

	if dlg~Execute("SHOWTOP") = 1 then do
--		self~SetProperties(.LOCAL["AlarmManager.Messages"], Key, MSG.)
		end

	dlg~deinstall


::METHOD AddMessageToOutbox UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg MSG., Options
	
	if arg(2,'Exists') then do
		if Options~translate~wordpos('SENDTOKEN') > 0 then SendToken = .TRUE
																	 else SendToken = .FALSE
		end
	else do
		SendToken = .FALSE
		end

	x = MSG.!DA
	MSG.!TOKEN = 'M'GetUniqueToken()
	if SendToken then MSG.!UD = MSG.!TOKEN MSG.!UD
	MSG.!UDL = MSG.!UD~length
	MSG.!QTYPE = "Outbox"
	MSG.!TIQ = GetTimeStamp()
	Key = MSG.!TOKEN
	
	self~SetProperties(.LOCAL["AlarmManager.Messages"], Key, MSG.)
  	self~AddMessageToList(Key)

	return Key


::METHOD EmptyDeletedFolder

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Collection = .LOCAL["AlarmManager.Messages"]

	do Key over Collection
		if Key = GLB.EntityHeader then iterate
		Entity = Collection[Key]
		if Entity["!QTYPE"] = "Deleted" then Collection~Remove(Key)
		end

	hList = self~GetListControl(dlg.idDeletedList)
	hList~DeleteAll


::METHOD DeleteMessage

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idList, sItem, Key

	Collection = .LOCAL["AlarmManager.Messages"]
	Entity = Collection[Key]

	self~DeleteItemFromList(idList, sItem)

--	TODO verify if msg is to be deleted from ME !!!!!

	select
		when Entity["!QTYPE"] = "Inbox" then do
   		Entity["!QTYPE2"] = Entity["!QTYPE"]
   		Entity["!QTYPE"] = "Deleted" 
      	if Entity["!MEM"] \= "" & Entity["!MEM"] \= "PC" then do
      		GSM = .LOCAL["ControlCenter.Config"]["GSM"]
      		if GSM~Initialize > 0 then do
					if GSM~DeleteMessage(Entity["!INDEX"], Entity["!MEM"]) then do
 		     			Entity["!MEM"] = "PC"
 		     			Entity["!INDEX"] = ""
						end
      			end
      		end
			self~AddMessageToList(Key)
			end
		when Entity["!QTYPE"] = "Deleted" then do
			Collection~remove(Key)
			end
		otherwise
  		Entity["!QTYPE2"] = Entity["!QTYPE"]
		Entity["!QTYPE"] = "Deleted"
		self~AddMessageToList(Key)
		end
		

::METHOD UndeleteMessage

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Collection = .LOCAL["AlarmManager.Messages"]

	idList = dlg.idDeletedList
	hList = self~GetListControl(idList)
	if hList~SelectedItems > 0 then do
		sItem = hList~LastSelected
		do hList~SelectedItems while sItem \= -1
			ItemInfo. = hList~ItemInfo(sItem, 1)
			Key = ItemInfo.!TEXT
			hItem = hList~PreviousSelected(sItem)
			Entity = Collection[Key]
      	self~DeleteItemFromList(idList, sItem)
      	if Entity["!QTYPE2"] = .NIL then Entity["!QTYPE2"] = "Inbox"
      	Entity["!QTYPE"] = Entity["!QTYPE2"]
      	Entity~Remove("!QTYPE2")
      	self~AddMessageToList(Key)
			sItem = hItem
			end
		end
		

::METHOD HoldMessage

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Collection = .LOCAL["AlarmManager.Messages"]

	idList = dlg.idOutboxList
	hList = self~GetListControl(idList)
	if hList~SelectedItems > 0 then do
		sItem = hList~LastSelected
		do hList~SelectedItems while sItem \= -1
			ItemInfo. = hList~ItemInfo(sItem, 1)
			Key = ItemInfo.!TEXT
			hItem = hList~PreviousSelected(sItem)
			Entity = Collection[Key]
      	if Entity["!QSTATUS"]~wordpos("HOLD") = 0 then do
      		Entity["!QSTATUS"] = space("HOLD" Entity["!QSTATUS"])
				ItemInfo. = hList~ItemInfo(sItem, 0)
      		hList~Modify(sItem, 0, ItemInfo.!TEXT, .LOCAL["ControlCenter.iIconMessageStatus"] + 5)
   	   	end
			sItem = hItem
			end
		end
		

::METHOD ReleaseMessage

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Collection = .LOCAL["AlarmManager.Messages"]

	idList = dlg.idOutboxList
	hList = self~GetListControl(idList)
	if hList~SelectedItems > 0 then do
		sItem = hList~LastSelected
		do hList~SelectedItems while sItem \= -1
			ItemInfo. = hList~ItemInfo(sItem, 1)
			Key = ItemInfo.!TEXT
			hItem = hList~PreviousSelected(sItem)
			Entity = Collection[Key]
      	hpos = Entity["!QSTATUS"]~wordpos("HOLD")
      	if hpos > 0 then do
      		Entity["!QSTATUS"] = Entity["!QSTATUS"]~delword(hpos)
				ItemInfo. = hList~ItemInfo(sItem, 0)
      		hList~Modify(sItem, 0, ItemInfo.!TEXT, .LOCAL["ControlCenter.iIconMessageStatus"])
   	   	end
			sItem = hItem
			end
		end
		

::METHOD ReadMessages UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	if GLB.ReadMessagesIsActive then return -1
	GLB.ReadMessagesIsActive = .TRUE
	
	reply

	call AddThreadtoDirectory "ReadMessages"

	Collection = .LOCAL["AlarmManager.Messages"]
	GSM = .LOCAL["ControlCenter.Config"]["GSM"]
	
	if GSM~Initialize > 0 then do
		Entity = self~GetTokenFromId(dlg.idInboxList)

		MEM. = GSM~GetPreferredMessageStorage

		do m = 1 to MEM.1.!VALID~words
			MEM = MEM.1.!VALID~word(m)
			if MEM = "SM" | MEM = "ME" then do
				pMEM. = GSM~SetPreferredMessageStorage(MEM)
				addedIndex = 0
				if pMEM. then do index = 1 to pMEM.1.!TOTAL while addedIndex < pMEM.1.!USED
					MSG. = GSM~ReadMessage(index)
					if MSG. = OK then do
						addedIndex = addedIndex + 1
						MSG.!TOKEN = 'M'GetUniqueToken()
						MSG.!INDEX = index
						MSG.!MEM = MEM
						select
							when MSG.!STAT <= 1 then do
								MSG.!QTYPE = 'Inbox'
      						if GSM~DeleteMessage(MSG.!INDEX) then do
      							MSG.!MEM = "PC"
      							MSG.!INDEX = ""
      							end
								end
							when MSG.!STAT = 2 then do
								MSG.!QTYPE = 'Outbox'
      						MSG.!QSTATUS = "HOLD"
								end
							when MSG.!STAT = 3 then do
								MSG.!QTYPE = 'Sent'
								end
							otherwise
							end
						Key = MSG.!TOKEN
						self~SetProperties(Collection, Key, MSG.)
						self~AddMessageToList(Key)
						end
					end
				end
			end
		end

	GLB.ReadMessagesIsActive = .FALSE
	call RemoveThreadFromDirectory


::METHOD ReadMessages_ --UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	reply

	Collection = .LOCAL["AlarmManager.Messages"]
	GSM = .LOCAL["ControlCenter.Config"]["GSM"]
	
	if GSM~Initialize > 0 then do
		Entity = self~GetTokenFromId(dlg.idInboxList)

		MEM. = GSM~GetPreferredMessageStorage

		do m = 1 to MEM.1.!VALID~words
			MEM = MEM.1.!VALID~word(m)
			if MEM = "SM" | MEM = "ME" then do
				pMEM. = GSM~SetPreferredMessageStorage(MEM)

-- TODO Nokia 6310i lists first message padded with garbage !!!!!
--
      		MSG. = GSM~ListMessages("ALL")
      
      		do m = 1 to MSG.0
      			MSG.!TOKEN = 'M'GetUniqueToken()
      			MSG.!QTYPE = 'Inbox'
      			do Name over MSG.m.
      				MSG.Name = MSG.m.Name
      				end
      			if GSM~DeleteMessage(MSG.!INDEX) then do
      				MSG.!MEM = "PC"
      				MSG.!INDEX = ""
      				end
      
      			Key = MSG.!TOKEN
      			self~SetProperties(Collection, Key, MSG.)
      			self~AddMessageToList(Key)
      			end
      		end
      	end
      end


::METHOD SendMessages UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	if GLB.SendMessagesIsActive then return -1
	GLB.SendMessagesIsActive = .TRUE
	
	reply 0

	call AddThreadToDirectory "SendMessages"

	Collection = .LOCAL["AlarmManager.Messages"]
	GSM = .LOCAL["ControlCenter.Config"]["GSM"]
	idList = dlg.idOutboxList
	hList = self~GetListControl(idList)

	do until GLB.StopActivities | GLB.StopSendMessages
		sItem = 0
		do hList~Items 
trace 'I'	
			if GSM~Initialize > 0 then do
				ItemInfo. = hList~ItemInfo(sItem, 1)
				Key = ItemInfo.!TEXT
   			Entity = Collection[Key]
   			if Entity["!QSTATUS"]~wordpos("HOLD") = 0,
   			 & Entity["!TTS"] = Entity["!TTS"] then do    -- TODO check !TTS "time to send"
	   			do r = 1 to Entity["!DA"]~words
   					SMS. = GSM~SendMessage(Entity["!DA"]~word(r), Entity["!UD"])
   					self~WriteToLog(SMS.!RESULT)
  						Entity["!SCTS"] = GetTimeStamp() --MSG.!SCTS
  						Entity["!MR"] = SMS.!MR
  						Entity["!RESULT"] = SMS.!RESULT
     					Entity["!STATUS"] = SMS.!ERROR
						if Entity["!RETRY"] = .NIL then Entity["!RETRY"] = 0
   					if SMS.!ERROR = "OK" | Entity["!RETRY"] >= 3 then do
      					Entity["!QTYPE"] = "Sent"
   						self~DeleteItemFromList(idList, sItem)
   						self~AddMessageToList(Key)
							end
						else do
							Entity["!RETRY"] = Entity["!RETRY"] + 1
   						self~RefreshMessageList(idList, sItem)
							end
	   				end
   				end
   			else sItem = sItem + 1  -- this item is not ready to send, process next
trace 'O'	
   			end
   		else leave
			end
		call SleepMS(2000)
   	end

	GLB.SendMessagesIsActive = .FALSE
	call RemoveThreadFromDirectory
		

::METHOD ReceiveMessages UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg MSG.                --ReceiveMessages
	
	if GLB.Messages~datatype('N') = 1 then GLB.Messages = GLB.Messages + 1
												 else GLB.Messages = 1
	MessageId = "("GLB.Messages")" MSG.!STRING
	say "Start of ReceiveMessages:" MessageId
--	if \GLB.StopReceiveMessages then do
	do
   	GSM = .LOCAL["ControlCenter.Config"]["GSM"]
   	Collection = .LOCAL["AlarmManager.Messages"]
   	Key = ''

		MsgType = MSG.!TYPE
		   
   	select

   		when MsgType = "+CBM:" then do -- Cell Broadcast Message
		   	self~WriteToLog(MSG.!STRING)
   			end

   		when MsgType = "+CDS:" then do
		   	self~WriteToLog(MSG.!STRING)
	   		if AddSmsStatusReport(MSG.) then self~RefreshMessageList(dlg.idSentList)
	   		else do
	   			MSG.!TOKEN = 'M'GetUniqueToken()
   				MSG.!MEM = "PC"
	   			MSG.!QTYPE = "Inbox"
   				Key = MSG.!TOKEN
	   			self~SetProperties(Collection, Key, MSG.)
	   			self~AddMessageToList(Key)
	   			end
   			end

   		when MsgType = "+CDSI:" then do
		   	self~WriteToLog(MSG.!STRING)
   			mem = MSG.!MEM -- save value
   			MSG. = GSM~ReadMessage(MSG.!INDEX, MSG.!MEM)
   			if MSG. = "OK" then do
   				if GSM~DeleteMessage(MSG.!INDEX) then do
   					MSG.!MEM = "PC"
   					MSG.!INDEX = ""
   					end
   				else MSG.!MEM = mem
		   		if AddSmsStatusReport(MSG.) then self~RefreshMessageList(dlg.idSentList)
		   		else do
		   			MSG.!TOKEN = 'M'GetUniqueToken()
		   			MSG.!QTYPE = "Inbox"
  	 					Key = MSG.!TOKEN
	  		 			self~SetProperties(Collection, Key, MSG.)
	  		 			self~AddMessageToList(Key)
	  		 			end
   				end
   			end

   		when MsgType = "+CMT:" then do
--		   	self~WriteToLog(MSG.!STRING)
   			MSG.!TOKEN = 'M'GetUniqueToken()
   			MSG.!MEM = "PC"
   			MSG. = GetCmdFromMessage(MSG.)
   			Key = MSG.!TOKEN
	   		MSG.!QTYPE = "Inbox"
   			self~SetProperties(Collection, Key, MSG.)
   			self~AddMessageToList(Key)
  				if MSG.!CMD \= '' then self~ProcessIncommingSms(Collection[Key])
   			end
   
   		when MsgType = "+CMTI:" then do
		   	self~WriteToLog(MSG.!STRING)
   			mem = MSG.!MEM -- save value
   			MSG. = GSM~ReadMessage(MSG.!INDEX, MSG.!MEM)
--   			self~WriteToLog(MSG.!RESULT)
   			if MSG. = "OK" then do
   				MSG.!TOKEN = 'M'GetUniqueToken()
   				if GSM~DeleteMessage(MSG.!INDEX) then do
   					MSG.!MEM = "PC"
   					MSG.!INDEX = ""
   					end
   				else MSG.!MEM = mem
	   			MSG. = GetCmdFromMessage(MSG.)
   				Key = MSG.!TOKEN
	   			MSG.!QTYPE = "Inbox"
   				self~SetProperties(Collection, Key, MSG.)
   				self~AddMessageToList(Key)
	  				if MSG.!CMD \= '' then self~ProcessIncommingSms(Collection[Key])
   				end
   			end
   
   		when MsgType = "+CIEV:" then do
   			parse var MSG.!STRING . indDescr ',' indValue
   			select
   				when IndDescr = "rssi" then do
   					self~SetReceivedSignal(indValue)
   					end

   				otherwise
   				end
   			end
   
   		otherwise
	   	self~WriteToLog(MSG.!STRING)
   		end
   	end

	say "End of ReceiveMessages:" MessageId
	

::METHOD ProcessIncommingSms UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)
	
	use arg Msg
	
	reply 0
	call AddThreadtoDirectory "ProcessIncommingSms"

	UserKey = GetUserKeyByNumber(Msg["!OA"])

	if UserKey = .NIL then do
		if Msg.["!CMD"] = "EQC" then do
			parse value Msg["!UD"] with . . Number NewNumber .
			UserKey = GetUserKeyByNumber(Key2Num(Number))
			end
		end
		
	if UserKey \= .NIL then do
		User = .LOCAL["Contacts.Users"][UserKey]
		Msg["!USER"] = UserKey
		if User["!PIN"] \= .NIL & User["!PIN"] \= "" then do
			-- user has authority to send ActionSMS
			if Msg["!PIN"] == User["!PIN"] then self~ProcessActionSMS(Msg, User)
													 else self~SendSmsReply(Msg, "ACC0815I  Command rejected, invalid PIN")
			end
		else do
			-- no SMS back to user
			say "User" User["!DISPLAYAS"] "TOKEN("User["!TOKEN"]") is not authorized"
			end
		end
	call RemoveThreadFromDirectory


::METHOD ProcessActionSMS UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)
trace 'I'	
	use arg Msg, User

	Action = Msg["!CMD"]
	TAB = '09'x

	select 
		when Action = "ACK" then do
			-- ACK alarmid
			parse value Msg["!UD"] with . . Key .
			
			Key = Key~left(1)~translate || Key2Num(Key~substr(2))

			AlarmKey = ''
			select
				when Key~left(1) = 'A' then do
					AlarmKey = Key
					end
				when Key~left(1) = 'M' then do
					OutMsg = .LOCAL["AlarmManager.Messages"][Key]
					if OutMsg \= .NIL then AlarmKey = OutMsg["!ALARM"]
											else self~SendSmsReply(Msg, "ACC0815I  ACK Command rejected, Msg" Key "not found")
					end
				otherwise
				self~SendSmsReply(Msg, "ACC0815I  ACK Command rejected," Key "is an invalid identifier")
				end
				
			Alarm = .LOCAL["AlarmManager.Alarms"][AlarmKey]
			if Alarm \= .NIL then do
				Msg["!ALARM"] = AlarmKey
				self~MonitorAlarm(AlarmKey, 'ACK', Msg["!TOKEN"])
				self~SendSmsReply(Msg, "ACC0815I  ACK Command accepted for Alarm" AlarmKey)
				end
			else self~SendSmsReply(Msg, "ACC0815I  ACK Command failed, Alarm" AlarmKey "not found")
			end

		when Action = "ACQ" then do
			-- ACQ  ONCALL-MVS
			parse value Msg["!UD"] with . . GroupName
			self~SendSmsReply(Msg, self~ProcessACQ(GroupName, Msg["!USER"]))
			end

		when Action = "ALARM" then do
			-- ALARM .....
			end

		when Action = "CHG" then do
			-- CHG alarmid newSeverity
			end

		when Action = "CMD" then do
			-- Cmd SY2 START TCPIP
			parse value Msg["!UD"] with . . System Command
			MyQueue = .AOMrsQueue~new(.LOCAL["ControlCenter.Config"]["TRXid"])
         MyQueue~QueueAOMrsQueue(.LOCAL["ControlCenter.Config"]["RXQ"]'P2P_'System~translate, 0, MyQueue~Name, 'CMDRSP .' Command)
         q. = MyQueue~PullAOMrsQueue(30, 'A Timeout has occurred !')
			SMStext = ''
			do i = 1 to q.AOQLINE.0
			   if SMStext~length + 2 + q.AOQLINE.i~length > 160 then do
					self~SendSmsReply(Msg, SMStext)
	         	SMStext = q.AOQLINE.i
	         	end
	        	else do
	         	if SMStext~length > 0 then SMStext = SMStext || '0d0a'x || q.AOQLINE.i
							 	         	 else SMStext = q.AOQLINE.i
	         	end
         	end
			if SMStext~length > 0 then self~SendSmsReply(Msg, SMStext)
			MyQueue~DeleteAOMrsQueue
			end

		when Action = "END" then do
			-- END alarmid [SOLVED | CLOSED | PROPAGATED ]
			parse value Msg["!UD"] with . . AlarmKey Status .
			
			AlarmKey = AlarmKey~left(1)~translate || Key2Num(AlarmKey~substr(2))
			Alarm = .LOCAL["AlarmManager.Alarms"][AlarmKey]
			if Alarm \= .NIL then do
				Status = Status~translate
				select
					when '765833'~abbrev(Key2Num(Status)) then Type = 'Solved'
					when 'SOLVED'~abbrev(Status) then Type = 'Solved'
					when '256733'~abbrev(Key2Num(Status)) then Type = 'Closed'
					when 'CLOSED'~abbrev(Status) then Type = 'Closed'
					when '29727733'~abbrev(Key2Num(Status)) then Type = 'Bypassed'
					when 'BYPASSED'~abbrev(Status) then Type = 'Bypassed'
					otherwise
					self~SendSmsReply(Msg, "ACC0815I  END Command rejected for Alarm "AlarmKey", "Status" is not a valid option")
					end
				if Type \= '' then do
					Msg["!ALARM"] = AlarmKey
					self~MonitorAlarm(AlarmKey, 'Close', Msg["!TOKEN"])
					self~SendSmsReply(Msg, "ACC0815I  END Command accepted for Alarm" AlarmKey)
					end
				end
			else self~SendSmsReply(Msg, "ACC0815I  END Command failed, Alarm" AlarmKey "not found")
			end

		when Action = "EQC" then do
			-- EQC number newnumber
			parse value Msg["!UD"] with . . OldNumber NewNumber .
			
			OldNumber = Key2Num(OldNumber)
			NewNumber = Key2Num(NewNumber)

			if Msg["!OA"] == NewNumber then do
   			select
   				when User["!HOMEMOBILE"]~space(0) == OldNumber then do
   					User["!HOMEMOBILE"] = NewNumber
   					self~SendSmsReply(Msg, "ACC0815I  Number of HomeMobile changed from" OldNumber "to" NewNumber)
   					end
   				when User["!BUSINESSMOBILE"]~space(0) == OldNumber then do
   					User["!BUSINESSMOBILE"] = NewNumber
   					self~SendSmsReply(Msg, "ACC0815I  Number of BusinessMobile changed from" OldNumber "to" NewNumber)
   					end
   				otherwise
   				self~SendSmsReply(Msg, "ACC0815I  EQC Command failed for" OldNumber)
   				end
   			end
   		else self~SendSmsReply(Msg, "ACC0815I  EQC Command rejected, originating address" Msg["!OA"] "does not match new number" NewNumber)
			end

		when Action = "NAK" then do
			-- NAK alarmid reason
			end

		when Action = "PIN" then do
			-- PIN newpin       
			if Msg["!PIN2"]~length >= 4 & Msg["!PIN2"] \== User["!PIN"] then do
				User["!PIN"] = Msg["!PIN2"]
				User["!PINDATE"] = GetTimeStamp()
				self~SendSmsReply(Msg, "ACC0815I  New PIN accepted")
				end
			else do
				self~SendSmsReply(Msg, "ACC0815I  New PIN rejected")
				end
			end

		when Action = "PING" then do
			-- PING
			self~SendSmsReply(Msg, "ACC0815I  PING Command was received at" Msg["!SCTS"])
			end

		when Action = "RESUME" then do
			-- RESUME alarmid
			end

		when Action = "SUSPEND" then do
			-- SUSPEND alarmid
			end

		otherwise
		self~SendSmsReply(Msg, "ACC0815I  Command" Action "not supported.")
		end
			

::METHOD ProcessACQ UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	TAB = '09'x

	use arg argGroup, argUser, argOptions
	
	GroupName = argGroup
	UserKey = argUser
	
	Prefix = "ONCALL-"
	GroupName = GroupName~space
	if GroupName~left(Prefix~length) \= Prefix then GroupName = Prefix || GroupName
	GroupKey = GetGroupKeyByName(GroupName)
	if GroupKey \= .NIL then do
		Group = .LOCAL["Contacts.Groups"][GroupKey]
		if Group["!CHECKONDUTY"] then do
			Members = Group["!MEMBERS"]
			NewMembers = ''
			MemberOfGroup = .FALSE
			SetMemberOfGroup = .FALSE
			do until Members~length=0
				parse var Members Member ConnData (TAB) Members
				w = ConnData~wordpos("OnDuty")
--				if Member = Msg["!USER"] then do
				if Member = UserKey then do
					MemberOfGroup = .TRUE
					if w > 0 then do
						ACQ = "ACC0815I  ACQ Command rejected, User already on duty"
						leave
						end
					SetMemberOfGroup = .TRUE
					ConnData = (ConnData "OnDuty")~space
					end
				else if w > 0 & Group["!CHECKASSIGN"] then ConnData = ConnData~delword(w)
				NewMembers = NewMembers || Member ConnData || TAB
				end
			if MemberOfGroup then do
				if SetMemberOfGroup then do
					Group["!MEMBERS"] = NewMembers
					ACQ = "ACC0815I  ACQ Command accepted for Group" GroupName
--					self~ProcessVoiceCall
					end

--				NewNumber = .LOCAL["Contacts.Users"][UserKey]["!BUSINESSMOBILE"]~space(0)
--
--				call SetExtension GroupName NewNumber
--  				parse value RESULT with RC FromNumber ToNumber
--
--
--            if RC = 1 then do
--            	MSG.!UD = 'Extension for Group' GroupName 'set from' FromNumber 'to' ToNumber
--        			drop Recipients.
--        			Recipients.1 = ToNumber
--        			Recipients.2 = FromNumber
--            	end
--            else do
--            	MSG.!UD = 'SetExtension failed for' GroupName NewNumber". You must perform this operation yourself"
--			    	Recipients. = ExpandContacts(GroupKey, "!BUSINESSMOBILE")
--            	end
--            ACQ = ACQ || '0A'x || MSG.!UD
--               
--            if argOptions~translate~wordpos('NOPAGE') = 0 then do
--         		do r over Recipients.
--    					MSG.!DA = Recipients.r~space(0)
--           			MSG.!TTS = GetTimeStamp()
--           			self~AddMessageToOutbox(MSG.)
--     					end
--              	end
     			
				end
			else ACQ = "ACC0815I  ACQ Command rejected, User is not a member of group" GroupName
			end
		else ACQ = "ACC0815I  ACQ Command rejected, Group" GroupName "not valid for ACQ"
		end
	else ACQ = "ACC0815I  ACQ Command rejected, Group" GroupName "not found"

	return ACQ
	

::METHOD ProcessVoiceCall UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Msg, Text
	
	GSM = .LOCAL["ControlCenter.Config"]["GSM"]
	if GSM~Initialize > 0 then do
		Command = "ATD+4369917662816;"
		AT. = GSM~AT(Command)
		end

	return
	

::METHOD SendSmsReply UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Msg, Text
	
	MSG.!ALARM = Msg["!ALARM"]
	MSG.!TOKEN = 'M'GetUniqueToken()
	MSG.!DA = Msg["!OA"]
	MSG.!TIQ = GetTimeStamp()
	MSG.!TTS = MSG.!TIQ
	MSG.!UDL = Text~length
	MSG.!UD = Text

	Key = MSG.!TOKEN
	MSG.!QTYPE = "Outbox"
	self~SetProperties(.LOCAL["AlarmManager.Messages"], Key, MSG.)
	self~AddMessageToList(Key)


::METHOD WriteToLog UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)
	
	use arg Text
	
	reply

	hControl = self~GetEditControl(dlg.idLog)
	if hControl \= .NIL then do
		sLines = hControl~lines
		sLineIndex = hControl~LineIndex(sLines)
		sLineLength = hControl~LineLength(sLines)
		sSelect = sLineIndex+sLineLength
		hControl~Select(sSelect, sSelect)
		hControl~ReplaceSelText(Text'0d0a'x)
		hControl~EnsureCaretVisibility
		end

		
::METHOD InitPolicyDirectory

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Collection = .LOCAL["AlarmManager.Policies"]

	Policy.!NAME = 			1101
	Policy.!DESCRIPTION = 	1102
	
	Policy.!SEVERITY = 		1201
	Policy.!CATEGORY = 		1202
	Policy.!MESSAGE = 		1203
	Policy.!DUPLICATE = 		12041
	Policy.!UNIQUE = 			12042

	Policy.!CONTACT = 		1301
	Policy.!ACKANY = 			13021
	Policy.!ACKALL = 			13022
	Policy.!ACKNONE = 		13023
	Policy.!ACKTIMEOUT = 	1303
	Policy.!ACKRETRIES = 		1304
	Policy.!ACKESCALATION = 1305

	Policy.!ESCALATION = 	1401
	Policy.!TIMEOUT = 		1402

	Policy.!NOTES = 			1501

	Key = GLB.EntityHeader
	self~SetProperties(Collection, Key, Policy.)

	self~InitPolicyList



::METHOD AddPolicyToList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hList, Key

	if arg(1,'Omitted') then hList = self~GetListControl(dlg.idPolicyList)
	if GLB.PolicyListInit \= 1 then self~InitPolicyList(hList)

	Entity = .LOCAL["AlarmManager.Policies"][Key]

	hList~Addrow(, .LOCAL["ControlCenter.iIconPolicy"],,
						Entity['!NAME'],,
						Entity['!TOKEN'],,
						Entity['!DESCRIPTION'],,
						Entity['!SEVERITY'],,
						Entity['!CATEGORY'],,
						Entity['!MESSAGE'],,
						Entity['!CONTACT'])
						


::METHOD InitPolicyList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hList

	if GLB.PolicyListInit \= 1 then do
		GLB.PolicyListInit = 1
		if arg(1,'Omitted') then hList = self~GetListControl(dlg.idPolicyList)

		hList~InsertColumn(0,"Name", 80)
		hList~InsertColumn(1,"Token", 0)
		hList~InsertColumn(2,"Description", 170)
		hList~InsertColumn(3,"Severity", 45)
		hList~InsertColumn(4,"Category", 45)
		hList~InsertColumn(5,"Message", 45)
		hList~InsertColumn(6,"Contact", 80)

		hList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
									.LOCAL["ControlCenter.Config"]["SmallIconX"],,
									.LOCAL["ControlCenter.Config"]["SmallIconY"])
		end


::METHOD RefreshPolicyList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hList = self~GetListControl(dlg.idPolicyList)
	hList~DeleteAll
	do Key over .LOCAL["AlarmManager.Policies"]
		if Key \= GLB.EntityHeader then self~AddPolicyToList(, Key)
		end


::METHOD AddPolicy UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Policy. = self~GetProperties(.LOCAL["AlarmManager.Policies"])
	dlg = .PolicyDlg~new(Policy.,,,,"WIZARD")

	if dlg~InitCode \= 0 then do; say "Dialog init did not work"; exit; end
	dlg~CreateCenter(320, 200, "Policy Properties", "VISIBLE NOMENU",,"Arial",8)

	if dlg~Execute("SHOWTOP") = 1 then do
--		Key = Policy.1101
		Policy.!TOKEN = 'P'GetUniqueToken()
		Key = Policy.!TOKEN
		self~SetProperties(.LOCAL["AlarmManager.Policies"], Key, Policy.)
		self~AddPolicyToList(, Key)
--		.LOCAL["AlarmManager.Policies"][Key]["hTreeItem"] = self~AddItemToTree(, dlg.hTreePolicy, .LOCAL["AlarmManager.Policies"][Key]["!NAME"], .LOCAL["ControlCenter.iIconPolicy"], .LOCAL["ControlCenter.iIconPolicySelected"])
		end

	dlg~deinstall


::METHOD EditPolicy

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key

	Policy. = self~GetProperties(.LOCAL["AlarmManager.Policies"], Key)

	dlg = .PolicyDlg~new(Policy.,,,,"WIZARD")
	dlg~CreateCenter(320, 200, "Policy Properties", "VISIBLE NOMENU",,"Arial",8)

	if dlg~Execute("SHOWTOP") = 1 then do
--		if Key \= Policy.1101 then do
--			self~DeletePolicy(Key)
--			Key = Policy.1101
--			Policy.hTreeItem = self~AddItemToTree(, dlg.hTreePolicy, Key, .LOCAL["ControlCenter.iIconPolicy"], .LOCAL["ControlCenter.iIconPolicySelected"])
--			self~SetProperties(.LOCAL["AlarmManager.Policies"], Key, Policy.)
--			self~AddPolicyToList(, Key)
--			end
--		else self~SetProperties(.LOCAL["AlarmManager.Policies"], Key, Policy.)
		self~SetProperties(.LOCAL["AlarmManager.Policies"], Key, Policy.)
		self~RefreshPolicyList
-- TODO refresh Policy in Tree if necessary
--		.LOCAL["AlarmManager.Policies"][Key]["hTreeItem"]
		end

	dlg~deinstall


::METHOD DeletePolicy

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key

	self~DeleteItemFromList(dlg.idPolicyList,, Key)
	self~DeleteItemFromTree(.LOCAL["AlarmManager.Policies"][Key]["hTreeItem"])
	.LOCAL["AlarmManager.Policies"]~remove(Key)


::METHOD SelectPolicy

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)
trace 'I'
	use arg Severity, Category, Symptom          -- SelectPolicy
	
	-- select best match from Policy directory
	Key = .NIL
	RegExp = .RegularExpression~new(, 'MINIMAL')
	Collection = .LOCAL["AlarmManager.Policies"]

	BestMatch = 0
	Policies = ''
	-- Get best match for category
	do Entity over Collection
		Policy = Collection[Entity]
		RC = RegExp~parse(Policy["!CATEGORY"])
		if RC = 0 then do
			if RegExp~match(Category) then do
				-- successful match 
				Match = RegExp~Position
				select
					when Match = BestMatch then do
						Policies = Policies Policy["!TOKEN"]
						end
					when Match > BestMatch then do
						BestMatch = Match
						Policies = Policy["!TOKEN"]
						end
					otherwise
					end
				end
			end
		else do
			-- invalid regular expression in category
         self~WriteToLog("Invalid regular expression" Policy["!CATEGORY"] "in category of policy" Policy["!NAME"] Policy["!TOKEN"] )
			end
		end
	
	BestMatch = 0

	sPolicies = ''
	BestMatch = 0
	do i = 1 to Policies~words
		-- Get best match for severity
		Policy = Collection[Policies~word(i)]
		if Policy["!SEVERITY"]~wordpos(Severity) > 0 then do
			Match = 6 - Policy["!SEVERITY"]~words
			select
				when Match = BestMatch then do
					sPolicies = sPolicies Policy["!TOKEN"]
					end
				when Match > BestMatch then do
					BestMatch = Match
					sPolicies = Policy["!TOKEN"]
					end
				otherwise
				end
			end
		end
		
	Policies = ''
	BestMatch = 0
	do i = 1 to sPolicies~words
		-- Get best match for message
		Policy = Collection[sPolicies~word(i)]
		RC = RegExp~parse(Policy["!MESSAGE"])
		if RC = 0 then do
			if RegExp~match(Symptom) then do
				-- successful match 
				Match = RegExp~Position
				select
					when Match = BestMatch then do
						Policies = Policies Policy["!TOKEN"]
						end
					when Match > BestMatch then do
						BestMatch = Match
						Policies = Policy["!TOKEN"]
						end
					otherwise
					end
				end
			end
		else do
			-- invalid regular expression in category
         self~WriteToLog("Invalid regular expression" Policy["!MESSAGE"] "in message of policy" Policy["!NAME"] Policy["!TOKEN"] )
			end
		end
		
	if Policies~words = 0 then do
      self~WriteToLog("No policy selected for category" Category)
      Key = .NIL
		end
	else Key = Policies~word(1)
	
	return Key



::METHOD InitHmcDirectory

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Collection = .LOCAL["ControlCenter.HMCs"]

	HMC.!Name = 			1101
	HMC.!HostName = 		1102
	HMC.!CommunityName = 1103
	HMC.!ApiTimeOut = 	1104
	HMC.!Notes = 			1201

	Key = GLB.EntityHeader
	self~SetProperties(Collection, Key, HMC.)

	self~InitHmcList


::METHOD GetHmcsFromRegistry

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	reply

	Collection = .LOCAL["ControlCenter.HMCs"]

	if GLB.Registry~open(GLB.Registry~Local_Machine, GLB.RegistryRoot"\HMC") \= 0 then do
		hHMC = GLB.Registry~Current_Key
		GLB.Registry~list(, HMCList.)
		do i over HMCList.
			if GLB.Registry~open(hHMC, HMCList.i) \= 0 then do

				HMC. = self~GetStemFromValue
				HMC.!Name = HMCList.i
				Key = HMC.!Name

				self~SetProperties(Collection, Key, HMC.)
				Collection[Key]["hTreeItem"] = self~AddItemToTree(, dlg.hTreeHmc, Collection[Key], "!NAME", .LOCAL["ControlCenter.iIconHmc"])
				self~AddHmcToList(, Key)

				GLB.Registry~close
				end
			else do
				say "Registry key "GLB.RegistryRoot"\HMC\"HMCList.i" not opened"
				end
			end
		GLB.Registry~close(hHMC)
		end
	else do
		GLB.Registry~Create(GLB.Registry~Local_Machine, GLB.RegistryRoot)
		GLB.Registry~Create(GLB.Registry~Local_Machine, GLB.RegistryRoot"\HMC")
		end


::METHOD PutHmcToRegistry

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg HMC

	if GLB.Registry~Open(GLB.Registry~Local_Machine, GLB.RegistryRoot"\HMC") \= 0 then do
		hHMC = GLB.Registry~Current_Key
		if GLB.Registry~Open(hHMC, HMC) = 0 then do
			GLB.Registry~Create(hHMC, HMC)
			GLB.Registry~Open(hHMC, HMC)
			end
		if hHMC \= GLB.Registry~Current_Key then do
			self~SetValue('HostName', 			.LOCAL["ControlCenter.HMCs"][HMC][1102])
			self~SetValue('CommunityName', 	.LOCAL["ControlCenter.HMCs"][HMC][1103])
			self~SetValue('ApiTimeOut', 		.LOCAL["ControlCenter.HMCs"][HMC][1104])
			self~SetValue('Notes', 				.LOCAL["ControlCenter.HMCs"][HMC][1201])
			GLB.Registry~close
			end
		GLB.Registry~close(hHMC)
		end


::METHOD DeleteHmcFromRegistry

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key

	if GLB.Registry~Open(GLB.Registry~Local_Machine, GLB.RegistryRoot"\HMC") \= 0 then do
		GLB.Registry~Delete(, Key)
		GLB.Registry~close
		end


::METHOD AddHmcToList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hList, Key

	if arg(1,'Omitted') then hList = self~GetListControl(dlg.idHmcList)
	if GLB.HmcListInit \= 1 then self~InitHmcList(hList)

	Entity = .LOCAL["ControlCenter.HMCs"][Key]

	hList~Addrow(, .LOCAL["ControlCenter.iIconHmc"],,
						Entity["!NAME"],,
						Entity["!TOKEN"],,
						Entity["!HOSTNAME"],,
						Entity["!COMMUNITYNAME"],,
						Entity["!APITIMEOUT"])


::METHOD InitHmcList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hList

	if GLB.HmcListInit \= 1 then do
		GLB.HmcListInit = 1
		if arg(1,'Omitted') then hList = self~GetListControl(dlg.idHmcList)

		hList~InsertColumn(0,"Name", 80)
		hList~InsertColumn(1,"Token", 0)
		hList~InsertColumn(2,"HostName", 80)
		hList~InsertColumn(3,"CommunityName", 50)
		hList~InsertColumn(4,"ApiTimeOut", 40)

		hList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
									.LOCAL["ControlCenter.Config"]["SmallIconX"],,
									.LOCAL["ControlCenter.Config"]["SmallIconY"])
		end


::METHOD RefreshHmcList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hList = self~GetListControl(dlg.idHmcList)
	hList~DeleteAll
	do Key over .LOCAL["ControlCenter.HMCs"]
		if Key \= GLB.EntityHeader then self~AddHmcToList(, Key)
		end


::METHOD AddHmc UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Hmc. = self~GetProperties(.LOCAL["ControlCenter.HMCs"])
	dlg = .HmcDlg~new(Hmc., "Name Other",,,"WIZARD")

	if dlg~InitCode \= 0 then do; say "Dialog init did not work"; exit; end
	dlg~CreateCenter(320, 200, "HMC Properties", "VISIBLE NOMENU",,"Arial",8)

	if dlg~Execute("SHOWTOP") = 1 then do
--		Key = Hmc.1101
		Hmc.!TOKEN = 'H'GetUniqueToken()
		Key = Hmc.!TOKEN
		self~SetProperties(.LOCAL["ControlCenter.HMCs"], Key, Hmc.)
		self~AddHmcToList(, Key)
		.LOCAL["ControlCenter.HMCs"][Key]["hTreeItem"] = self~AddItemToTree(, dlg.hTreeHmc, .LOCAL["ControlCenter.HMCs"][Key], "!NAME", .LOCAL["ControlCenter.iIconHmc"])
		self~PutHmcToRegistry(Key)
		end

	dlg~deinstall


::METHOD EditHmc

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Token

	Hmc. = self~GetProperties(.LOCAL["ControlCenter.HMCs"], Token)
	Name = Hmc.!NAME
	dlg = .HmcDlg~new(Hmc., "Name Other",,,"WIZARD")

	if dlg~InitCode \= 0 then do; say "Dialog init did not work"; exit; end
	dlg~CreateCenter(320, 200, "HMC Properties", "VISIBLE NOMENU",,"Arial",8)

	if dlg~Execute("SHOWTOP") = 1 then do
--		if Token \= Hmc.1101 then do
		if NAME \= Hmc.1101 then do
			self~DeleteHmc(NAME)
--			Token = Hmc.1101
			self~SetProperties(.LOCAL["ControlCenter.HMCs"], Token, Hmc.)
			.LOCAL["ControlCenter.HMCs"][Token]["hTreeItem"] = self~AddItemToTree(, dlg.hTreeHmc, .LOCAL["ControlCenter.HMCs"][Token], "!NAME", .LOCAL["ControlCenter.iIconHmc"], .LOCAL["ControlCenter.iIconHmcSelected"])
			self~AddHmcToList(, Token)
			end
		else self~SetProperties(.LOCAL["ControlCenter.HMCs"], Token, Hmc.)
		self~PutHmcToRegistry(Token)
		end

	dlg~deinstall


::METHOD DeleteHmc

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg Key

	self~DeleteHmcFromRegistry(Key)
	self~DeleteItemFromList(dlg.idHmcList,, Key)
	self~DeleteItemFromTree(.LOCAL["ControlCenter.HMCs"][Key]["hTreeItem"])
	.LOCAL["ControlCenter.HMCs"]~remove(Key)


::METHOD GetThreadsFromWinMgmt

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)
	reply
	hList = self~GetListControl(dlg.idThreadList)
	self~InitThreadList(hList)

	WMIObject = .OLEObject~GetObject("winmgmts:{impersonationLevel=impersonate}")
	collection = WMIObject~ExecQuery("select * from win32_process where name = 'REXX.EXE' or Name = 'REXXHIDE.EXE'")


	do p over collection
		hList~AddRow(, 0, p~Caption, p~ParentProcessId, p~ProcessId, p~Priority, p~CommandLine, p~ExecutablePath)
		end


::METHOD InitThreadList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hList

	if GLB.ThreadListInit \= 1 then do
		GLB.ThreadListInit = 1
		if arg(1,'Omitted') then hList = self~GetListControl(dlg.idThreadList)

		hList~InsertColumn(0,"Caption", 70)
		hList~InsertColumn(1,"Parent Id", 40)
		hList~InsertColumn(2,"Process Id", 40)
		hList~InsertColumn(3,"Priority", 25)
		hList~InsertColumn(4,"Command Line", 120)
		hList~InsertColumn(5,"Executable Path", 120)

		hList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
									.LOCAL["ControlCenter.Config"]["SmallIconX"],,
									.LOCAL["ControlCenter.Config"]["SmallIconY"])
		end



::METHOD DeleteItemFromList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idList, sItem, Key

	cList = self~GetListControl(idList)
	if arg(2,'Exists') then do
		if sItem \= -1 then do
			cList~Delete(sItem)
			GLB.DataHasChanged = .TRUE
			end
		end
	else do
		do sItem = 0 to cList~Items - 1
			ItemInfo. = cList~ItemInfo(sItem, 1)
			if ItemInfo.!TEXT = Key then do
				cList~Delete(sItem)
				GLB.DataHasChanged = .TRUE
				leave
				end
			end
		end


::METHOD DeleteItemFromTree

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg hItem

	if hItem \= .NIL then do
		cTree = self~GetTreeControl(dlg.idTree)
		cTree~Delete(hItem)
		GLB.DataHasChanged = .TRUE
		end

--	use arg hParent, Key
--	cTree = self~GetTreeControl(dlg.idTree)
--	hItem = cTree~Child(dlg.hParent)
--	do until hItem = 0
--		ItemInfo. = cTree~ItemInfo(hItem)
--		if ItemInfo.!Text = Key then do
--			cTree~Delete(hItem)
--			leave
--			end
--		hItem = cTree~Next(hItem)
--		end


::METHOD AddItemToTree

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg cTree, hParent, Entity, nItemText, iIcon, iIconSelected, nChildren

	if arg(1,'Omitted') then cTree = self~GetTreeControl(dlg.idTree)
	if arg(5,'Omitted') then iIcon = 0
	if arg(6,'Omitted') then iIconSelected = iIcon
	if arg(7,'Omitted') then nChildren = 1

	hItem = cTree~insert(hParent, "SORT", Entity[nItemText], iIcon, iIconSelected)
	.LOCAL["ControlCenter.Config"]["TreeIndex"][hItem] = Entity
	ItemInfo. = cTree~ItemInfo(hParent)
	if ItemInfo.!CHILDREN \= nChildren then
	cTree~modify(hParent,,
					 ItemInfo.!TEXT,,
					 ItemInfo.!IMAGE,,
					 ItemInfo.!SELECTEDIMAGE,,
					 ItemInfo.!STATE,,
					 nChildren)
--	if ItemInfo.!State~pos("EXPANDED") > 0 then cTree~select(hItem)
--														else cTree~select(hParent)
	GLB.DataHasChanged = .TRUE
	return hItem


::METHOD SetProperties

	expose GLB. dlg.
--	RC = trace(GLB.TraceOpt)

	use arg Collection, Key, Stem.

	if Key \= GLB.EntityHeader then GLB.DataHasChanged = .TRUE
	
	if arg(2, 'Exists') then do
--		parse var Key Compound1 '.' Compound2
--		if Stem. = Compound1'.' then do
--			Key = value("Stem."Collection[GLB.EntityHeader][Compound2])
--			Stem.Compound2 = Key
--			end
		if \Collection~HasEntry(Key) then Collection[Key] = .directory~new
		Entity = Collection[Key]
		end
	else Entity = Collection

	select
		when Key = GLB.EntityHeader then do Property over stem.
			Entity[Property] = Stem.Property
			Entity[Stem.Property] = Property
			end
		when Collection[GLB.EntityHeader] = .NIL then do Property over stem.
			Entity[Property] = Stem.Property
			end
		otherwise
		do Property over Collection[GLB.EntityHeader]
			if \Property~datatype('N') then Entity[Property] = ""
			end
		do Property over stem.
			if Property~datatype('N') then do
				hProperty = Collection[GLB.EntityHeader][Property]
				if hProperty \= .NIL then Entity[hProperty] = Stem.Property
											else Entity[Property] = Stem.Property
				end
			else do
				Entity[Property] = Stem.Property
				end
			end
		end

	return Key

::METHOD GetProperties

	expose GLB. dlg.
  	RC = trace(GLB.TraceOpt)

	use arg Collection, Key

	if arg(2, 'Exists') then do
		if Key = .NIL then Entity = Collection[GLB.EntityHeader]
						  else Entity = Collection[Key]
		end
	else do
		Entity = Collection[GLB.EntityHeader]
		Key = .NIL
		end

	select
		when Key = GLB.EntityHeader then do Property over Entity
			if \Property~datatype('N') then Stem.Property = Entity[Property]
			end
		when Key = .NIL then do Property over Entity
			if Property~datatype('N') then Stem.Property = ""
			end
		when Collection[GLB.EntityHeader] = .NIL then do Property over Entity
			Stem.Property = Entity[Property]
			Entity[Property] = Stem.Property
			end
		otherwise do Property over Entity
			hProperty = Collection[GLB.EntityHeader][Property]
			if hProperty \= .NIL then Stem.hProperty = Entity[Property]
--  			Stem.Property = Entity[Property]
			end
		end

	return Stem.


::METHOD GetValue

	expose GLB. dlg.
--	RC = trace(GLB.TraceOpt)

	use arg KeyName

	Stem. = GLB.Registry~GetValue(, KeyName)
	if Stem. = "RETSTEM." then return Stem.Data
								 else return ''

::METHOD SetValue

	expose GLB. dlg.
--	RC = trace(GLB.TraceOpt)

	use arg argName, argValue, argType

	if arg(3,"Omitted") then argType = "NORMAL"
	if argValue \= "" then do
		GLB.Registry~SetValue(, argName, argValue, argType)
		end


::METHOD GetStemFromValue UNGUARDED

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	q. = GLB.Registry~Query
	GLB.Registry~ListValues(, lv.)
	do i=1 to q.values
--   	lvtype = lv.i.type
--   	select
--   		when lvtype = 'MULTI' then do
--   			oldValue = value('Stem.!'lv.i.name~space(0), lv.i.data)
--   			end
--   		otherwise
			oldValue = value('Stem.!'lv.i.name~space(0), lv.i.data)
--   		end
		end

	return Stem.


::METHOD InitUserStem

	use arg User.

	User.1201 = ''
	User.1202 = ''
	User.1203 = ''
	User.1204 = ''
	User.1205 = ''

	User.1301 = ''
	User.1302 = ''
	User.1303 = ''
	User.1304 = ''
	User.1305 = ''
	User.1306 = ''
	User.1307 = ''
	User.1308 = ''

	User.1401 = ''
	User.1402 = ''
	User.1403 = ''
	User.1404 = ''
	User.1405 = ''
	User.1406 = ''
	User.1407 = ''
	User.1408 = ''
	User.1409 = ''
	User.1410 = ''
	User.1411 = ''
	User.1412 = ''

	User.1601 = ''
	User.1602 = ''

	return User.


::METHOD InitGroupStem

	use arg Group.

	Group.1101 = ''
	Group.1102 = ''
	Group.1103 = ''

	Group.1201 = ''
	Group.1202 = ''
	Group.1203 = ''
	Group.1204 = ''
	Group.1205 = ''
	Group.1206 = ''
	Group.1207 = ''

	Group.1301 = ''

	return Group.


::METHOD OnSize

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg dummy, sizeinfo
	if self~GetStaticControl(dlg.idSeparatorX) == .nil then return
--	msg = self~PeekDialogMessage
--	if msg~left(6) = "ONSIZE" then return    /* not the last size event message */
	
	dlg.cx = binaryand(sizeinfo, "0x0000FFFF") / self~FactorX
	dlg.cy = binaryand(sizeinfo, "0xFFFF0000") % X2D("FFFF") / self~FactorY
	if dlg.cy < 100 then return

	self~GetStaticControl(dlg.idSeparatorX)~Resize(dlg.cx, 1)
	self~GetStaticControl(dlg.idSeparatorX)~Update

	self~ResizeTree
	self~ResizeList

	RSSs = .array~of(dlg.idStatusRSS0,,
						  dlg.idStatusRSS1,,
						  dlg.idStatusRSS2,,
						  dlg.idStatusRSS3,,
						  dlg.idStatusRSS4,,
						  dlg.idStatusRSS5)
	
	do RSS over RSSs
		hRSS = self~GetStaticControl(RSS)
		hRSS~Move( 5+6*(RSS-dlg.idStatusRSS0), dlg.cy-7)
		end

	Lights = .array~of(dlg.idStatusDTR,,
							 dlg.idStatusDSR,,
							 dlg.idStatusCTS,,
							 dlg.idStatusRLSD,,
							 dlg.idStatusERR,,
							 dlg.idStatusRING)
	
	do Light over Lights
		hLight = self~GetStaticControl(Light)
		hLight~Move( 60+20*(Light-dlg.idStatusDtr), dlg.cy-10)
		end


--	self~GetStaticControl(dlg.idSeparatorY)~Move(dlg.cx, 1)
--	self~GetStaticControl(dlg.idSeparatorY)~Resize(dlg.cx, 1)


::METHOD ResizeTree

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	TreeX = dlg.cx/4
	TreeY = dlg.cy-5
	if .LOCAL["ControlCenter.Config"]["ViewStatusBar"] then TreeY = TreeY - 12
		
	cTree = self~GetTreeControl(dlg.idTree)
	cTree~Resize(TreeX, TreeY)


::METHOD ResizeList

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	if self~CurrentControl \= .Nil then do
   	if .LOCAL["ControlCenter.Config"]["ViewTree"] then do
   		dlg.ListX = dlg.cx/4
   		dlg.ListY = 5
   		dlg.ListCX = dlg.cx/4*3
   		dlg.ListCY = dlg.cy-5
   		end
   	else do
   		dlg.ListX = 0
   		dlg.ListY = 5
   		dlg.ListCX = dlg.cx
   		dlg.ListCY = dlg.cy-5
   		end
		if .LOCAL["ControlCenter.Config"]["ViewStatusBar"] then dlg.ListCY = dlg.ListCY - 12
   	
   	self~CurrentControl~Move(dlg.ListX, dlg.ListY)
		self~CurrentControl~Resize(dlg.ListCX, dlg.ListCY)
		self~CurrentControl~Update
		end


::METHOD OnSeparatorClick

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	do while self~IsMouseButtonDown("LEFT") = 1
		parse value self~CursorPos with CursorX CursorY
		CursorShape = self~Cursor_Wait
		end
	self~RestoreCursorShape(CursorShape)
	parse value self~CursorPos with CursorX CursorY

	cTree = self~GetTreeControl(dlg.idTree)
	parse value cTree~GetPos with TreeX TreeY
	parse value cTree~GetSize with TreeCX TreeCY
--	parse value cSep~GetPos with SepX SepY
	cTree~Resize(CursorX/self~FactorY - TreeCX - 10, TreeCY)

--	cSep = self~GetStaticControl(dlg.idSeparatorY)
	cSep = self~GetListControl(dlg.idSeparatorY)
	parse value cSep~GetPos with SepX SepY
  	cSep~Move(CursorX/self~FactorY - TreeX - 5, SepY/self~FactorY)


::METHOD OnSeparatorGotFocus

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	if self~IsMouseButtonDown("LEFT") = 1 then do
		say 'Hello'
		end

::METHOD OnSeparatorLostFocus

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	if self~IsMouseButtonDown("LEFT") = 1 then do
		say 'Hello'
		end


::METHOD OnTreeDoubleClick

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg DlgId

	if DlgId = dlg.idTree then do
		cTree = self~GetTreeControl(dlg.idTree)
		hItem = cTree~Selected
		Entity = .LOCAL["ControlCenter.Config"]["TreeIndex"][hItem]
		select
			when dlg.hTreeMobile = hItem & cTree~Child(dlg.hTreeMobile) = 0 then self~AddMobile
			when dlg.hTreeAlarm = hItem & cTree~Child(dlg.hTreeAlarm) = 0 then self~AddAlarm
			when dlg.hTreeUser = hItem & cTree~Child(dlg.hTreeUser) = 0 then self~AddUser
			when dlg.hTreeGroup = hItem & cTree~Child(dlg.hTreeGroup) = 0 then self~AddGroup
			when dlg.hTreePolicy = hItem & cTree~Child(dlg.hTreePolicy) = 0 then self~AddPolicy
			when dlg.hTreeHmc = hItem & cTree~Child(dlg.hTreeHmc) = 0 then self~AddHmc
			when cTree~IsAncestor(dlg.hTreeUser, hItem) then self~EditUser(Entity["!TOKEN"])
			when cTree~IsAncestor(dlg.hTreeGroup, hItem) then self~EditGroup(Entity["!TOKEN"])
			when cTree~IsAncestor(dlg.hTreePolicy, hItem) then self~EditPolicy(Entity["!TOKEN"])
			when cTree~IsAncestor(dlg.hTreeHmc, hItem) then self~EditHmc(Entity["!TOKEN"])
			otherwise
			end
		end


::METHOD OnTreeRightClick

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg DlgId

	if DlgId = dlg.idTree then do
		cTree = self~GetTreeControl(dlg.idTree)
		parse value cTree~GetPos with tx ty
		parse value self~CursorPos with cx cy
		ht = cTree~HitTest(cx-tx*self~FactorX, cy-ty*self~FactorY)
		parse var ht sItem .
		if sItem > 0 then do
			cTree~select(sItem)
			hItem = cTree~Selected
			Entity = .LOCAL["ControlCenter.Config"]["TreeIndex"][hItem]
			if Entity \= .NIL then say "Right Clicked on" Entity["!TOKEN"]
			end
		end


::METHOD OnTreeExpanding

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idTree, hItem, cState

	cTree = self~GetTreeControl(idTree)

	if cState = "COLLAPSED" then do
		select
			when hItem = dlg.hTreeUser then do
				return
				if cTree~Child(hItem) = 0 then do i over .LOCAL["Contacts.Users"]
					cTree~insert(hItem, "SORT", i, 2)
					end
				end
			when hItem = dlg.hTreeGroup then do
				return
				end
			when hItem = dlg.hTreePolicies then do
				return
				end
			when hItem = dlg.hTreeHMC then do
				if cTree~Child(hItem) = 0 then do hmc over .LOCAL["ControlCenter.HMCs"]
					cTree~insert(hItem, "SORT", hmc, 2)
					end

				end
			otherwise
			end
		cTree~Expand(hItem)
		end

	if cState = "EXPANDED" then do
		select
			when hItem = dlg.hTreeUser then do
				if cTree~Child(sItem) \= 0 then cTree~CollapseAndReset(sItem)
				end
			when hItem = dlg.hTreeGroup then do
				end
			when hItem = dlg.hTreePolicies then do
				end
			otherwise
			end
		end


::METHOD OnTreeSelChanging

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	UpdateRequired = 0

	Type = self~GetSelectedTreeItemType
	if self~SelectedTreeItemType = Type then return
	self~SelectedTreeItemType = Type

	if self~CurrentControl \= .Nil then	do
		self~CurrentControl~HideFast
		UpdateRequired = 1
		end

	select
		when self~SelectedTreeItemType = dlg.hTreeMobile then do
			self~CurrentControl = self~GetListControl(dlg.idMobileList)
			end
		when self~SelectedTreeItemType = dlg.hTreeAlarm then do
			self~CurrentControl = self~GetListControl(dlg.idAlarmList)
			end
		when self~SelectedTreeItemType = dlg.hTreeUser then do
			self~CurrentControl = self~GetListControl(dlg.idUserList)
			end
		when self~SelectedTreeItemType~word(1) = dlg.hTreeUser then do
			hItem = self~SelectedTreeItemType~word(2)
			hUserDetailList = self~GetListControl(dlg.idUserDetailList)
			Entity = .LOCAL["ControlCenter.Config"]["TreeIndex"][hItem]
			self~AddUserDetailToList(Entity["!TOKEN"], hUserDetailList)
			self~CurrentControl = hUserDetailList
			end
		when self~SelectedTreeItemType = dlg.hTreeGroup then do
			self~CurrentControl = self~GetListControl(dlg.idGroupList)
			end
		when self~SelectedTreeItemType~word(1) = dlg.hTreeGroup then do
			hItem = self~SelectedTreeItemType~word(2)
			hGroupDetailList = self~GetListControl(dlg.idGroupDetailList)
			Entity = .LOCAL["ControlCenter.Config"]["TreeIndex"][hItem]
			self~AddGroupDetailToList(Entity["!MEMBERS"], hGroupDetailList)
			self~CurrentControl = hGroupDetailList
			end
		when self~SelectedTreeItemType = dlg.hTreeLog then do
			self~CurrentControl = self~GetEditControl(dlg.idLog)
			end
		when self~SelectedTreeItemType = dlg.hTreeMessage then do
			self~CurrentControl = self~GetListControl(dlg.idMessageList)
			end
		when self~SelectedTreeItemType = dlg.hTreeInbox then do
			self~CurrentControl = self~GetListControl(dlg.idInboxList)
			end
		when self~SelectedTreeItemType = dlg.hTreeOutbox then do
			self~CurrentControl = self~GetListControl(dlg.idOutboxList)
			end
		when self~SelectedTreeItemType = dlg.hTreeSent then do
			self~CurrentControl = self~GetListControl(dlg.idSentList)
			end
		when self~SelectedTreeItemType = dlg.hTreeDeleted then do
			self~CurrentControl = self~GetListControl(dlg.idDeletedList)
			end
		when self~SelectedTreeItemType = dlg.hTreePolicy then do
			self~CurrentControl = self~GetListControl(dlg.idPolicyList)
			end
		when self~SelectedTreeItemType = dlg.hTreeHmc then do
			self~CurrentControl = self~GetListControl(dlg.idHmcList)
			end
		when self~SelectedTreeItemType = dlg.hTreeQueues then do
			self~CurrentControl = self~GetListControl(dlg.idQueueList)
			end
		when self~SelectedTreeItemType = dlg.hTreeThreads then do
			self~CurrentControl = self~GetListControl(dlg.idThreadList)
			end
		when self~SelectedTreeItemType = dlg.hTreeControlCenter then do
			self~CurrentControl = self~GetListControl(dlg.hTreeControlCenter)
			end
		when self~SelectedTreeItemType = dlg.hTreePools then do
			self~CurrentControl = self~GetListControl(dlg.idPoolList)
			end
		otherwise
		self~CurrentControl = .Nil
		end

	if self~CurrentControl \= .Nil then do
		UpdateRequired = 1
		self~CurrentControl~ShowFast
--		x = self~GetMenuItemState(dlg.idViewLargeIcon)
--		x = self~GetMenuItemState(dlg.idViewSmallIcon)
--		x = self~GetMenuItemState(dlg.idViewList)
--		x = self~GetMenuItemState(dlg.idViewDetails)
--		parse value self~GetSize with cx cy   -- This cx, cy values do not correspond with cx,cy on ONSIZE
--		self~CurrentControl~Move(cx/3, 5)
--		self~CurrentControl~Resize(cx/3*2, cy-15)

		self~ResizeList
		end

	if UpdateRequired = 1 then do
		if self~CurrentControl \= .Nil then self~CurrentControl~Update
		else self~Update
		end


::METHOD OnTreeKeyDown

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg treeId, key

	cTree = self~GetTreeControl(treeId)

	KeyName = self~KeyName(key)
	select
		when KeyName = "DELETE" then self~DeleteTreeItem(cTree)
		when KeyName = "INSERT" then do
			ItemInfo. = cTree~ItemInfo(cTree~Selected)
			select
				when ItemInfo.!Text = "User" then self~AddUser
				when ItemInfo.!Text = "Group" then self~AddGroup
				when ItemInfo.!Text = "Policies" then self~AddPolicy
				otherwise
				end
			end
		otherwise
		end

::METHOD GetSelectedTreeItemType

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	cTree = self~GetTreeControl(dlg.idTree)
	hItem = cTree~Selected

	select
		when hItem = dlg.hTreeMobile then Type = hItem
		when hItem = dlg.hTreeUser then Type = hItem
		when cTree~IsAncestor(dlg.hTreeUser, hItem) then Type = dlg.hTreeUser hItem
		when hItem = dlg.hTreeGroup then Type = hItem
		when cTree~IsAncestor(dlg.hTreeGroup, hItem) then Type = dlg.hTreeGroup hItem
		when hItem = dlg.hTreeAlarm | cTree~IsAncestor(dlg.hTreeAlarm, hItem) then Type = dlg.hTreeAlarm
		when hItem = dlg.hTreeLog then Type = hItem
		when hItem = dlg.hTreeMessage then Type = hItem
		when hItem = dlg.hTreeInbox then Type = hItem
		when hItem = dlg.hTreeOutbox then Type = hItem
		when hItem = dlg.hTreeSent then Type = hItem
		when hItem = dlg.hTreeDeleted then Type = hItem
		when hItem = dlg.hTreePolicy | cTree~IsAncestor(dlg.hTreePolicy, hItem) then Type = dlg.hTreePolicy
		when hItem = dlg.hTreeHmc | cTree~IsAncestor(dlg.hTreeHmc, hItem) then Type = dlg.hTreeHmc
		when hItem = dlg.hTreeQueues | cTree~IsAncestor(dlg.hTreeQueues, hItem) then Type = dlg.hTreeQueues
		when hItem = dlg.hTreeThreads then Type = dlg.hTreeThreads
		when hItem = dlg.hTreeControlCenter then Type = hTreeControlCenter
		when cTree~IsAncestor(dlg.hTreeThreads, hItem) then Type = dlg.hTreeThreads
		when hItem = dlg.hTreePools | cTree~IsAncestor(dlg.hTreePools, hItem) then Type = dlg.hTreePools
		otherwise
		end

	return Type

::METHOD CompareSelectedItemType

	expose GLB. dlg.
--	RC = trace(GLB.TraceOpt)

	use arg hParent

	cTree = self~GetTreeControl(dlg.idTree)
	hItem = cTree~Selected

	if hItem = hParent | cTree~IsAncestor(hParent, hItem) then return 1
	else return 0


::METHOD AddUserToTree

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg cTree, nItemText

	if arg(1,'Omitted') then cTree = self~GetTreeControl(dlg.idTree)
	hItem = cTree~insert(dlg.hTreeUser, "SORT", nItemText, .LOCAL["ControlCenter.iIconUser"], .LOCAL["ControlCenter.iIconUserSelected"])
--	ItemInfo. = cTree~ItemInfo(dlg.hTreeUser)
--	if ItemInfo.!State~pos("EXPANDED") > 0 then cTree~select(hItem)
--	else cTree~select(dlg.hTreeUser)
	return hItem



::METHOD ConfirmDelete

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	return  YesNoMessage("Are you sure you want to permanently delete the selected item(s) ?")


::METHOD DeleteTreeItem

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)
	use arg cTree

	hItem = cTree~Selected
	ItemInfo. = cTree~ItemInfo(hItem)

	select
		when self~SelectedTreeItemType = dlg.hTreeUser then do
			if self~ConfirmDelete then self~DeleteUser(ItemInfo.!Text)
			end
		when self~SelectedTreeItemType = dlg.hTreeGroup then do
			if self~ConfirmDelete then self~DeleteGroup(ItemInfo.!Text)
			end
--		when self~SelectedTreeItemType = dlg.hTreeAlarm then do
--			if self~ConfirmDelete then self~DeleteAlarm(ItemInfo.!Text)
--			end
--		when self~SelectedTreeItemType = dlg.hTreePolicy then do
--			if self~ConfirmDelete then self~DeletePolicy(ItemInfo.!Text)
--			end
		when self~SelectedTreeItemType = dlg.hTreeHmc then do
			if self~ConfirmDelete then self~DeleteHmc(ItemInfo.!Text)
			end
		otherwise
		end


::METHOD DeleteListItem

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idList

	hList = self~GetListControl(idList)
	if hList~SelectedItems > 0 then do
		if self~ConfirmDelete then do
			sItem = hList~LastSelected
			do hList~SelectedItems while sItem \= -1
				ItemInfo. = hList~ItemInfo(sItem, 1)
				Key = ItemInfo.!TEXT
				hItem = hList~PreviousSelected(sItem)
				select
					when idList = dlg.idMobileList 	then self~DeleteMobile(Key)
					when idList = dlg.idAlarmList 	then self~DeleteAlarm(Key)
					when idList = dlg.idUserList 		then self~DeleteUser(Key)
					when idList = dlg.idGroupList 	then self~DeleteGroup(Key)
					when idList = dlg.idMessageList 	then self~DeleteMessage(idList, sItem, Key)
					when idList = dlg.idInboxList 	then self~DeleteMessage(idList, sItem, Key)
					when idList = dlg.idOutboxList 	then self~DeleteMessage(idList, sItem, Key)
					when idList = dlg.idSentList 		then self~DeleteMessage(idList, sItem, Key)
					when idList = dlg.idDeletedList 	then self~DeleteMessage(idList, sItem, Key)
					when idList = dlg.idPolicyList 	then self~DeletePolicy(Key)
					when idList = dlg.idHmcList 		then self~DeleteHmc(Key)
					otherwise
					end
				sItem = hItem
				end
			end
		end


::METHOD CursorWait

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)
	use arg dlgControl

	CursorShape = dlgControl~Cursor_Wait
	parse value self~CursorPos with curx cury
	self~SetCursorPos(curx+1, cury)
	return CursorShape


::METHOD CursorReset

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg dlgControl, CursorShape

	CursorShape = dlgControl~RestoreCursorShape(CursorShape)
	parse value self~CursorPos with curx cury
	self~SetCursorPos(curx-1, cury)
	return CursorShape


::METHOD OnListClick

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idList

	hList = self~GetListControl(idList)
	parse value hList~GetPos with lx ly
	parse value self~CursorPos with x y
	sItem = hList~FindNearestXY(x, y,, "LEFT")
	if sItem \= -1 then hList~select(sItem)
	sItem = hList~FindNearestXY(x-lx, y-ly,, "LEFT")
	if sItem \= -1 then hList~select(sItem)
	sItem = hList~FindNearestXY(1, 1,, "LEFT")
	if sItem \= -1 then hList~select(sItem)
	sItem = hList~FindNearestXY(lx+50, ly+15,, "LEFT")
	if sItem \= -1 then hList~select(sItem)


::METHOD OnListDoubleClick

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idList

	hList = self~GetListControl(idList)
	sItem = hList~Selected
	if sItem \= -1 then do
		ItemInfo. = hList~ItemInfo(sItem, 1)
		self~EditItem(idList, ItemInfo.!Text)
		end
	else self~AddItem(idList)


::METHOD OnListRightClick

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg id

	hList = self~GetListControl(id)


::METHOD OnListKeyDown

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idList, Key

	KeyName = self~KeyName(Key)
	select
		when KeyName = "DELETE" then do
			select
				when idList = dlg.idUserDetailList then do
					cTree = self~GetTreeControl(dlg.idTree)
					hItem = cTree~Selected
					ItemInfo. = cTree~ItemInfo(hItem)
					self~EditUser(ItemInfo.!Text)
					end
				when idList = dlg.idGroupDetailList then do
					cTree = self~GetTreeControl(dlg.idTree)
					hItem = cTree~Selected
					ItemInfo. = cTree~ItemInfo(hItem)
					self~EditGroup(ItemInfo.!Text)
					end
				otherwise
				self~DeleteListItem(idList)
				end
			end
		when KeyName = "INSERT" then do
			select
				when idList = dlg.idUserList then self~AddUser
				when idList = dlg.idUserDetailList then do
					cTree = self~GetTreeControl(dlg.idTree)
					hItem = cTree~Selected
					ItemInfo. = cTree~ItemInfo(hItem)
					self~EditUser(ItemInfo.!Text)
					end
				when idList = dlg.idGroupList then self~AddGroup
				when idList = dlg.idGroupDetailList then do
					cTree = self~GetTreeControl(dlg.idTree)
					hItem = cTree~Selected
					ItemInfo. = cTree~ItemInfo(hItem)
					self~EditGroup(ItemInfo.!Text)
					end
				when idList = dlg.idPolicyList then self~AddPolicy
				when idList = dlg.idHmcList then self~AddHmc
				otherwise
				end
			end
		when KeyName = "U" then do -- Undelete Message
			if idList = dlg.idDeletedList then self~UndeleteMessage
			end
		when KeyName = "H" then do -- Hold message
			if idList = dlg.idOutboxList then self~HoldMessage
			end
		when KeyName = "R" then do -- Release message
			if idList = dlg.idOutboxList then self~ReleaseMessage
			end
		otherwise
		end


::METHOD OnListColumnClick

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idList, Column
	hList = self~GetListControl(idList)

	if \GLB.SortOrder.idList~datatype('N') then GLB.SortOrder.idList = 1
		if GLB.SortOrder.idList = 1 then do
			Direction = "ASCENDING"
			GLB.SortOrder.idList = 0
			end
		else do
			Direction = "DESCENDING"
			GLB.SortOrder.idList = 1
			end

	cCursor = self~CursorWait(hList)
	RC = SortListByColumn(hList, Column, Direction)
	self~CursorReset(hList, cCursor)



::METHOD GetTokenFromId

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg id

	select
		when id = dlg.idMobileList 	then Token = "AlarmManager.Mobile"
		when id = dlg.idUserList 		then Token = "Contacts.Users"
		when id = dlg.idGroupList 		then Token = "Contacts.Groups"
		when id = dlg.idAlarmList 		then Token = "AlarmManager.Alarms"
		when id = dlg.idInboxList		then Token = "Inbox"
		when id = dlg.idOutboxList 	then Token = "Outbox"
		when id = dlg.idSentList 		then Token = "Sent"
		when id = dlg.idDeletedList 	then Token = "Deleted"
		when id = dlg.idPolicyList 	then Token = "AlarmManager.Policies"
		when id = dlg.idHmcList 		then Token = "ControlCenter.HMCs"
		otherwise
		end

	return Token


::METHOD AddItem

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idList

	select
		when idList = dlg.idMobileList then self~AddMobile
		when idList = dlg.idAlarmList then self~AddAlarm
		when idList = dlg.idUserList then self~AddUser
		when idList = dlg.idUserDetailList 	then do
			cTree = self~GetTreeControl(dlg.idTree)
			sItem = cTree~Selected
			ItemInfo. = cTree~ItemInfo(sItem, 0)
--			.LOCAL["ControlCenter.Config"]["MainDialog"]~EditUser(ItemInfo.!TEXT)
			self~~EditUser(ItemInfo.!TEXT)
			end
		when idList = dlg.idGroupList then self~AddGroup
		when idList = dlg.idGroupDetailList 	then do
			cTree = self~GetTreeControl(dlg.idTree)
			sItem = cTree~Selected
			ItemInfo. = cTree~ItemInfo(sItem, 0)
			self~EditGroup(ItemInfo.!TEXT)
			end
		when idList = dlg.idPolicyList then self~AddPolicy
		when idList = dlg.idHmcList then self~AddHmc
		otherwise
		end


::METHOD EditItem

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idList, Key


	select
		when idList = dlg.idMobileList then self~EditMobile(Key)
		when idList = dlg.idAlarmList then self~EditAlarm(Key)
		when idList = dlg.idUserList then self~EditUser(Key)
		when idList = dlg.idUserDetailList then self~EditUser(Key)
		when idList = dlg.idGroupList then self~EditGroup(Key)
		when idList = dlg.idGroupDetailList 	then do
			hList = self~GetListControl(idList)
			sItem = hList~Selected
			ItemInfo. = hList~ItemInfo(sItem, 1)
			select
				when ItemInfo.!TEXT~left(1) = 'U' then self~EditUser(Key)
				when ItemInfo.!TEXT~left(1) = 'G' then self~EditGroup(Key)
				otherwise
				end
			end
		when idList = dlg.idInboxList then self~EditMessage(Key)
		when idList = dlg.idOutboxList then self~EditMessage(Key)
		when idList = dlg.idSentList then self~EditMessage(Key)
		when idList = dlg.idDeletedList then self~EditMessage(Key)
		when idList = dlg.idPolicyList then self~EditPolicy(Key)
		when idList = dlg.idHmcList then self~EditHmc(Key)
		otherwise
		end


::METHOD DeleteColumns

	expose GLB. dlg.
	use arg hList
	RC = trace(GLB.TraceOpt)
	RC = 0
	do while RC = 0
		RC = hList~DeleteColumn(1)
		end
	hList~DeleteColumn(0)



::CLASS MobileDlg   SUBCLASS PropertySheet
::METHOD DefaultName ATTRIBUTE

::METHOD Init

	expose GLB. dlg. Mobile.

	self~defaultname = 'The MobileDlg class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~DefaultName, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

	use arg Mobile.

	dlg.idPort						= 1101
	dlg.idBaudRate  				= 1102
	dlg.idInitString  			= 1103
	dlg.idDefault		  			= 1104
	dlg.idConnect		  			= 1105
	dlg.idDisconnect		  		= 1106


	dlg.idPin1	 					= 1201
	dlg.idPin2	 					= 1202
	dlg.idPuk1	 					= 1203
	dlg.idPuk2	 					= 1204
	dlg.idPin1v	 					= 12012
	dlg.idPin2v	 					= 12022
	dlg.idPuk1v	 					= 12032
	dlg.idPuk2v	 					= 12042
	dlg.idVerifyPin 				= 201
	dlg.idPinDate 					= 1205

	dlg.idProfile 					= 1301
	dlg.idDisplay 					= 1302
	dlg.idStore 					= 1303
	dlg.idLoad 						= 1304
	dlg.idReset 					= 1305

	dlg.idAT 						= 1401
	dlg.idSubmit 					= 1402
	dlg.idResult 					= 1403

	dlg.idNotes 					= 1501


	forward class (super) continue /* call parent constructor */
	return RESULT


::METHOD InitCategories

	expose GLB. dlg.
	use arg names
	RC = trace(GLB.TraceOpt)

	forward class (super) continue

	self~catalog['names'] = .array~of("Mobile", "Security", "Profile", "Command", "Other")
	self~catalog['page']['font'] = "ARIAL"
	self~catalog['page']['fsize'] = 8
	self~catalog['page']['leftbtntext'] = "<<"
	self~catalog['page']['rightbtntext'] = ">>"


::METHOD Mobile
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
   self~AddText(10, 10,,, "Enter mobile settings here.")
   self~AddGrayRect(5, 23, 280, 1)
	self~AddText(5, 32, 40, 12, "COM Port:")
	self~AddText(5, 48, 40, 12, "Port Speed:")
	self~AddText(5, 64, 40, 12, "Init String:")
	self~AddComboBox(dlg.idPort, "PORT", 60, 32, 45, 120, "LIST VSCROLL")
	self~AddComboBox(dlg.idBaudRate, "SPEED", 60, 48, 45, 120, "LIST VSCROLL")
   self~AddEntryLine(dlg.idInitString, "INIT", 60, 64, 200, 12, "AUTOSCROLLH")
	self~AddCheckBox(dlg.idDefault, "CHECKDEFAULT",	5, 80, 160, 12, "Use this device as default", "")
	self~AddButton(dlg.idConnect,		 5, 133, 45, 12, "Connect", "Connect")
	self~AddButton(dlg.idDisconnect, 55, 133, 45, 12, "Disconnect", "Disconnect")


::METHOD InitMobile
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
	hComboBox = self~GetComboBox(dlg.idPort, 1)
	if hComboBox \= .nil then do
		hComboBox~add("COM1")
		hComboBox~add("COM2")
		hComboBox~add("COM3")
		hComboBox~add("COM4")
		hComboBox~add("COM5")
		hComboBox~add("COM6")
		hComboBox~add("COM7")
		hComboBox~add("COM8")
		hComboBox~add("COM9")
		end
   
	hComboBox = self~GetComboBox(dlg.idBaudRate, 1)
	if hComboBox \= .nil then do
		hComboBox~add("300")
		hComboBox~add("1200")
		hComboBox~add("2400")
		hComboBox~add("4800")
		hComboBox~add("9600")
		hComboBox~add("19200")
		hComboBox~add("38400")
		hComboBox~add("57600")
		hComboBox~add("115200")
		end
   
::METHOD Security
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
   self~AddText(10, 10,,, "Enter security information for this mobile here.")
   self~AddGrayRect(5, 23, 280, 1)
   self~AddInput(dlg.idPin1,, 5, 32, 60, 40, 12, "PIN1:", "PASSWORD")
   self~AddInput(dlg.idPin2,, 5, 48, 60, 40, 12, "PIN2:", "PASSWORD")
   self~AddInput(dlg.idPuk1,, 5, 64, 60, 40, 12, "PUK1:", "PASSWORD")
   self~AddInput(dlg.idPuk2,, 5, 80, 60, 40, 12, "PUK2:", "PASSWORD")
   self~AddInput(dlg.idPin1v,, 120, 32, 60, 40, 12, "Confirm PIN1:", "PASSWORD")
   self~AddInput(dlg.idPin2v,, 120, 48, 60, 40, 12, "Confirm PIN2:", "PASSWORD")
   self~AddInput(dlg.idPuk1v,, 120, 64, 60, 40, 12, "Confirm PUK1:", "PASSWORD")
   self~AddInput(dlg.idPuk2v,, 120, 80, 60, 40, 12, "Confirm PUK2:", "PASSWORD")
   self~AddInput(dlg.idPinDate,	"PINDATE", 	5, 96, 60, 80, 12, "Last change on:", "READONLY")
	self~AddButton(dlg.idVerifyPin, 	200, 96, 60, 12, "Verify PIN/PUK", "VerifyPin")


::METHOD InitSecurity
   expose GLB. dlg. Mobile.
   RC = trace(GLB.TraceOpt)
   
   RC = value("Mobile."dlg.idPin1v, '')
   RC = value("Mobile."dlg.idPin2v, '')
   RC = value("Mobile."dlg.idPuk1v, '')
   RC = value("Mobile."dlg.idPuk2v, '')


::METHOD Profile
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
   self~AddText(10, 10,,, "Enter profile setup for this mobile here.")
   self~AddGrayRect(5, 23, 280, 1)
--   self~AddInput(dlg.idPin1,, 5, 32, 60, 40, 12, "PIN1:", "PASSWORD")
	self~AddEntryLine(dlg.idProfile,,	 5, 32, 280, 96, "MULTILINE READONLY AUTOSCROLLH AUTOSCROLLV VSCROLL")
	self~AddButton(dlg.idDisplay,   5, 133, 45, 12, "Display", "ConfigDisplay")
	self~AddButton(dlg.idStore, 	 55, 133, 45, 12, "Store", "ConfigStore")
	self~AddButton(dlg.idLoad, 	105, 133, 45, 12, "Load", "ConfigLoad")
	self~AddButton(dlg.idReset, 	242, 133, 45, 12, "Reset", "ConfigReset")


::METHOD InitProfile
   expose GLB. dlg. Mobile.
   RC = trace(GLB.TraceOpt)
   

::METHOD Command
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
   self~AddText(10, 10,,, "Issue AT Commands")
   self~AddGrayRect(5, 23, 280, 1)
	self~AddComboBox(dlg.idAT, "ATCommand", 5, 32, 280, 144, "VSCROLL")
	self~AddButton(dlg.idSubmit, 5, 48, 50, 12, "Submit", "SubmitCommand")
	self~AddEntryLine(dlg.idResult,,	 5, 64, 280, 80, "MULTILINE READONLY AUTOSCROLLH AUTOSCROLLV VSCROLL")


::METHOD InitCommand
   expose GLB. dlg. Mobile.
   RC = trace(GLB.TraceOpt)
   

::METHOD Other
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
   self~AddText(10, 10,,, "Additional information about this mobile.")
   self~AddGrayRect(5, 23, 280, 1)
   self~AddText( 5, 27,,, "Notes:")
   self~AddEntryLine(dlg.idNotes, "NOTES",  5, 37, 280, 136, "MULTILINE VSCROLL")


::METHOD VerifyPin

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hPin1 = self~GetEditControl(dlg.idPin1)
	hPin2 = self~GetEditControl(dlg.idPin2)
	hPuk1 = self~GetEditControl(dlg.idPuk1)
	hPuk2 = self~GetEditControl(dlg.idPuk2)
	hPin1v = self~GetEditControl(dlg.idPin1v)
	hPin2v = self~GetEditControl(dlg.idPin2v)
	hPuk1v = self~GetEditControl(dlg.idPuk1v)
	hPuk2v = self~GetEditControl(dlg.idPuk2v)
	PIN1 = hPin1~GetLine(1)
	PIN2 = hPin2~GetLine(1)
	PUK1 = hPuk1~GetLine(1)
	PUK2 = hPuk2~GetLine(1)
	PIN1v = hPin1v~GetLine(1)
	PIN2v = hPin2v~GetLine(1)
	PUK1v = hPuk1v~GetLine(1)
	PUK2v = hPuk2v~GetLine(1)
	
	if PIN1 == PIN1v & PIN2 == PIN2v & PUK1 == PUK1v & PUK2 == PUK2v then do
		hPinDate = self~GetEditControl(dlg.idPinDate)
		hPinDate~select(1, 0)
		hPinDate~ReplaceSelText(GetTimeStamp())
		end
	else do
		Button = RxMessageBox("You reentered different PIN or PUK", "AOM Remote Services, Control Center", "OK", "EXCLAMATION")
		hPin1~select(1, 0)
		hPin1~ReplaceSelText("")
		hPin2~select(1, 0)
		hPin2~ReplaceSelText("")
		hPuk1~select(1, 0)
		hPuk1~ReplaceSelText("")
		hPuk2~select(1, 0)
		hPuk2~ReplaceSelText("")
		end

	hPin1v~select(1, 0)
	hPin1v~ReplaceSelText("")
	hPin2v~select(1, 0)
	hPin2v~ReplaceSelText("")
	hPuk1v~select(1, 0)
	hPuk1v~ReplaceSelText("")
	hPuk2v~select(1, 0)
	hPuk2v~ReplaceSelText("")


::METHOD SubmitCommand

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	CR = '0D'x
	LF = '0A'x
	CRLF = CR || LF
	SUB = '1A'x
	ESC = '1B'x
trace 'I'
	hControl = self~GetComboBox(dlg.idAT,4)
	sIndex  = hControl~SelectedIndex
	if sIndex = 0 then do
		Command = hControl~GetText(1)
		self~GetData
		Command = self~ATCommand~strip
		if hControl~Find(Command,, 'E') = 0 then do
			hControl~insert(1, Command)
			end
		end
	else Command = hControl~Selected

	if Command~length > 0 then do
		GSM = .LOCAL["ControlCenter.Config"]["GSM"]
		if GSM~Initialize > 0 then do
			AT. = "READREQ"
			select
				when Command~left(1) = '~' then do
					interpret "GSM"Command
					end
				when Command = 'SUB' then GSM~Write(SUB)
				when Command = 'ESC' then GSM~Write(ESC)
				when Command~left(2) = 'AT' then AT. = GSM~AT(Command)
				otherwise
				GSM~Write( Command || CR)
				end

			if AT. = "READREQ" then AT. = GSM~Read

			hControl = self~GetEditControl(dlg.idResult)
			hControl~ReplaceSelText(AT.!RESULT || CRLF)
			end
		end


::CLASS AlarmDlg SUBCLASS PropertySheet
::METHOD DefaultName ATTRIBUTE

::METHOD Init

	expose GLB. dlg. Alarm.

	self~defaultname = 'The AlarmDlg class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~DefaultName, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

	use arg Alarm.

	dlg.idDetails 		=  801
	dlg.idMessages		=  802
	
	dlg.idSeverity					= 1101
	dlg.idCategory  				= 1102
	dlg.idMessage  				= 1103

	dlg.idNotes 					= 1301


	forward class (super) continue /* call parent constructor */
	return RESULT


::METHOD InitCategories

	expose GLB. dlg.
	use arg names
	RC = trace(GLB.TraceOpt)

	forward class (super) continue

	self~catalog['names'] = .array~of("Alarm", "Status", "Messages", "Other")
	self~catalog['page']['font'] = "ARIAL"
	self~catalog['page']['fsize'] = 8
	self~catalog['page']['leftbtntext'] = "<<"
	self~catalog['page']['rightbtntext'] = ">>"


::METHOD Alarm
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
   self~AddText(10, 10,,, "Enter or modify Alarm settings here.")
   self~AddGrayRect(5, 23, 280, 1)
	self~AddText( 5, 32,,, "Severity:")
	self~AddText( 5, 48,,, "Category:")
	self~AddText( 5, 64,,, "Message:")
	self~AddComboBox(dlg.idSeverity, "Severity", 60, 32, 100, 70, "LIST")
	self~AddEntryLine(dlg.idCategory, "Category", 60, 48, 100, 12, "READONLY AUTOSCROLLH")
	self~AddEntryLine(dlg.idMessage, "Message",  60, 64, 220, 12, "READONLY AUTOSCROLLH")


::METHOD InitAlarm
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
	hComboBox = self~GetComboBox(dlg.idSeverity, 1)
	if hComboBox \= .NIL then do Severity = 1 to 6
		hComboBox~add(Severity)
		end
   
::METHOD Status
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
   self~AddText(10, 10,,, "Status information")
   self~AddGrayRect(5, 23, 280, 1)
--   self~AddInput(dlg.idStartTime, 	"STARTTIME",	5, 32, 60, 40, 12, "Started:", "READONLY")
--   self~AddInput(dlg.idSelTime, 		"SELTIME", 		5, 48, 60, 40, 12, "Selected:", "READONLY")
--   self~AddInput(dlg.idContact, 		"CONTACT", 		5, 64, 60, 40, 12, "Contact:", "READONLY")
	self~AddListControl(dlg.idDetails,, 5, 48, 285, 95, "ASCENDING REPORT HSCROLL VSCROLL")


::METHOD InitStatus
	expose GLB. dlg. Alarm.
	RC = trace(GLB.TraceOpt)

	hList = self~GetListControl(dlg.idDetails, 2)
	hList~InsertColumn(0, "Variable Name", 85)
	hList~InsertColumn(1, "Value", 160)
	
	Entity = .LOCAL["AlarmManager.Alarms"][Alarm.1000]
	if Entity \= .NIL then do VarName over Entity
		VarValue = Entity[VarName]
		hList~AddRow(, 0, VarName, VarValue)
		end
	

::METHOD Messages
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
   self~AddText(10, 10,,, "Messages issued for this alarm")
   self~AddGrayRect(5, 23, 280, 1)
--   self~AddInput(dlg.idStartTime, 	"STARTTIME",	5, 32, 60, 40, 12, "Started:", "READONLY")
--   self~AddInput(dlg.idSelTime, 		"SELTIME", 		5, 48, 60, 40, 12, "Selected:", "READONLY")
--   self~AddInput(dlg.idContact, 		"CONTACT", 		5, 64, 60, 40, 12, "Contact:", "READONLY")
	self~AddListControl(dlg.idMessages,, 5, 48, 285, 95, "ASCENDING REPORT HSCROLL VSCROLL")


::METHOD InitMessages
	expose GLB. dlg. Alarm.
	RC = trace(GLB.TraceOpt)

	hList = self~GetListControl(dlg.idMessages, 3)
	hList~InsertColumn(0, "Message Id", 45)
	hList~InsertColumn(1, "SCTS", 60)
	hList~InsertColumn(2, "Destination", 55)
	hList~InsertColumn(3, "Text", 250)
	
	Collection = .LOCAL["AlarmManager.Messages"]
	do Entity over Collection
		Msg = Collection[Entity]
		if Msg["!ALARM"] = Alarm.1000 then do
			hList~AddRow(, 0, Msg["!TOKEN"], Msg["!SCTS"], Msg["!DA"], Msg["!UD"],)
			end
		end
	


::METHOD Other
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
   self~AddText(10, 10,,, "Additional information about this Alarm.")
   self~AddGrayRect(5, 23, 280, 1)
   self~AddText( 5, 27,,, "Notes:")
   self~AddEntryLine(dlg.idNotes, "NOTES",  5, 37, 280, 45, "MULTILINE VSCROLL")



::CLASS UserDlg   SUBCLASS PropertySheet
::METHOD DefaultName ATTRIBUTE

::METHOD Init

	expose GLB. dlg. User.

	self~defaultname = 'The UserDlg class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~DefaultName, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

	use arg User.

	dlg.idFirstName 				= 1201
	dlg.idLastName  				= 1202
	dlg.idNickName  				= 1203
	dlg.idDisplayAs 				= 1204
	dlg.idEmailAddr 				= 1205

	dlg.idHomeAddress 			= 1301
	dlg.idHomeCity    			= 1302
	dlg.idHomeState   			= 1303
	dlg.idHomeZip     			= 1304
	dlg.idHomeCountry 			= 1305
	dlg.idHomePhone   			= 1306
	dlg.idHomeFax     			= 1307
	dlg.idHomeMobile  			= 1308

	dlg.idBusinessCompany 		= 1401
	dlg.idBusinessAddress 		= 1402
	dlg.idBusinessCity 			= 1403
	dlg.idBusinessState 			= 1404
	dlg.idBusinessZip 			= 1405
	dlg.idBusinessCountry 		= 1406
	dlg.idBusinessJobTitle 		= 1407
	dlg.idBusinessDepartment 	= 1408
	dlg.idBusinessOffice 		= 1409
	dlg.idBusinessPhone 			= 1410
	dlg.idBusinessFax 			= 1411
	dlg.idBusinessMobile 		= 1412

	dlg.idPersonal					= 1501

	dlg.idPin	 					= 1601
	dlg.idPin2	 					= 16012
	dlg.idAddPin 					= 201
	dlg.idPinDate 					= 1602

	dlg.idNotes 					= 1701
	dlg.idGroups 					= 1702


	forward class (super) continue /* call parent constructor */
	return RESULT


::METHOD InitCategories

	expose GLB. dlg.
	use arg names
	RC = trace(GLB.TraceOpt)

	forward class (super) continue

--	self~catalog['names'] = .array~of("Summary", "Name", "Home", "Business", "Personal", "Other")
	self~catalog['page']['font'] = "ARIAL"
	self~catalog['page']['fsize'] = 8
--	self~catalog['page']['btnwidth'] = 15
	self~catalog['page']['leftbtntext'] = "<<"
	self~catalog['page']['rightbtntext'] = ">>"


/* The following methods are called by DefineDialog to add dialog items to the single cetagory pages */

::METHOD Summary
	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~AddText(10, 10,,, "Summary of information about this contact")
	self~AddGrayRect(5, 23, 280, 1)
	self~AddText( 5, 32, 70,, "Name:", "RIGHT")
	self~AddText( 5, 41, 70,, "E-Mail Address:", "RIGHT")
	self~AddText( 5, 50, 70,, "Home Phone:", "RIGHT")
	self~AddText( 5, 59, 70,, "Fax:", "RIGHT")
	self~AddText( 5, 68, 70,, "Mobile:", "RIGHT")
	self~AddText( 5, 77, 70,, "Business Phone:", "RIGHT")
	self~AddText( 5, 86, 70,, "Fax:", "RIGHT")
	self~AddText( 5, 95, 70,, "Mobile:", "RIGHT")
	self~AddText( 5,104, 70,, "Job Title:", "RIGHT")
	self~AddText( 5,113, 70,, "Department:", "RIGHT")
	self~AddText( 5,122, 70,, "Office:", "RIGHT")
	self~AddText( 5,131, 70,, "Company Name:", "RIGHT")

	self~AddEntryLine(dlg.idDisplayAs,, 			80, 32,  205,, "READONLY NOBORDER")
	self~AddEntryLine(dlg.idEmailAddr,, 			80, 41,  205,, "READONLY NOBORDER")
	self~AddEntryLine(dlg.idHomePhone,, 			80, 50,  205,, "READONLY NOBORDER")
	self~AddEntryLine(dlg.idHomeFax,, 				80, 59,  205,, "READONLY NOBORDER")
	self~AddEntryLine(dlg.idHomeMobile,, 			80, 68,  205,, "READONLY NOBORDER")
	self~AddEntryLine(dlg.idBusinessPhone,, 		80, 77,  205,, "READONLY NOBORDER")
	self~AddEntryLine(dlg.idBusinessFax,, 			80, 86,  205,, "READONLY NOBORDER")
	self~AddEntryLine(dlg.idBusinessMobile,, 		80, 95,  205,, "READONLY NOBORDER")
	self~AddEntryLine(dlg.idBusinessJobTitle,, 	80,104,  205,, "READONLY NOBORDER")
	self~AddEntryLine(dlg.idBusinessDepartment,, 80,113,  205,, "READONLY NOBORDER")
	self~AddEntryLine(dlg.idBusinessOffice,, 		80,122,  205,, "READONLY NOBORDER")
	self~AddEntryLine(dlg.idBusinessCompany,, 	80,131,  205,, "READONLY NOBORDER")

--	self~AddText(80, 32,  205,,self~Getvalue)
--	self~AddText(80, 41,  205,,)
--	self~AddText(80, 50,  205,,)
--	self~AddText(80, 59,  205,,)
--	self~AddText(80, 68,  205,,)
--	self~AddText(80, 77,  205,,)
--	self~AddText(80, 86,  205,,)
--	self~AddText(80, 95,  205,,)
--	self~AddText(80,104,  205,,)
--	self~AddText(80,113,  205,,)
--	self~AddText(80,122,  205,,)
--	self~AddText(80,131,  205,,)


::METHOD Name
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
   self~AddText(10, 10,,, "Enter name and e-mail information about this contact here.")
   self~AddGrayRect(5, 23, 280, 1)
   self~AddText( 5, 32,,, "First Name:")
   self~AddText( 5, 49,,, "Last Name:")
   self~AddText(154, 49,,, "Nick Name:")
   self~AddText( 5, 66,,, "Display as:")
   self~AddText( 5, 97,,, "e-Mail:")
   self~AddEntryLine(dlg.idFirstName, "FIRSTNAME",  54, 31,  90, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idLastName,  "LASTNAME",   54, 47,  90, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idNickName,  "NICKNAME",  195, 47,  74, 12, "AUTOSCROLLH")
   self~AddComboBox(dlg.idDisplayAs,  "DISPLAYAS",  54, 63, 121, 80, "SORT VSCROLL")
   self~AddEntryLine(dlg.idEmailAddr, "EMAILADDR",  54, 96, 202, 12, "AUTOSCROLLH")


::METHOD Home
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
   self~AddText(10, 10,,, "Enter home-related information about this contact here.")
   self~AddGrayRect(5, 23, 280, 1)
   self~AddText( 5, 32,,, "Address:")
   self~AddText( 5, 64,,, "City:")
   self~AddText( 5, 80,,, "State/Province:")
   self~AddText( 5, 96,,, "Zip Code:")
   self~AddText( 5,112,,, "Country/Region:")
   self~AddText( 170, 32,,, "Phone:")
   self~AddText( 170, 48,,, "Fax:")
   self~AddText( 170, 64,,, "Mobile:")
   self~AddEntryLine(dlg.idHomeAddress, "HADDRESS",  60, 32, 100, 28, "MULTILINE VSCROLL")
   self~AddEntryLine(dlg.idHomeCity,    "HCITY",     60, 64, 100, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idHomeState,   "HSTATE",    60, 80, 100, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idHomeZip,     "HZIP",      60, 96, 100, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idHomeCountry, "HCOUNTRY",  60,112, 100, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idHomePhone,   "HPHONE",   215, 32, 70, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idHomeFax,     "HFAX",     215, 48, 70, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idHomeMobile,  "HMOBILE",  215, 64, 70, 12, "AUTOSCROLLH")


::METHOD Business
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
   self~AddText(10, 10,,, "Enter home-related information about this contact here.")
   self~AddGrayRect(5, 23, 280, 1)
   self~AddText( 5, 32,,, "Company:")
   self~AddText( 5, 48,,, "Address:")
   self~AddText( 5, 80,,, "City:")
   self~AddText( 5, 96,,, "State/Province:")
   self~AddText( 5, 112,,, "Zip Code:")
   self~AddText( 5, 128,,, "Country/Region:")
   self~AddText( 170, 32,,, "Job Title:")
   self~AddText( 170, 48,,, "Department:")
   self~AddText( 170, 64,,, "Office:")
   self~AddText( 170, 80,,, "Phone:")
   self~AddText( 170, 96,,, "Fax:")
   self~AddText( 170, 112,,, "Mobile:")
   self~AddEntryLine(dlg.idBusinessCompany,    "COMPANY",      60, 32, 100, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idBusinessAddress,    "ADDRESS",      60, 48, 100, 28, "MULTILINE VSCROLL")
   self~AddEntryLine(dlg.idBusinessCity,       "CITY",         60, 80, 100, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idBusinessState,      "STATE",        60, 96, 100, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idBusinessZip,        "ZIP",          60,112, 100, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idBusinessCountry,    "COUNTRY",      60,128, 100, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idBusinessJobTitle,   "JOBTITLE",    215, 32, 70, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idBusinessDepartment, "DEPTARTMENT", 215, 48, 70, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idBusinessOffice,     "OFFICE",      215, 64, 70, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idBusinessPhone,      "PHONE",       215, 80, 70, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idBusinessFax,        "FAX",         215, 96, 70, 12, "AUTOSCROLLH")
   self~AddEntryLine(dlg.idBusinessMobile,     "MOBILE",      215,112, 70, 12, "AUTOSCROLLH")



::METHOD Personal
	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)


::METHOD Security
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
   self~AddText(10, 10,,, "Enter security information about this contact here.")
   self~AddGrayRect(5, 23, 280, 1)
   self~AddInput(dlg.idPin,  		"PIN",  		5, 32, 60, 40, 12, "Pin:", "PASSWORD")
   self~AddInput(dlg.idPin2, 		"PIN2", 		5, 48, 60, 40, 12, "Confirm Pin:", "PASSWORD")
   self~AddInput(dlg.idPinDate,	"PINDATE", 	5, 64, 60, 80, 12, "Last change on:", "READONLY")
	self~AddButton(dlg.idAddPin, 	140, 32, 60, 12, "Add/Change Pin", "AddPin")


::METHOD InitSecurity
   expose GLB. dlg. User.
   RC = trace(GLB.TraceOpt)
   
--   dlg.Pin = value("User."dlg.idPin, '')
   RC = value("User."dlg.idPin2, '')


::METHOD Other
   expose GLB. dlg.
   RC = trace(GLB.TraceOpt)
   
   self~AddText(10, 10,,, "Additional information about this contact.")
   self~AddGrayRect(5, 23, 280, 1)
   self~AddText( 5, 27,,, "Notes:")
   self~AddText( 5, 87,,, "Group Membership:")
   self~AddEntryLine(dlg.idNotes, "NOTES",  5, 37, 280, 45, "MULTILINE VSCROLL")
   self~AddEntryLine(dlg.idGroups, "GROUPS",  5, 100, 280, 32, "DISABLED MULTILINE VSCROLL")


/* The Init.... methods are called by InitDialog to initialize the category pages */

::METHOD InitTraps

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~ConnectListNotify(100,"Activate")     /* connect double-click on a list item with OnActivate */
	self~ConnectListNotify(100,"ColumnClick")  /* connect click on a column header with OnColumnClick */
	lc = self~GetListControl(100,3)            /* Get an object associated with list control 100 in the first page */
	if lc == .Nil then return
	/* Set the column headers */
	lc~InsertColumn(0,"Name", 80)
	lc~InsertColumn(1,"Status", 30)
	lc~InsertColumn(2,"Mask", 180)
	lc~InsertColumn(3,"Sysid", 30)
	lc~InsertColumn(4,"Action", 80)
	lc~InsertColumn(5,"Parm", 80)
	lc~InsertColumn(6,"Date", 40)
	lc~InsertColumn(7,"Time", 40)

	lc~SetSmallImages("AOMrsCC.bmp", 16, 16)   /* Set the images for the items */

	Registry = .WindowsRegistry~new
	if Registry~InitCode \= 0 then do
		say 'Windows Registry services failed'
		return 8
		end

	if Registry~open(Registry~Local_Machine, "SOFTWARE\AOM Remote Services\Traps\WTO") \= 0 then do
		hTraps = Registry~Current_Key
		Registry~list(, Trap.)
		do i over Trap.
			if Registry~open(hTraps, Trap.i) \= 0 then do
				Status. = Registry~getvalue(, 'Status')
				Sysid.  = Registry~getvalue(, 'Sysid')
				Action. = Registry~getvalue(, 'Action')
				Parm.   = Registry~getvalue(, 'Parm')
				Date.   = Registry~getvalue(, 'Date')
				Mask.   = Registry~getvalue(, 'Mask')
				Time.   = Registry~getvalue(, 'Time')
				if Status.Data = 'ENA' then IconIndex = 1
											  else IconIndex = 2

				lc~AddRow(i, IconIndex, Trap.i, Status.Data, Mask.Data, Sysid.Data, Action.Data, Parm.Data, Date.Data, Time.Data)
				Registry~close
				end
			else do
				say 'Registry key \\HKEY_LOCAL_MACHINE\SOFTWARE\AOM Remote Services\Traps\WTO\'Trap.i' not opened'
				end
			end
		end
	else do
		say 'Registry key \\HKEY_LOCAL_MACHINE\SOFTWARE\AOM Remote Services\Traps\WTO not found:'
		return 8
		end


::METHOD AddPin

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hPin = self~GetEditControl(dlg.idPin)
	PIN = hPin~GetLine(1)
	hPin2 = self~GetEditControl(dlg.idPin2)
	PIN2 = hPin2~GetLine(1)
	
	if PIN~length > 0 then do
		if PIN = PIN2 then do
			hPinDate = self~GetEditControl(dlg.idPinDate)
			hPinDate~select(1, 0)
			hPinDate~ReplaceSelText(GetTimeStamp())
			end
		else do
			Button = RxMessageBox("You reentered a different Pin", "AOM Remote Services, Control Center", "OK", "EXCLAMATION")
			hPin~select(1, 0)
			hPin~ReplaceSelText("")
			end
		hPin2~select(1, 0)
		hPin2~ReplaceSelText("")
		end
	
::METHOD Validate

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~GetDataStem(User.)
	do i over User.
		say "User."i"="User.i
		end

	return 1



::CLASS GroupDlg SUBCLASS PropertySheet INHERIT VirtualKeyCodes
::METHOD DefaultName ATTRIBUTE

::METHOD Init

	expose GLB. dlg. Group.

	self~defaultname = 'The GroupDlg class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~DefaultName, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

	use arg Group.

	dlg.idGroupName 		= 1101
	dlg.idGroupDesc 		= 1102
	dlg.idGroupMembers 	= 1103
	dlg.idSelect  			= 200
	dlg.idNew 				= 201
	dlg.idRemove 			= 202
	dlg.idShow 				= 203
	dlg.idOnDuty 			= 204

	dlg.idAddress 			= 1201
	dlg.idCity    			= 1202
	dlg.idState   			= 1203
	dlg.idZip     			= 1204
	dlg.idCountry 			= 1205
	dlg.idPhone   			= 1206
	dlg.idFax     			= 1207

	dlg.idCheckOnDuty 	= 1301
	dlg.idCheckAssign 	= 1302

	dlg.idNotes 			= 1401

	forward class (super) continue /* call parent constructor */

	self~ConnectListNotify(dlg.idGroupMembers, "KeyDown", "OnGroupMembersKeyDown")
	self~ConnectCommonNotify(dlg.idGroupMembers, "DBLCLK", "OnGroupMembersDoubleClick")

	return RESULT


::METHOD HandleMessages
	msg = self~PeekDialogMessage
	if msg \= "" then say msg
	forward class(super)


::METHOD InitCategories

	expose GLB. dlg.
	use arg names
	RC = trace(GLB.TraceOpt)

	forward class (super) continue

	self~catalog['names'] = .array~of("Group", "Details", "On Duty", "Other")
	self~catalog['page']['font'] = "ARIAL"
	self~catalog['page']['fsize'] = 8
	self~catalog['page']['leftbtntext'] = "<<"
	self~catalog['page']['rightbtntext'] = ">>"


/* The following methods are called by DefineDialog to add dialog items to the single cetagory pages */


::METHOD Group
	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~AddText(10, 10,,, "Enter name and  member information for this group here.")
	self~AddGrayRect(5, 23, 280, 1)
	self~AddText( 5, 32,,, "Group Name:")
	self~AddText( 5, 48,,, "Description:")
	self~AddText( 5, 64,,, "Group Members:")
	self~AddEntryLine(dlg.idGroupName, "GROUPNAME",  	60, 32,  100, 12, "AUTOSCROLLH")
	self~AddEntryLine(dlg.idGroupDesc, "GROUPDESC",  	60, 48,  220, 12, "AUTOSCROLLH")
	self~AddListControl(dlg.idGroupMembers, "GROUPMEMBER",  5, 74, 210, 100, "LIST ASCENDING VSCROLL SHOWSELALWAYS")
	self~AddButton(dlg.idSelect, 	230, 68, 60, 12, "Select Members", "SelectMember")
	self~AddButton(dlg.idNew, 		230, 84, 60, 12, "New Contact", "NewContact")
	self~AddButton(dlg.idRemove, 	230, 100, 60, 12, "Remove", "RemoveMember")
	self~AddButton(dlg.idShow, 	230, 116, 60, 12, "Properties", "ShowProperties")
	self~AddButton(dlg.idOnDuty, 	230, 132, 60, 12, "On/Off Duty", "SetOnDuty")


::METHOD InitGroup

	expose GLB. dlg. Group.
	RC = trace(GLB.TraceOpt)

	TAB = '09'x
	
	hList = self~GetListControl(dlg.idGroupMembers, 1)
	hList~InsertColumn(0,"", 0)
	hList~InsertColumn(1,"", 0)
	hList~InsertColumn(2,"", 0)
	hList~InsertColumn(3,"", 0)
	hList~InsertColumn(4,"", 0)
	hList~InsertColumn(5,"", 0)
	hList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
								.LOCAL["ControlCenter.Config"]["SmallIconX"],,
								.LOCAL["ControlCenter.Config"]["SmallIconY"])

	Items = value("Group."dlg.idGroupMembers)

	do until Items~length = 0
		parse var Items Key OnDuty . (TAB) Items
		
				select
			when Key~left(1) = "U" then do
				if OnDuty \= '' then iIcon = .LOCAL["ControlCenter.iIconUserOnDuty"]
				                else iIcon = .LOCAL["ControlCenter.iIconUser"]
				if .LOCAL["Contacts.Users"]~HASINDEX(Key) then do
      			Entity = .LOCAL["Contacts.Users"][Key]
      			hList~Addrow(, iIcon,,
      								Entity["!DISPLAYAS"],,
      								Entity["!TOKEN"],,
      								Entity["!EMAILADDR"],,
      								Entity["!BUSINESSPHONE"],,
      								Entity["!BUSINESSMOBILE"],,
      								Entity["!HOMEPHONE"])
					end
				end
			when Key~left(1) = "G" then do
				if OnDuty \= '' then iIcon = .LOCAL["ControlCenter.iIconGroupOnDuty"]
				                else iIcon = .LOCAL["ControlCenter.iIconGroup"]
				if .LOCAL["Contacts.Groups"]~HASINDEX(Key) then do
					Entity = .LOCAL["Contacts.Groups"][Key]
					hList~Addrow(, iIcon,,
										Entity["!NAME"],,
										Entity["!TOKEN"])
					end
				end
			otherwise
			end
		end



::METHOD Details

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~AddText(10, 10,,, "Enter additional information about this group here.")
	self~AddGrayRect(5, 23, 280, 1)
	self~AddText( 5, 32,,, "Address:")
	self~AddText( 5, 64,,, "City:")
	self~AddText( 5, 80,,, "State/Province:")
	self~AddText( 5, 96,,, "Zip Code:")
	self~AddText( 5,112,,, "Country/Region:")
	self~AddText( 170, 32,,, "Phone:")
	self~AddText( 170, 48,,, "Fax:")
	self~AddEntryLine(dlg.idAddress, "ADDRESS",  60, 32, 100, 28, "MULTILINE VSCROLL")
	self~AddEntryLine(dlg.idCity,    "CITY",     60, 64, 100, 12, "AUTOSCROLLH")
	self~AddEntryLine(dlg.idState,   "STATE",    60, 80, 100, 12, "AUTOSCROLLH")
	self~AddEntryLine(dlg.idZip,     "ZIP",      60, 96, 100, 12, "AUTOSCROLLH")
	self~AddEntryLine(dlg.idCountry, "COUNTRY",  60,112, 100, 12, "AUTOSCROLLH")
	self~AddEntryLine(dlg.idPhone,   "PHONE",   215, 32,  70, 12, "AUTOSCROLLH")
	self~AddEntryLine(dlg.idFax,     "FAX",     215, 48,  70, 12, "AUTOSCROLLH")


::METHOD OnDuty
	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~AddText(10, 10,,, "Enter oncall duty information for this group here.")
	self~AddGrayRect(5, 23, 280, 1)
	self~AddCheckBox(dlg.idCheckOnDuty, "CHECKONDUTY",	5, 32,  160, 12, "Enable Group for on-call service", "")
	self~AddCheckBox(dlg.idCheckAssign, "CHECKASSIGN",	5, 48,  160, 12, "Automatic unassign", "")



::METHOD Other

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~AddText(10, 10,,, "Additional information about this group.")
	self~AddGrayRect(5, 23, 280, 1)
	self~AddText( 5, 27,,, "Notes:")
	self~AddEntryLine(dlg.idNotes, "NOTES",  5, 37, 280, 90, "MULTILINE VSCROLL")


::METHOD SelectMember

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	dlg = .SelectGroupMembers~new(self, self~GetListControl(dlg.idGroupMembers, 1))
	if dlg~InitCode <> 0 then do; say "Dialog init did not work"; exit; end
	dlg~Execute("SHOWTOP")
	dlg~deinstall


::METHOD NewContact
	.LOCAL["ControlCenter.Config"]["MainDialog"]~AddUser


::METHOD RemoveMember

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hGroupMembers = self~GetListControl(dlg.idGroupMembers, 1)
	do hGroupMembers~SelectedItems
		hGroupMembers~Delete(hGroupMembers~Selected)
		end


::METHOD SetOnDuty

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	CheckAssign = self~GetCategoryCheckBox(dlg.idCheckAssign, 3)
	
	hList = self~GetListControl(dlg.idGroupMembers, 1)
	if hList~SelectedItems > 0 then do sItem = 0 to hList~Items - 1
		ItemInfo. = hList~ItemInfo(sItem, 0)
		iIcon = ItemInfo.!IMAGE

		if ItemInfo.!STATE~wordpos("SELECTED") > 0 then do
			select
				when iIcon = .LOCAL["ControlCenter.iIconUser"] then iIcon = .LOCAL["ControlCenter.iIconUserOnDuty"]
				when iIcon = .LOCAL["ControlCenter.iIconGroup"] then iIcon = .LOCAL["ControlCenter.iIconGroupOnDuty"]
      		when \CheckAssign & iIcon = .LOCAL["ControlCenter.iIconUserOnDuty"] then iIcon = .LOCAL["ControlCenter.iIconUser"]
      		when \CheckAssign & iIcon = .LOCAL["ControlCenter.iIconGroupOnDuty"] then iIcon = .LOCAL["ControlCenter.iIconGroup"]
				otherwise
				iIcon = -1
				end
			if iIcon > 0 then hList~Modify(sItem, 0, ItemInfo.!TEXT, iIcon)
			end
		else do
			if CheckAssign then do -- TODO
      		select
      			when iIcon = .LOCAL["ControlCenter.iIconUserOnDuty"] then iIcon = .LOCAL["ControlCenter.iIconUser"]
      			when iIcon = .LOCAL["ControlCenter.iIconGroupOnDuty"] then iIcon = .LOCAL["ControlCenter.iIconGroup"]
      			otherwise
      			iIcon = -1
      			end
				if iIcon > 0 then hList~Modify(sItem, 0, ItemInfo.!TEXT, iIcon)
				end
			end
		end


::METHOD ShowProperties

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hGroupMembers = self~GetListControl(dlg.idGroupMembers, 1)
	sItem = hGroupMembers~Selected
	ItemInfo. = hGroupMembers~ItemInfo(sItem, 1)
	select
		when ItemInfo.!TEXT~left(1) = "U" then .LOCAL["ControlCenter.Config"]["MainDialog"]~EditUser(ItemInfo.!TEXT)
		when ItemInfo.!TEXT~left(1) = "G" then .LOCAL["ControlCenter.Config"]["MainDialog"]~EditGroup(ItemInfo.!TEXT)
		otherwise
		end


::METHOD OnGroupMembersKeyDown

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idList, Key

	KeyName = self~KeyName(Key)
	select
		when KeyName = "DELETE" then self~RemoveMember
		when KeyName = "INSERT" then nop
		otherwise
		end


::METHOD OnGroupMembersDoubleClick

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idList

	hGroupMembers = self~GetListControl(dlg.idGroupMembers, 1)
	sItem = hGroupMembers~Selected
	ItemInfo. = hGroupMembers~ItemInfo(sItem, 1)
	select
		when ItemInfo.!TEXT~left(1) = "U" then .LOCAL["ControlCenter.Config"]["MainDialog"]~EditUser(ItemInfo.!TEXT)
		when ItemInfo.!TEXT~left(1) = "G" then .LOCAL["ControlCenter.Config"]["MainDialog"]~EditGroup(ItemInfo.!TEXT)
		otherwise
		end


::METHOD Validate

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	return 1


::METHOD GetData

	expose GLB. dlg. Group.
	RC = trace(GLB.TraceOpt)

	TAB = '09'x

	Items = ""
	hList = self~GetListControl(dlg.idGroupMembers, 1)
	do sItem = 0 to hList~Items-1
		ItemInfo. = hList~ItemInfo(sItem, 0)
		iIcon = ItemInfo.!IMAGE
		ItemInfo. = hList~ItemInfo(sItem, 1)ControlCenterDialog 

		select
			when iIcon = .LOCAL["ControlCenter.iIconUserOnDuty"] then OnDuty = 'OnDuty'
			when iIcon = .LOCAL["ControlCenter.iIconGroupOnDuty"] then OnDuty = 'OnDuty'
			otherwise
			OnDuty = ''
			end
		Items = Items || ItemInfo.!TEXT OnDuty || TAB
		end
	RC = value("Group."dlg.idGroupMembers, Items)



::CLASS SelectGroupMembers SUBCLASS UserDialog INHERIT AdvancedControls MessageExtensions VirtualKeyCodes
::METHOD DefaultName ATTRIBUTE

::METHOD Init
	expose GLB. dlg.

	self~defaultname = 'The SelectGroupMembers class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~DefaultName, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

	use arg dlg.hParent, dlg.hGroupList

	self~init:super()

	dlg.idContactsList = 401
	dlg.idMembersList	 = 402
	dlg.idNew 			 = 201
	dlg.idShow 			 = 202
	dlg.idSelect 		 = 203
	dlg.idDeSelect		 = 204


	dlg.x = 10
	dlg.y = 35
	dlg.cx = 320
	dlg.cy = 200

	InitRet = self~Create(dlg.x, dlg.x, dlg.cx, dlg.cy,,
								"Select Group Members",,
								"VISIBLE NOTMODAL NOMENU",, "ARIAL", 8)


	self~ConnectCommonNotify(dlg.idContactsList, "DBLCLK", "AddToSelection")

	self~ConnectListNotify(dlg.idMembersList, "KeyDown", "OnListMembersKeyDown")
	self~ConnectCommonNotify(dlg.idMembersList, "DBLCLK", "RemoveFromSelection")

	return InitRet


::METHOD DefineDialog

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	forward class(super) continue

	self~AddText(10, 10,,, "Select name from list.")
	self~AddGrayRect(0, 23, dlg.cx, 1)
	self~AddText(205, 32,,, "Members:")
	self~AddListControl(dlg.idContactsList,,	  5, 40, 132, 115, "REPORT ASCENDING HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idMembersList, "Members",	200, 40, 112, 130, "LIST ASCENDING HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddButton(dlg.idNew, 			7,  160, 60, 12, "New Contact", "NewContact")
	self~AddButton(dlg.idShow, 		75, 160, 60, 12, "Properties", "ShowProperties")
	self~AddButton(dlg.idSelect, 		143,  42, 50, 12, "Add ->", "AddToSelection")
	self~AddButton(dlg.idDeSelect, 	143,  58, 50, 12, "<- Remove", "RemoveFromSelection")
	self~AddOkCancelRightBottom


::METHOD InitDialog

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	InitDlgRet = self~InitDialog:super

	hMembersList = self~GetListControl(dlg.idMembersList)
	hMembersList~InsertColumn(0,"", 0)
	hMembersList~InsertColumn(1,"", 0)
	hMembersList~InsertColumn(2,"", 0)
	hMembersList~InsertColumn(3,"", 0)
	hMembersList~InsertColumn(4,"", 0)
	hMembersList~InsertColumn(5,"", 0)
	hMembersList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
										 .LOCAL["ControlCenter.Config"]["SmallIconX"],,
										 .LOCAL["ControlCenter.Config"]["SmallIconY"])

	hContactsList = self~GetListControl(dlg.idContactsList)
	hContactsList~InsertColumn(0,"Name", 80)
	hContactsList~InsertColumn(1,"Token", 0)
	hContactsList~InsertColumn(2,"e-Mail Address", 80)
	hContactsList~InsertColumn(3,"Business Phone", 50)
	hContactsList~InsertColumn(4,"Business Mobile", 50)
	hContactsList~InsertColumn(5,"Home Phone", 50)

	hContactsList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
										  .LOCAL["ControlCenter.Config"]["SmallIconX"],,
										  .LOCAL["ControlCenter.Config"]["SmallIconY"])


	self~CopyListItems(dlg.hGroupList, hMembersList)
	
	MemberKeys = ''
	do Item = 0 to hMembersList~Items-1
		ItemInfo. = hMembersList~ItemInfo(Item, 1)
		MemberKeys = MemberKeys ItemInfo.!TEXT
		end

	do Key over .LOCAL["Contacts.Users"]
		if Key = .LOCAL["ControlCenter.Config"]["EntityHeader"] then iterate
		if MemberKeys~wordpos(Key) = 0 then if .LOCAL["Contacts.Users"]~HASINDEX(Key) then do
			Entity = .LOCAL["Contacts.Users"][Key]
			hContactsList~Addrow(, .LOCAL["ControlCenter.iIconUser"],,
										  Entity["!DISPLAYAS"],,
										  Entity["!TOKEN"],,
										  Entity["!EMAILADDR"],,
										  Entity["!BUSINESSPHONE"],,
										  Entity["!BUSINESSMOBILE"],,
										  Entity["!HOMEPHONE"])
			end
		end

	do Key over .LOCAL["Contacts.Groups"]
		if Key = .LOCAL["ControlCenter.Config"]["EntityHeader"] then iterate
		if MemberKeys~wordpos(Key) = 0 then if .LOCAL["Contacts.Groups"]~HASINDEX(Key) then do
			Entity = .LOCAL["Contacts.Groups"][Key]
			hContactsList~Addrow(, .LOCAL["ControlCenter.iIconGroup"],,
										  Entity["!NAME"],,
										  Entity["!TOKEN"])
			end
		end

	return InitDlgRet


::METHOD AddToSelection

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hContactsList = self~GetListControl(dlg.idContactsList)
	hMembersList = self~GetListControl(dlg.idMembersList)
	if hContactsList~SelectedItems > 0 then do
		sItem = hContactsList~Selected
		do hContactsList~SelectedItems
			self~CopyItem(hContactsList, sItem, dlg.hGroupList)
			self~MoveItem(hContactsList, sItem, hMembersList)
			hItem = hContactsList~NextSelected(sItem)
			if hItem = -1 then hItem = hContactsList~PreviousSelected(sItem)
			sItem = hItem
			end
		end


::METHOD RemoveFromSelection

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hContactsList = self~GetListControl(dlg.idContactsList)
	hMembersList = self~GetListControl(dlg.idMembersList)
	if hMembersList~SelectedItems > 0 then do
		sItem = hMembersList~Selected
		do hMembersList~SelectedItems
			Key = self~MoveItem(hMembersList, sItem, hContactsList)
			Item = dlg.hGroupList~Find(Key)
			if Item \= -1 then dlg.hGroupList~Delete(Item)
			hItem = hMembersList~NextSelected(sItem)
			if hItem = -1 then hItem = hMembersList~PreviousSelected(sItem)
			sItem = hItem
			end
		end


::METHOD MoveItem

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg fromList, sItem, toList

	Key = self~CopyItem(fromList, sItem, toList)
	fromList~Delete(sItem)
	return Key


::METHOD CopyItem

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg fromList, sItem, toList

	do c = 1 to 5
		ItemInfo. = fromList~ItemInfo(sItem, c-1)
		if c = 1 then Column.c.!IMAGE = ItemInfo.!IMAGE
		Column.c.!TEXT = ItemInfo.!TEXT
		end
	Items = toList~Items
	toList~Addrow(Items+1,,
					  Column.1.!IMAGE,,
					  Column.1.!TEXT,,
					  Column.2.!TEXT,,
					  Column.3.!TEXT,,
					  Column.4.!TEXT,,
					  Column.5.!TEXT,,
					  Column.6.!TEXT)
	return Column.1.!TEXT


::METHOD CopyListItems

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg fromList, toList

	do Item = 0 to fromList~Items - 1
		do c = 1 to 5
			ItemInfo. = fromList~ItemInfo(Item, c-1)
			if c = 1 then Column.1.!IMAGE = ItemInfo.!IMAGE
			Column.c.!TEXT = ItemInfo.!TEXT
			end
		if toList~Find(Column.1.!TEXT) = -1 then
		toList~Addrow(,,
						  Column.1.!IMAGE,,
						  Column.1.!TEXT,,
						  Column.2.!TEXT,,
						  Column.3.!TEXT,,
						  Column.4.!TEXT,,
						  Column.5.!TEXT,,
						  Column.6.!TEXT)
		end
	return


::METHOD OnListMembersKeyDown

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idList, Key

	KeyName = self~KeyName(Key)
	select
		when KeyName = "DELETE" then self~RemoveFromSelection
		when KeyName = "INSERT" then nop
		otherwise
		end


::METHOD NewContact

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Key = .LOCAL["ControlCenter.Config"]["MainDialog"]~AddUser
	if Key \= .Nil then do
		hList = self~GetListControl(dlg.idContactsList)
		Items = hList~Items
		hList~Addrow(Items+1,,
						.LOCAL["ControlCenter.iIconUser"],,
						.LOCAL["Contacts.Users"][Key]["!DISPLAYAS"],,
						.LOCAL["Contacts.Users"][Key]["!EMAILADDR"],,
						.LOCAL["Contacts.Users"][Key]["!BUSINESSPHONE"],,
						.LOCAL["Contacts.Users"][Key]["!BUSINESSMOBILE"],,
						.LOCAL["Contacts.Users"][Key]["!HOMEPHONE"])
		end


::METHOD ShowProperties

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hContactsListList = self~GetListControl(dlg.idContactsList)
	sItem = hContactsListList~Selected
	ItemInfo. = hContactsListList~ItemInfo(sItem, 1)
	select
		when ItemInfo.!TEXT~left(1) = "U" then .LOCAL["ControlCenter.Config"]["MainDialog"]~EditUser(ItemInfo.!TEXT)
		when ItemInfo.!TEXT~left(1) = "G" then .LOCAL["ControlCenter.Config"]["MainDialog"]~EditGroup(ItemInfo.!TEXT)
		otherwise
		end


::CLASS PolicyDlg SUBCLASS PropertySheet
::METHOD DefaultName ATTRIBUTE

::METHOD Init

	expose GLB. dlg. Policy.

	self~defaultname = 'The PolicyDlg class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~DefaultName, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

	use arg Policy.          -- PolicyDlg~Init

	dlg.idName 			= 1101
	dlg.idDesc 			= 1102

	dlg.idSeverity 	= 1201
	dlg.idCategory 	= 1202
	dlg.idMessage  	= 1203
	dlg.idDuplicates	= 12041
	
	dlg.idContacts 	= 1301
	dlg.idAck 			= 1302
	dlg.idAckRadio		= 13021
	dlg.idAckTimeout 	= 1303
	dlg.idAckRetry 	= 1304
	dlg.idAckEscalate = 1305
	
	dlg.idEscalate		= 1401 
	dlg.idTimeout 		= 1402

	dlg.idNotes 		= 1501


	dlg.idSelectContact 	= 201
	dlg.idNewContact 		= 202
	dlg.idRemoveContact 	= 203
	dlg.idShowContact 	= 204

	dlg.idSelectEscalate	= 211
	dlg.idNewEscalate 	= 212
	dlg.idRemoveEscalate = 213
	dlg.idShowEscalate 	= 214

--	RC = value("Policy."dlg.idDesc, "Fixe Description")

	forward class (super) continue /* call parent constructor */
	return RESULT


::METHOD HandleMessages
	msg = self~PeekDialogMessage
	if msg \= "" then say msg
	forward class(super)


::METHOD InitCategories

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg names          -- PolicyDlg~InitCategories

	forward class (super) continue

	self~catalog['names'] = .array~of("Policy", "Details", "Notify", "Escalation", "Other")
	self~catalog['page']['font'] = "ARIAL"
	self~catalog['page']['fsize'] = 8
	self~catalog['page']['leftbtntext'] = "<<"
	self~catalog['page']['rightbtntext'] = ">>"


/* The following methods are called by DefineDialog to add dialog items to the single cetagory pages */


::METHOD Policy
	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~AddText(10, 10,,, "Enter name and description for this policy here.")
	self~AddGrayRect(5, 23, 280, 1)
	self~AddText( 5, 32,,, "Policy Name:")
	self~AddText( 5, 48,,, "Description:")
	self~AddEntryLine(dlg.idName, "Name", 			60, 32,  100, 12, "AUTOSCROLLH")
	self~AddEntryLine(dlg.idDesc, "Description", 60, 48,  220, 12, "AUTOSCROLLH")


::METHOD Details
	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~AddText(10, 10,,, "Enter detail information about this policy here.")
	self~AddGrayRect(5, 23, 280, 1)
	self~AddText( 5, 32,,, "Severity:")
	self~AddText( 5, 86,,, "Category:")
	self~AddText( 5, 102,,, "Message:")
	self~AddText( 5, 130,,, "Allow duplicate alarms:")
	self~AddListBox(dlg.idSeverity, "Severity", 60, 32, 100, 58, "MULTI")
	self~AddEntryLine(dlg.idCategory, "Category", 60, 86, 100, 12, "AUTOSCROLLH")
	self~AddEntryLine(dlg.idMessage, "Message",  60, 102, 100, 12, "AUTOSCROLLH")
	self~AddRadioGroup(dlg.idDuplicates, 100, 122,, "Yes No", "NOBORDER" )
	self~No = 1


::METHOD InitDetails
	expose GLB. dlg. Policy.
	RC = trace(GLB.TraceOpt)
	
	Category = 2
	
--	cListBox = GetListBox(dlg.idSeverity, Category)
	do Severity = 1 to 6
		self~AddCategoryListEntry(dlg.idSeverity, Severity, Category)
		end
	

::METHOD Notify
	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)
	
	self~AddText(10, 10,,, "Enter notify information for this policy.")
	self~AddGrayRect(5, 23, 280, 1)
	self~AddText( 5, 32,,, "Contacts:")
	self~AddListControl(dlg.idContacts, "Contacts",  60, 32, 150, 42, "LIST ASCENDING VSCROLL SHOWSELALWAYS")
	self~AddButton(dlg.idSelectContact,	225, 30, 60, 12, "Select Contact", "SelectContact")
	self~AddButton(dlg.idNewContact, 	225, 44, 60, 12, "New Contact", "NewContact")
	self~AddButton(dlg.idRemoveContact,	225, 58, 60, 12, "Remove", "RemoveContact")
	self~AddButton(dlg.idShowContact,	225, 72, 60, 12, "Properties", "ShowContact")
	self~AddGroupBox( 5, 84, 280, 60, "Acknowledge:")
	self~AddRadioGroup(dlg.idAckRadio, 15, 90,,"Any All None")
	self~AddText( 80, 96,,, "Timeout:")
	self~AddText( 80, 112,,, "Retries:")
	self~None = 1
	self~AddText( 80, 128,,, "Escalate to:")
	self~AddEntryLine(dlg.idAckTimeout, "AckTimeout",   120, 96, 45, 12, "AUTOSCROLLH")
	self~AddEntryLine(dlg.idAckRetry, "AckRetry",  		 120, 112, 45, 12, "AUTOSCROLLH")
--	self~AddEntryLine(dlg.idAckEscalate, "AckEscalate", 120, 128, 150, 12, "AUTOSCROLLH")
	self~AddComboBox(dlg.idAckEscalate, "AckEscalate", 120, 128, 150, 60, "LIST SORT VSCROLL")


::METHOD InitNotify
	expose GLB. dlg. Policy.
	RC = trace(GLB.TraceOpt)
	
	self~ConnectButtonNotify(dlg.idAckRadio+0, "HILITE", "EnableACK")
	self~ConnectButtonNotify(dlg.idAckRadio+1, "HILITE", "EnableACK")
	self~ConnectButtonNotify(dlg.idAckRadio+2, "HILITE", "DisableACK")

	TAB = '09'x
	Category = 3
	
	do Severity = 1 to 6
		self~AddCategoryListEntry(dlg.idSeverity, Severity, Category)
		end

	hList = self~GetListControl(dlg.idContacts, Category)
	hList~InsertColumn(0,"", 0)
	hList~InsertColumn(1,"", 0)
	hList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
								.LOCAL["ControlCenter.Config"]["SmallIconX"],,
								.LOCAL["ControlCenter.Config"]["SmallIconY"])

	Items = value("Policy."dlg.idContacts)
	do until Items~length = 0
		parse var Items Key (TAB) Items
		select
			when Key~left(1) = "U" then do
				if .LOCAL["Contacts.Users"]~HASINDEX(Key) then do
      			Entity = .LOCAL["Contacts.Users"][Key]
      			hList~Addrow(, .LOCAL["ControlCenter.iIconUser"],,
      								Entity["!DISPLAYAS"],,
      								Entity["!TOKEN"])
      			end
      		end
			when Key~left(1) = "G" then do
				if .LOCAL["Contacts.Groups"]~HASINDEX(Key) then do
					Entity = .LOCAL["Contacts.Groups"][Key]
					hList~Addrow(, .LOCAL["ControlCenter.iIconGroup"],,
										Entity["!NAME"],,
										Entity["!TOKEN"])
					end
				end
			otherwise
			iterate
			end
		end

	hComboBox = self~GetComboBox(dlg.idAckEscalate, Category)
	if hComboBox \= .nil then do
		hComboBox~add("")
		Collection = .LOCAL["AlarmManager.Policies"]
		do Key over Collection
			if Key = .LOCAL["ControlCenter.Config"]["EntityHeader"] then iterate
			if Key = Policy.!TOKEN then iterate
			hComboBox~add(Collection[Key]["!NAME"])
			end
		hComboBox~SelectIndex(1)
		end

	

::METHOD Escalation
	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~AddText(10, 10,,, "Enter escalation information for this policy.")
	self~AddGrayRect(5, 23, 280, 1)
	self~AddText( 5, 32,,, "Escalate to:")
	self~AddListControl(dlg.idEscalate, "Contacts",  60, 32, 150, 42, "LIST ASCENDING VSCROLL SHOWSELALWAYS")
	self~AddButton(dlg.idSelectEscalate, 	225, 30, 60, 12, "Select Contact", "SelectEscalate")
	self~AddButton(dlg.idNewEscalate, 		225, 44, 60, 12, "New Contact", "NewContact")
	self~AddButton(dlg.idRemoveEscalate, 	225, 58, 60, 12, "Remove", "RemoveEscalate")
	self~AddButton(dlg.idShowEscalate, 	225, 72, 60, 12, "Properties", "ShowEscalate")
	self~AddText( 5, 96,,, "Timeout:")
	self~AddEntryLine(dlg.idTimeout, "Timeout",   60, 96, 45, 12, "AUTOSCROLLH")


::METHOD InitEscalation
	expose GLB. dlg. Policy.
	RC = trace(GLB.TraceOpt)
	
	TAB = '09'x
	Category = 4
	
	hList = self~GetListControl(dlg.idEscalate, Category)
	hList~InsertColumn(0,"", 0)
	hList~InsertColumn(1,"", 0)
	hList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
								.LOCAL["ControlCenter.Config"]["SmallIconX"],,
								.LOCAL["ControlCenter.Config"]["SmallIconY"])

	Items = value("Policy."dlg.idEscalate)
	do until Items~length = 0
		parse var Items Key (TAB) Items
		select
			when Key~left(1) = "U" then do
				if .LOCAL["Contacts.Users"]~HASINDEX(Key) then do
      			Entity = .LOCAL["Contacts.Users"][Key]
      			hList~Addrow(, .LOCAL["ControlCenter.iIconUser"],,
      								Entity["!DISPLAYAS"],,
      								Entity["!TOKEN"])
      			end
      		end
			when Key~left(1) = "G" then do
				if .LOCAL["Contacts.Groups"]~HASINDEX(Key) then do
					Entity = .LOCAL["Contacts.Groups"][Key]
					hList~Addrow(, .LOCAL["ControlCenter.iIconGroup"],,
										Entity["!NAME"],,
										Entity["!TOKEN"])
					end
				end
			otherwise
			iterate
			end
		end

	
::METHOD Other
	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~AddText(10, 10,,, "Additional information about this policy.")
	self~AddGrayRect(5, 23, 280, 1)
	self~AddText( 5, 27,,, "Notes:")
	self~AddEntryLine(dlg.idNotes, "NOTES",  5, 37, 280, 90, "MULTILINE VSCROLL")


::METHOD EnableAck

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~enableItem(dlg.idAckTimeout)
	self~enableItem(dlg.idAckRetry)
	self~enableItem(dlg.idAckEscalate)


::METHOD DisableAck

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~disableItem(dlg.idAckTimeout)
	self~disableItem(dlg.idAckRetry)
	self~disableItem(dlg.idAckEscalate)


::METHOD SelectContact

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	dlg = .SelectGroupMembers~new(self, self~GetListControl(dlg.idContacts, 3))
	if dlg~InitCode <> 0 then do; say "Dialog init did not work"; exit; end
	dlg~Execute("SHOWTOP")
	dlg~deinstall


::METHOD NewContact
	.LOCAL["ControlCenter.Config"]["MainDialog"]~AddUser


::METHOD RemoveContact

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hList = self~GetListControl(dlg.idContacts, 3)
	do hList~SelectedItems
		hList~Delete(hList~Selected)
		end


::METHOD ShowContact

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hList = self~GetListControl(dlg.idContacts, 3)
	sItem = hList~Selected
	ItemInfo. = hList~ItemInfo(sItem, 1)
	select
		when ItemInfo.!TEXT~left(1) = 'U' then .LOCAL["ControlCenter.Config"]["MainDialog"]~EditUser(ItemInfo.!TEXT)
		when ItemInfo.!TEXT~left(1) = 'G' then .LOCAL["ControlCenter.Config"]["MainDialog"]~EditGroup(ItemInfo.!TEXT)
		otherwise
		end

::METHOD SelectEscalate

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	dlg = .SelectGroupMembers~new(self, self~GetListControl(dlg.idEscalate, 4))
	if dlg~InitCode <> 0 then do; say "Dialog init did not work"; exit; end
	dlg~Execute("SHOWTOP")
	dlg~deinstall


::METHOD RemoveEscalate

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hList = self~GetListControl(dlg.idEscalate, 4)
	do hList~SelectedItems
		hList~Delete(hList~Selected)
		end


::METHOD ShowEscalate

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hList = self~GetListControl(dlg.idEscalate, 4)
	sItem = hList~Selected
	ItemInfo. = hList~ItemInfo(sItem, 1)
	select
		when ItemInfo.!TEXT~left(1) = 'U' then .LOCAL["ControlCenter.Config"]["MainDialog"]~EditUser(ItemInfo.!TEXT)
		when ItemInfo.!TEXT~left(1) = 'G' then .LOCAL["ControlCenter.Config"]["MainDialog"]~EditGroup(ItemInfo.!TEXT)
		otherwise
		end


::METHOD GetData
	expose GLB. dlg. Policy.
	RC = trace(GLB.TraceOpt)

	TAB = '09'x
	
	Items = ""
	hList = self~GetListControl(dlg.idContacts, 3)
	do sItem = 0 to hList~Items-1
		ItemInfo. = hList~ItemInfo(sItem, 1)
		Items = Items || ItemInfo.!TEXT || TAB
		end
	RC = value("Policy."dlg.idContacts, Items)

	Items = ""
	hList = self~GetListControl(dlg.idEscalate, 4)
	do sItem = 0 to hList~Items-1
		ItemInfo. = hList~ItemInfo(sItem, 1)
		Items = Items || ItemInfo.!TEXT || TAB
		end
	RC = value("Policy."dlg.idEscalate, Items)



::CLASS MessageDlg SUBCLASS PropertySheet
::METHOD DefaultName ATTRIBUTE

::METHOD Init

	expose GLB. dlg. MSG.

	self~defaultname = 'The MessageDlg class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~DefaultName, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

	use arg MSG.

do m over MSG.
	say "MSG."m"="MSG.m
	end
--	self~init:super()

	dlg.idDetails 		=  801

	dlg.idText 			= 1108

	dlg.idNotes 		= 1301

	dlg.idReply		 	= 201

	forward class (super) continue /* call parent constructor */

	return RESULT


::METHOD InitCategories

	expose GLB. dlg.
	use arg names
	RC = trace(GLB.TraceOpt)

	forward class (super) continue

	self~catalog['names'] = .array~of("Message", "Reply", "Other")
	self~catalog['page']['font'] = "ARIAL"
	self~catalog['page']['fsize'] = 8
	self~catalog['page']['leftbtntext'] = "<<"
	self~catalog['page']['rightbtntext'] = ">>"


/* The following methods are called by DefineDialog to add dialog items to the single cetagory pages */


::METHOD Message
	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~AddText(10, 10,,, "Message details")
	self~AddGrayRect(5, 23, 280, 1)
	self~AddListControl(dlg.idDetails,, 5, 48, 285, 95, "ASCENDING REPORT HSCROLL VSCROLL")


::METHOD InitMessage
	expose GLB. dlg. MSG.
	RC = trace(GLB.TraceOpt)

	hList = self~GetListControl(dlg.idDetails)
	hList~InsertColumn(0, "Variable Name", 85)
	hList~InsertColumn(1, "Value", 160)
	
	Entity = .LOCAL["AlarmManager.Messages"][MSG.1000]
	do VarName over Entity
		VarValue = Entity[VarName]
		hList~AddRow(, 0, VarName, VarValue)
		end
	

::METHOD Reply
	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~AddText(10, 10,,, "Reply to Message")
	self~AddGrayRect(5, 23, 280, 1)
	self~AddText( 5, 27,,, "Text:")
	self~AddEntryLine(dlg.idText, "Text", 5, 48, 285, 72, "MULTILINE AUTOSCROLLH AUTOSCROLLV VSCROLL")
	self~AddButton(dlg.idReply, 235, 130, 45, 12, "Reply", "ReplyToMessage")


::METHOD Other
	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~AddText(10, 10,,, "Additional information about this message.")
	self~AddGrayRect(5, 23, 280, 1)
	self~AddText( 5, 27,,, "Notes:")
	self~AddEntryLine(dlg.idNotes, "NOTES",  5, 37, 280, 90, "MULTILINE VSCROLL")


::METHOD ReplyToMessage

	expose GLB. dlg. MSG.
	RC = trace(GLB.TraceOpt)

	self~disableItem(dlg.idReply)
	self~disableItem(dlg.idText)

	self~GetData

	ReplyMSG.!TTS = GetTimeStamp()
	ReplyMSG.!UD = self~Text

	ReplyMSG.!DA = .LOCAL["AlarmManager.Messages"][MSG.1000]["!OA"]
	.message~new(.LOCAL["ControlCenter.Config"]["MainDialog"],,
					 "AddMessageToOutbox",,
					 "Individual", ReplyMSG.)~~send

	self~enableItem(dlg.idReply)
	self~enableItem(dlg.idText)



::CLASS HmcDlg SUBCLASS PropertySheet
::METHOD DefaultName ATTRIBUTE

::METHOD Init

	expose GLB. dlg. Hmc.

	self~defaultname = 'The HmcDlg class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~DefaultName, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

	use arg Hmc.

--	self~init:super()

	dlg.idName 			= 1101
	dlg.idHostName 	= 1102
	dlg.idCommunity 	= 1103
	dlg.idApiTimeout	= 1104

	dlg.idNotes 		= 1201

	forward class (super) continue /* call parent constructor */

	return RESULT


::METHOD InitCategories

	expose GLB. dlg.
	use arg names
	RC = trace(GLB.TraceOpt)

	forward class (super) continue

	self~catalog['page']['font'] = "ARIAL"
	self~catalog['page']['fsize'] = 8
	self~catalog['page']['leftbtntext'] = "<<"
	self~catalog['page']['rightbtntext'] = ">>"


/* The following methods are called by DefineDialog to add dialog items to the single cetagory pages */


::METHOD Name
	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~AddText(10, 10,,, "Enter name and information for this HMC here.")
	self~AddGrayRect(5, 23, 280, 1)
	self~AddText( 5, 32,,, "Name:")
	self~AddText( 5, 48,,, "Host Name:")
	self~AddText( 5, 64,,, "SNMP Community:")
	self~AddText( 5, 80,,, "API Timout:")
	self~AddEntryLine(dlg.idName, 		"NAME",			70, 32,  80, 12, "AUTOSCROLLH")
	self~AddEntryLine(dlg.idHostName, 	"HOSTNAME",		70, 48,  220, 12, "AUTOSCROLLH")
	self~AddEntryLine(dlg.idCommunity, 	"COMMUNITY",	70, 64,  80, 12, "AUTOSCROLLH")
	self~AddEntryLine(dlg.idApiTimeout, "APITIMEOUT",	70, 80,  80, 12, "AUTOSCROLLH")
	self~ConnectEditNotify(dlg.idApiTimeout, "UPDATE", OnlyNumerics)

::METHOD Other
	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~AddText(10, 10,,, "Additional information about this HMC.")
	self~AddGrayRect(5, 23, 280, 1)
	self~AddText( 5, 27,,, "Notes:")
	self~AddEntryLine(dlg.idNotes, "NOTES",  5, 37, 280, 90, "MULTILINE VSCROLL")


::METHOD OnlyNumerics

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idControl, hControl

	idControl = BinaryAnd(idControl, "0x0000FFFF")

	cControl = self~GetEditControl(idControl)
	Input = cControl~GetLine(1)
	if input~length > 0 then do
		LastChar = Input~right(1)
		if LastChar~DataType("N") = 0 then do
			cControl~SetModified(0)
			cControl~select(Input~length, 0)
			cControl~ReplaceSelText("")
			call beep 523, 100
			end
		end


::METHOD Validate

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	return 1



::CLASS SmsDlg SUBCLASS UserDialog INHERIT AdvancedControls MessageExtensions VirtualKeyCodes
::METHOD DefaultName ATTRIBUTE
::METHOD ValidNumber ATTRIBUTE
::METHOD ValidText ATTRIBUTE
::METHOD ValidRecipients ATTRIBUTE

::METHOD Init
	expose GLB. dlg.

	self~defaultname = 'The SmsDlg class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~DefaultName, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

	use arg dlg.hParent

	self~init:super()

	self~ValidNumber = .FALSE
	self~ValidText = .FALSE
	self~ValidRecipients = .FALSE

	dlg.idOK = 1
	dlg.idCancel = 2

	dlg.idNumber = 			401
	dlg.idText = 				402
	dlg.idCounter = 			403
	dlg.idContactsList = 	404
	dlg.idRecipientList	= 	405
	dlg.idResult =			 	406

	dlg.idNew = 				201
	dlg.idShow	= 				202
	dlg.idSelect = 			203
	dlg.idDeSelect = 			204
	dlg.idSend = 				205
	dlg.idSendToOutbox = 	206


	dlg.x = 10
	dlg.y = 35
	dlg.cx = 380
	dlg.cy = 300 --240

	InitRet = self~Create(dlg.x, dlg.x, dlg.cx, dlg.cy,,
								"Send SMS message",,
								"VISIBLE NOTMODAL NOMENU",, "ARIAL", 8)

	self~ConnectCommonNotify(dlg.idContactsList, "DBLCLK", "AddToSelection")

	self~ConnectListNotify(dlg.idRecipientList, "KeyDown", "OnListRecipientsKeyDown")
	self~ConnectCommonNotify(dlg.idRecipientList, "DBLCLK", "RemoveFromSelection")
	self~ConnectEditNotify(dlg.idNumber, "CHANGE", OnEditNumber)
	self~ConnectEditNotify(dlg.idText, "UPDATE", OnEditText)

	return InitRet


::METHOD DefineDialog

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	forward class(super) continue

	self~AddText(10, 10,,, "Enter number or select from Contacts and enter your message text")
	self~AddGrayRect(0, 23, dlg.cx, 1)
	self~AddText(5, 32,,, "Number:")
	self~AddText(5, 48,,, "Text:")
	self~AddText(250, 38, 30,, "0/160", "RIGHT", dlg.idCounter)
	self~AddText(282, 38,,, "characters")
	self~AddText(5, 86,,, "Contacts:")
	self~AddText(260, 86,,, "Recipients:")
	self~AddEntryLine(dlg.idNumber, "Number",	  60, 32,  100, 12, "AUTOSCROLLH")
	self~AddEntryLine(dlg.idText, "Text",		  60, 48, 312, 36, "MULTILINE AUTOSCROLLH AUTOSCROLLV VSCROLL")
	self~AddListControl(dlg.idContactsList,,	   5, 96, 190, 100, "REPORT ASCENDING HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddListControl(dlg.idRecipientList,, 260, 96, 112, 116, "LIST ASCENDING HSCROLL VSCROLL SHOWSELALWAYS")
	self~AddButton(dlg.idNew, 			7,  200, 60, 12, "New Contact", "NewContact")
	self~AddButton(dlg.idShow, 		75, 200, 60, 12, "Properties", "ShowProperties")
	self~AddButton(dlg.idSelect, 		203,  96, 50, 12, "Add ->", "AddToSelection")
	self~AddButton(dlg.idDeSelect, 	203, 112, 50, 12, "<- Remove", "RemoveFromSelection")
	self~AddButton(dlg.idSend, 		203, 200, 50, 12, "Send", "SendSmsMessage", "DISABLED")
	self~AddButton(dlg.idSendToOutbox, 203, 214, 75, 12, "Send to Outbox", "SendToOutbox", "DISABLED")
	self~AddOkCancelRightBottom

	self~AddEntryLine(dlg.idResult,,	 0, 230, 380, 48, "MULTILINE READONLY AUTOSCROLLH AUTOSCROLLV VSCROLL")


::METHOD InitDialog

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	InitDlgRet = self~InitDialog:super

--	hText = self~GetEditControl(dlg.idText)
--	hText~SetLimit(160)

	hRecipientsList = self~GetListControl(dlg.idRecipientList)
	hRecipientsList~InsertColumn(0,"", 0)
	hRecipientsList~InsertColumn(1,"", 0)
	hRecipientsList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
											 .LOCAL["ControlCenter.Config"]["SmallIconX"],,
											 .LOCAL["ControlCenter.Config"]["SmallIconY"])

	hContactsList = self~GetListControl(dlg.idContactsList)
	hContactsList~InsertColumn(0,"Name", 75)
	hContactsList~InsertColumn(1,"Token", 0)
	hContactsList~InsertColumn(2,"Business Mobile", 55)

	hContactsList~SetSmallImages(.LOCAL["ControlCenter.Config"]["SmallIcons"],,
										  .LOCAL["ControlCenter.Config"]["SmallIconX"],,
										  .LOCAL["ControlCenter.Config"]["SmallIconY"])

	do Key over .LOCAL["Contacts.Users"]
		if Key = .LOCAL["ControlCenter.Config"]["EntityHeader"] then iterate
		if hRecipientsList~Find(Key) = -1 then if .LOCAL["Contacts.Users"]~HASINDEX(Key) then do
			Entity = .LOCAL["Contacts.Users"][Key]
			if Entity["!BUSINESSMOBILE"] \= .NIL then
			hContactsList~Addrow(, .LOCAL["ControlCenter.iIconUser"],,
										  Entity["!DISPLAYAS"],,
										  Entity["!TOKEN"],,
										  Entity["!BUSINESSMOBILE"])
			end
		end

	do Key over .LOCAL["Contacts.Groups"]
		if Key = .LOCAL["ControlCenter.Config"]["EntityHeader"] then iterate
		if hRecipientsList~Find(Key) = -1 then if .LOCAL["Contacts.Groups"]~HASINDEX(Key) then do
			Entity = .LOCAL["Contacts.Groups"][Key]
			hContactsList~Addrow(, .LOCAL["ControlCenter.iIconGroup"],,
										  Entity["!NAME"],,
										  Entity["!TOKEN"])
			end
		end

	return InitDlgRet


::METHOD AddToSelection

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hContactsList = self~GetListControl(dlg.idContactsList)
	hRecipientsList = self~GetListControl(dlg.idRecipientList)
	if hContactsList~SelectedItems > 0 then do
		sItem = hContactsList~Selected
		do hContactsList~SelectedItems
			self~MoveItem(hContactsList, sItem, hRecipientsList)
			hItem = hContactsList~NextSelected(sItem)
			if hItem = -1 then hItem = hContactsList~PreviousSelected(sItem)
			sItem = hItem
			end
		end

	if hRecipientsList~Items > 0 then self~ValidRecipients = .TRUE
										  else self~ValidRecipients = .FALSE
	self~EnableSendButton


::METHOD EnableSendButton

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

--	hButton = self~GetButtonControl(dlg.idSend)
--	if self~ValidText & (self~ValidNumber | self~ValidRecipients),
--	then hButton~Enable
--	else hButton~Disable
--	hButton = self~GetButtonControl(dlg.idSend)
	if self~ValidText & (self~ValidNumber | self~ValidRecipients) then do
		self~GetButtonControl(dlg.idSend)~Enable
		self~GetButtonControl(dlg.idSendToOutbox)~Enable
		end
	else do
		self~GetButtonControl(dlg.idSend)~Disable
		self~GetButtonControl(dlg.idSendToOutbox)~Disable
		end


::METHOD RemoveFromSelection

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hContactsList = self~GetListControl(dlg.idContactsList)
	hRecipientsList = self~GetListControl(dlg.idRecipientList)
	if hRecipientsList~SelectedItems > 0 then do
		sItem = hRecipientsList~Selected
		do hRecipientsList~SelectedItems
			Key = self~MoveItem(hRecipientsList, sItem, hContactsList)
			hItem = hRecipientsList~NextSelected(sItem)
			if hItem = -1 then hItem = hRecipientsList~PreviousSelected(sItem)
			sItem = hItem
			end
		end

	if hRecipientsList~Items > 0 then self~ValidRecipients = .TRUE
										  else self~ValidRecipients = .FALSE
	self~EnableSendButton


::METHOD MoveItem

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg fromList, sItem, toList

	Key = self~CopyItem(fromList, sItem, toList)
	fromList~Delete(sItem)
	return Key


::METHOD CopyItem

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg fromList, sItem, toList

	do c = 1 to 5
		ItemInfo. = fromList~ItemInfo(sItem, c-1)
		if c = 1 then Column.c.!IMAGE = ItemInfo.!IMAGE
		Column.c.!TEXT = ItemInfo.!TEXT
		end
	Items = toList~Items
	toList~Addrow(Items+1,,
					  Column.1.!IMAGE,,
					  Column.1.!TEXT,,
					  Column.2.!TEXT,,
					  Column.3.!TEXT,,
					  Column.4.!TEXT,,
					  Column.5.!TEXT)
	return Column.1.!TEXT


::METHOD CopyListItems

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg fromList, toList

	do Item = 0 to fromList~Items - 1
		do c = 1 to 5
			ItemInfo. = fromList~ItemInfo(Item, c-1)
			if c = 1 then Column.1.!IMAGE = ItemInfo.!IMAGE
			Column.c.!TEXT = ItemInfo.!TEXT
			end
		if toList~Find(Column.1.!TEXT) = -1 then
		toList~Addrow(,,
						  Column.1.!IMAGE,,
						  Column.1.!TEXT,,
						  Column.2.!TEXT,,
						  Column.3.!TEXT,,
						  Column.4.!TEXT,,
						  Column.5.!TEXT)
		end
	return


::METHOD OnListRecipientsKeyDown

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idList, Key

	KeyName = self~KeyName(Key)
	select
		when KeyName = "DELETE" then self~RemoveFromSelection
		when KeyName = "INSERT" then nop
		otherwise
		end


::METHOD OnEditNumber

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idControl, hControl

	idControl = BinaryAnd(idControl, "0x0000FFFF")

	hControl = self~GetEditControl(idControl)
	Input = hControl~GetLine(1)
	if Input~length > 0 then do
		LastChar = Input~right(1)
		if LastChar~verify("1234567890 ") > 0 then do
			if \(Input~length = 1 & LastChar = '+') then do
				hControl~SetModified(0)
				hControl~select(Input~length, 0)
				hControl~ReplaceSelText("")
				call beep 523, 100
				end
			end
		end

	if Input~strip~length > 0 then self~ValidNumber = .TRUE
									  else self~ValidNumber = .FALSE
	self~EnableSendButton


::METHOD OnEditText

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg idControl, hControl

	idControl = BinaryAnd(idControl, "0x0000FFFF")

	hControl = self~GetEditControl(idControl)
	nLines = hControl~lines
	nLength = 0
	do l = 1 to nLines
		nLength = nLength + hControl~LineLength(l)
		end
	nLength = nLength + (nLines-1)*2

	hCounter = self~GetStaticControl(dlg.idCounter)
	hCounter~Title=nLength"/160"
	if nLength > 160 then do
		call beep 523, 100
		end

	if nLength > 0 then self~ValidText = .TRUE
						else self~ValidText = .FALSE
	self~EnableSendButton


::METHOD NewContact

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Key = .LOCAL["ControlCenter.Config"]["MainDialog"]~AddUser
	if Key \= .Nil then do
		hList = self~GetListControl(dlg.idContactsList)
		Items = hList~Items
		Entity = .LOCAL["Contacts.Users"][Key]
		hList~Addrow(Items+1,,
						.LOCAL["ControlCenter.iIconUser"],,
						 Entity["!DISPLAYAS"],,
						 Entity["!EMAILADDR"],,
						 Entity["!BUSINESSPHONE"],,
						 Entity["!BUSINESSMOBILE"],,
						 Entity["!HOMEPHONE"])
		end


::METHOD ShowProperties

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	hContactsListList = self~GetListControl(dlg.idContactsList)
	sItem = hContactsListList~Selected
	ItemInfo. = hContactsListList~ItemInfo(sItem, 1)
	select
		when ItemInfo.!TEXT~left(1) = "U" then .LOCAL["ControlCenter.Config"]["MainDialog"]~EditUser(ItemInfo.!TEXT)
		when ItemInfo.!TEXT~left(1) = "G" then .LOCAL["ControlCenter.Config"]["MainDialog"]~EditGroup(ItemInfo.!TEXT)
		otherwise
		end



::METHOD SendSmsMessage

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~disableItem(dlg.idOK)
	self~disableItem(dlg.idCancel)
	self~disableItem(dlg.idNew)
	self~disableItem(dlg.idShow)
	self~disableItem(dlg.idSelect)
	self~disableItem(dlg.idDeSelect)
	self~disableItem(dlg.idSend)
	self~disableItem(dlg.idSendToOutbox)
	self~disableItem(dlg.idNumber)
	self~disableItem(dlg.idText)

	self~GetData
--  	hControl = EditControl(dlg.idNumber)
--  	Number = hControl~value
--  	hControl = self~GetEditControl(dlg.idText)
--  	Text = hControl~value

	GSM = .LOCAL["ControlCenter.Config"]["GSM"]
	if GSM~Initialize > 0 then do
		if self~ValidRecipients then do
			hList = self~GetListControl(dlg.idRecipientList)
			Recipients. = ExpandContactsFromList(hList, "!BUSINESSMOBILE")
			end
		if self~ValidNumber then Recipients.0 = self~Number

		hControl = self~GetEditControl(dlg.idResult)
		hParent = .LOCAL["ControlCenter.Config"]["MainDialog"]
		do i over Recipients.
			Recipients.i = Recipients.i~space(0)
			SMS. = GSM~SendMessage(Recipients.i, self~Text)

			hControl~ReplaceSelText(self~Text'0d0a'x)
			hControl~ReplaceSelText(SMS.!RESULT)
			hParent~WriteToLog(self~Text)
			hParent~WriteToLog(SMS.!RESULT)
			
			MSG.!TOKEN = 'M'GetUniqueToken()
			MSG.!MEM = "PC"
			MSG.!MR = SMS.!MR
			MSG.!STAT = "PC SENT"
			MSG.!DA = Recipients.i
			MSG.!RESULT = SMS.!RESULT
     		MSG.!STATUS = SMS.!ERROR
			MSG.!SCTS = GetTimeStamp() --MSG.!SCTS
			MSG.!UDL = ""
			MSG.!UD = self~Text

			Key = MSG.!TOKEN
			MSG.!QTYPE = "Sent"
			hParent~SetProperties(.LOCAL["AlarmManager.Messages"], Key, MSG.)
			hParent~AddMessageToList(Key)

			call SleepMS(2000)
			end
		end

	self~enableItem(dlg.idOK)
	self~enableItem(dlg.idCancel)
	self~enableItem(dlg.idNew)
	self~enableItem(dlg.idShow)
	self~enableItem(dlg.idSelect)
	self~enableItem(dlg.idDeSelect)
	self~enableItem(dlg.idSend)
	self~enableItem(dlg.idSendToOutbox)
	self~enableItem(dlg.idNumber)
	self~enableItem(dlg.idText)


::METHOD SendToOutbox

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~disableItem(dlg.idOK)
	self~disableItem(dlg.idCancel)
	self~disableItem(dlg.idNew)
	self~disableItem(dlg.idShow)
	self~disableItem(dlg.idSelect)
	self~disableItem(dlg.idDeSelect)
	self~disableItem(dlg.idSend)
	self~disableItem(dlg.idSendToOutbox)
	self~disableItem(dlg.idNumber)
	self~disableItem(dlg.idText)

	self~GetData

	if self~ValidRecipients then do
		hList = self~GetListControl(dlg.idRecipientList)
		Recipients. = ExpandContactsFromList(hList, "!BUSINESSMOBILE")
		end

	if self~ValidNumber then Recipients.0 = self~Number

	MSG.!TTS = GetTimeStamp()
	MSG.!UD = self~Text

	do r over Recipients.
		MSG.!DA = Recipients.r~space(0)
		.message~new(.LOCAL["ControlCenter.Config"]["MainDialog"],,
						 "AddMessageToOutbox",,
						 "Individual", MSG.)~~send
		end

	self~enableItem(dlg.idOK)
	self~enableItem(dlg.idCancel)
	self~enableItem(dlg.idNew)
	self~enableItem(dlg.idShow)
	self~enableItem(dlg.idSelect)
	self~enableItem(dlg.idDeSelect)
	self~enableItem(dlg.idSend)
	self~enableItem(dlg.idSendToOutbox)
	self~enableItem(dlg.idNumber)
	self~enableItem(dlg.idText)




::CLASS AT_Command SUBCLASS UserDialog INHERIT AdvancedControls MessageExtensions VirtualKeyCodes
::METHOD DefaultName ATTRIBUTE

::METHOD Init
	expose GLB. dlg.

	self~defaultname = 'The AT_Command class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~DefaultName, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

	use arg dlg.hParent

	self~init:super()

	dlg.idOK = 1
	dlg.idAT = 			401
	dlg.idResult =	 	402

	dlg.idSubmit = 	201


	dlg.x = 10
	dlg.y = 35
	dlg.cx = 380
	dlg.cy = 300 --240

--	InitRet = self~Create(dlg.x, dlg.x, dlg.cx, dlg.cy,,
	InitRet = self~CreateCenter( dlg.cx, dlg.cy,,
								"Issue AT commands",,
								"VISIBLE NOTMODAL NOMENU",, "ARIAL", 8 )

	return InitRet


::METHOD DefineDialog

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	forward class(super) continue

	self~AddText(10, 10,,, "Enter AT command")
	self~AddGrayRect(0, 23, dlg.cx, 1)
--	self~AddEntryLine(dlg.idAT, "Command", 0, 32, 380, 36, "MULTILINE AUTOSCROLLH AUTOSCROLLV VSCROLL")
	self~AddComboBox(dlg.idAT, "Command", 0, 32, 380, 144, "VSCROLL")
	self~AddButton(dlg.idSubmit, 20, 75, 50, 12, "Submit", "SubmitCommand")
	self~AddEntryLine(dlg.idResult,,	 0, 95, 380, 160, "MULTILINE READONLY AUTOSCROLLH AUTOSCROLLV VSCROLL")
	self~AddOkCancelRightBottom


::METHOD OK

	self~OK:super()
	self~finished = 0
	self~SubmitCommand

	return self~finished


::METHOD SubmitCommand

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	CR = '0D'x
	LF = '0A'x
	CRLF = CR || LF
	SUB = '1A'x
	ESC = '1B'x

	hControl = self~GetComboBox(dlg.idAT)
	sIndex  = hControl~SelectedIndex
	if sIndex = 0 then do
		Command = hControl~GetText(1)
		self~GetData
		Command = self~Command~strip
		if hControl~Find(Command,, 'E') = 0 then do
			hControl~insert(1, Command)
			end
		end
	else Command = hControl~Selected

	if Command~length > 0 then do
		GSM = .LOCAL["ControlCenter.Config"]["GSM"]
		if GSM~Initialize > 0 then do
			AT. = "READREQ"
			select
				when Command~left(1) = '~' then do
					interpret "GSM"Command
					end
				when Command = 'SUB' then GSM~Write(SUB)
				when Command = 'ESC' then GSM~Write(ESC)
				when Command~left(2) = 'AT' then AT. = GSM~AT(Command)
				otherwise
				GSM~Write( Command || CR)
				end

			if AT. = "READREQ" then AT. = GSM~Read

			hControl = self~GetEditControl(dlg.idResult)
			hControl~ReplaceSelText(AT.!RESULT || CRLF)
			end
		end



::CLASS ShowDirectory SUBCLASS UserDialog INHERIT AdvancedControls MessageExtensions VirtualKeyCodes
::METHOD DefaultName ATTRIBUTE
::METHOD CursorShape ATTRIBUTE

::METHOD Init
	expose GLB. dlg.

	self~defaultname = 'The ShowDirectory class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~DefaultName, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

	use arg dlg.hParent

	self~init:super()

	dlg.idCancel = 2
	dlg.idDirectory = 401
	dlg.idKey =		 	402
	dlg.idResult =	 	403

	dlg.idShow =	 	201


	dlg.x = 10
	dlg.y = 35
	dlg.cx = 380
	dlg.cy = 300 --240

--	InitRet = self~Create(dlg.x, dlg.x, dlg.cx, dlg.cy,,
	InitRet = self~CreateCenter( dlg.cx, dlg.cy,,
								"Display Directory",,
								"VISIBLE NOTMODAL NOMENU",, "ARIAL", 8 )

	self~ConnectComboBoxNotify(dlg.idDirectory, "SELCHANGE", "InitKey")
	self~ConnectComboBoxNotify(dlg.idKey, "SELCHANGE", "Show")

	return InitRet


::METHOD DefineDialog

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	forward class(super) continue

	self~AddText(10, 10,,, "Select from directory")
	self~AddGrayRect(0, 23, dlg.cx, 1)
	self~AddComboBox(dlg.idDirectory, "Directory", 5, 32, 375, 120, "LIST SORT VSCROLL")
	self~AddComboBox(dlg.idKey, "Key", 5, 48, 375, 120, "LIST SORT VSCROLL")
	self~AddListControl(dlg.idResult,, 5, 64, 375, dlg.cy-64-28, "EDIT ASCENDING REPORT HSCROLL VSCROLL")
	self~AddButton(2, 320, 280, 45, 12, "Cancel")


::METHOD InitDialog

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	InitDlgRet = self~InitDialog:super

	hComboBox = self~GetComboBox(dlg.idDirectory)
	if hComboBox \= .nil then do
		hComboBox~add("AlarmManager.Mobile")
		hComboBox~add("AlarmManager.Alarms")
		hComboBox~add("AlarmManager.Messages")
		hComboBox~add("AlarmManager.Policies")
		hComboBox~add("Contacts.Users")
		hComboBox~add("Contacts.Groups")
		hComboBox~add("ControlCenter.Config")
		hComboBox~add("ControlCenter.HMCs")
		hComboBox~add("ControlCenter.Threads")
		hComboBox~SelectIndex(1)
		self~InitKey
		end

	hList = self~GetListControl(dlg.idResult)
	hList~InsertColumn(0, "Variable Name", 85)
	hList~InsertColumn(1, "L'", 0)
	hList~InsertColumn(2, "hex", 0)
	hList~InsertColumn(3, "Value", 160)
	hList~InsertColumn(4, "L'", 0)
	hList~InsertColumn(5, "hex", 0)

	self~enableItem(dlg.idCancel)
	self~enableItem(dlg.idShow)
	self~enableItem(dlg.idDirectory)
	self~enableItem(dlg.idKey)


::METHOD OK

	self~OK:super()
	self~finished = 0
	self~Show

	return self~finished


::METHOD InitKey
	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	Dir = self~GetComboBox(dlg.idDirectory)~title
	hComboBox = self~GetComboBox(dlg.idKey)

	hList = self~GetListControl(dlg.idResult)
	hList~DeleteAll

	self~disableItem(dlg.idDirectory)
	hComboBox~DeleteAll

	if .LOCAL[Dir] \= .NIL then do
		do Key over .LOCAL[Dir]
			hComboBox~add(Key)
			end
		hComboBox~SelectIndex(1)
		end

	self~enableItem(dlg.idDirectory)


::METHOD Show

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	self~disableItem(dlg.idCancel)
	self~disableItem(dlg.idShow)
	self~disableItem(dlg.idDirectory)
	self~disableItem(dlg.idKey)

	self~CursorShape = self~Cursor_Wait
	parse value self~CursorPos with curx cury
	self~SetCursorPos(curx+1, cury+1)

	Dir = self~GetComboBox(dlg.idDirectory)~title
	Key = self~GetComboBox(dlg.idKey)~title

	hList = self~GetListControl(dlg.idResult)
	hList~DeleteAll
	if .LOCAL[Dir][Key] \= .NIL then do
		if .LOCAL[Dir][Key]~DefaultName = "a Directory" then do VarName over .LOCAL[Dir][Key]
			VarValue = .LOCAL[Dir][Key][VarName]
			if VarName~HasMethod('length') then lVarName = VarName~length
													 else lVarName = "n/a"
			if VarName~HasMethod('c2x') then c2xVarName = VarName~c2x
												 else c2xVarName = "n/a"
			if VarValue~HasMethod('length') then lVarValue = VarValue~length
													  else lVarValue = "n/a"
			if VarValue~HasMethod('c2x') then c2xVarValue = VarValue~c2x
												  else c2xVarValue = "n/a"
			hList~AddRow(, 0, VarName, lVarName, c2xVarName, VarValue, lVarValue, c2xVarValue)
			end
		else do Key over .LOCAL[Dir]
			VarName = Key
			VarValue = .LOCAL[Dir][Key]
			if VarName~HasMethod('length') then lVarName = VarName~length
													 else lVarName = "n/a"
			if VarName~HasMethod('c2x') then c2xVarName = VarName~c2x
												 else c2xVarName = "n/a"
			if VarValue~HasMethod('length') then lVarValue = VarValue~length
													  else lVarValue = "n/a"
			if VarValue~HasMethod('c2x') then c2xVarValue = VarValue~c2x
												  else c2xVarValue = "n/a"
			hList~AddRow(, 0, VarName, lVarName, c2xVarName, VarValue, lVarValue, c2xVarValue)
			end
		end

	self~RestoreCursorShape(self~CursorShape)
	parse value self~CursorPos with curx cury
	self~SetCursorPos(curx-1, cury-1)

	self~enableItem(dlg.idCancel)
	self~enableItem(dlg.idShow)
	self~enableItem(dlg.idDirectory)
	self~enableItem(dlg.idKey)



::CLASS MyGSM SUBCLASS GSM
::METHOD DefaultName ATTRIBUTE
::METHOD MobileIsAvailable ATTRIBUTE
::METHOD Init

	expose GLB.
	self~DefaultName = 'The MyGSM class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)

	self~MobileIsAvailable = .FALSE
	
	self~init:super


::METHOD Initialize

	expose GLB.
	RC = trace(GLB.TraceOpt)

	if \self~MobileIsAvailable then return -1

	hParent = .LOCAL["ControlCenter.Config"]["MainDialog"]
	Mobile = .LOCAL["ControlCenter.Config"]["Mobile"]
	
	if self~PortHandle <= 0 then do
		if self~Open(self~PortName) then do
			.message~new(.LOCAL["ControlCenter.Config"]["MainDialog"],,
							 "SetDTR",,
							 "Individual", 1)~~send
			if self~Setup(Mobile["!INITSTRING"]) then do
   			PIN = self~QueryPIN
   			select 
   				when PIN = "READY" then nop
   				when PIN = "SIM PIN" then do
	   				if Mobile["!PIN1"] \= "" then do
   						self~EnterPIN(Mobile["!PIN1"])
   						end
   					end
   				otherwise
					hParent~WriteToLog("ME is waiting for" PIN)
   				end
				hParent~WriteToLog("SIM PIN authentication status is" self~QueryPIN)

				self~SetMessageFormat("PDU")
				self~SetMessageService(1)
				end
			else do
				-- Setup failed
				hParent~WriteToLog("Setup failed for port" self~PortName)
				end
			end
		else do
			--	Open failed for Port
			hParent~WriteToLog("Open failed for port" self~PortName)
			end
		end

	return self~PortHandle


::METHOD Terminate

	expose GLB.
	RC = trace(GLB.TraceOpt)

	.message~new(.LOCAL["ControlCenter.Config"]["MainDialog"],,
					 "SetDTR",,
					 "Individual", 0)~~send

	return self~Terminate:super()


::CLASS YesNoCancel SUBCLASS UserDialog INHERIT AdvancedControls MessageExtensions VirtualKeyCodes
::METHOD DefaultName ATTRIBUTE

::METHOD Init

	expose GLB. dlg.

	self~defaultname = 'The YesNoCancel class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~DefaultName, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)
	
	use arg dlg.Text
	
	self~init:super()

	dlg.idYes = 11
	dlg.idCancel = 12
	dlg.idNo = 13

	dlg.cx = 240
	dlg.cy = 80

	InitRet = self~CreateCenter( dlg.cx, dlg.cy,,
								"AOM Remote Services, Control Center",,
								"VISIBLE NOTMODAL NOMENU",, "ARIAL", 8 )

	return InitRet


::METHOD DefineDialog

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	forward class(super) continue

	self~AddText(10, 30, dlg.cx-10, dlg.cy-10, dlg.Text, "CENTER")
	self~AddButton(dlg.idYes, 		((dlg.cx-20)/4)*1-20, dlg.cy-20, 40, 12, "Yes", 	"YesNoCancel", "DEFAULT")
	self~AddButton(dlg.idNo, 		((dlg.cx-20)/4)*2-20, dlg.cy-20, 40, 12, "No", 		"YesNoCancel")
	self~AddButton(dlg.idCancel, 	((dlg.cx-20)/4)*3-20, dlg.cy-20, 40, 12, "Cancel", "YesNoCancel")


::METHOD YesNoCancel

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg id

	select
		when id = dlg.idYes 		then .LOCAL["ControlCenter.Config"]["SaveChangedConfigFile"] = "YES"
		when id = dlg.idNo 		then .LOCAL["ControlCenter.Config"]["SaveChangedConfigFile"] = "NO"
		when id = dlg.idCancel 	then .LOCAL["ControlCenter.Config"]["SaveChangedConfigFile"] = ""
		otherwise
		end

	self~OK:super()
	self~finished = 1

	return self~finished


::CLASS RightClickMenu SUBCLASS UserDialog INHERIT AdvancedControls MessageExtensions VirtualKeyCodes
::METHOD DefaultName ATTRIBUTE

::METHOD Init

	expose GLB. dlg.

	self~defaultname = 'The RightClickMenu class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~DefaultName, 'TraceOption') with RC TraceOption
	if RC = 0 then GLB.TraceOpt = TraceOption
	RC = trace(GLB.TraceOpt)
	
	use arg dlg.Text
	
	self~init:super()

	dlg.idYes = 11
	dlg.idCancel = 12
	dlg.idNo = 13

	dlg.cx = 240
	dlg.cy = 80

	InitRet = self~CreateCenter( dlg.cx, dlg.cy,,
								"AOM Remote Services, Control Center",,
								"VISIBLE NOTMODAL NOMENU",, "ARIAL", 8 )

	return InitRet


::METHOD DefineDialog

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	forward class(super) continue

	self~AddText(10, 30, dlg.cx-10, dlg.cy-10, dlg.Text, "CENTER")
	self~AddButton(dlg.idYes, 		((dlg.cx-20)/4)*1-20, dlg.cy-20, 40, 12, "Yes", 	"YesNoCancel", "DEFAULT")
	self~AddButton(dlg.idNo, 		((dlg.cx-20)/4)*2-20, dlg.cy-20, 40, 12, "No", 		"YesNoCancel")
	self~AddButton(dlg.idCancel, 	((dlg.cx-20)/4)*3-20, dlg.cy-20, 40, 12, "Cancel", "YesNoCancel")


::METHOD YesNoCancel

	expose GLB. dlg.
	RC = trace(GLB.TraceOpt)

	use arg id

	select
		when id = dlg.idYes 		then .LOCAL["ControlCenter.Config"]["SaveChangedConfigFile"] = "YES"
		when id = dlg.idNo 		then .LOCAL["ControlCenter.Config"]["SaveChangedConfigFile"] = "NO"
		when id = dlg.idCancel 	then .LOCAL["ControlCenter.Config"]["SaveChangedConfigFile"] = ""
		otherwise
		end

	self~OK:super()
	self~finished = 1

	return self~finished















/* sample code .....

aDialog = .MyDialog~new
msg = .Message~new(aDialog, 'Remind')
a = .Alarm~new('17:30:00', msg)

::class MyDialog subclass UserDialog
...

::method Remind
  self~SetStaticText(102, "Don't forget to go home!")
  self~ToTheTop


*/