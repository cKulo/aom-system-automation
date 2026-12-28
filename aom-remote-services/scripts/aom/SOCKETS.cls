/*--------------------------------------------------------------------------*/
/*                                                                          */
/*  NetCentric Computing with Object Rexx                                   */
/*  Programming Example                                                     */
/*                                                                          */
/*    IBM Corporation 1998                                                  */
/*                                                                          */
/*  Sockets.cls  -  Classes for using TCP Sockets                           */
/*                                                                          */
/*    Requirements:                                                         */
/*       RxSock library (Rexx interface to TCP Sockets library)             */
/*                                                                          */
/*--------------------------------------------------------------------------*/

if RxFuncQuery("SockLoadFuncs") then do
	rc = RxFuncAdd("SockLoadFuncs", "rxsock", "SockLoadFuncs")
	rc = "SockLoadFuncs"()
	end


::REQUIRES "aomrs.cls"               /* Load the sockets framework        */   

::ROUTINE HostByAddr PUBLIC

	use arg DotAddr
	
	rc = SockGetHostByAddr(DotAddr, "Host.!")
	if rc = 0 then Host.!name = "*Unknown*"
	
	return Host.!name                   


/*--------------------------------------------------------------------------*/
/* tcpSocket Class definition                                               */
/*--------------------------------------------------------------------------*/
::CLASS tcpSocket PUBLIC
::METHOD defaultname		ATTRIBUTE
::METHOD LocalHost		ATTRIBUTE
::METHOD LocalPort		ATTRIBUTE
::METHOD RemoteHost		ATTRIBUTE
::METHOD RemotePort		ATTRIBUTE
::METHOD RemoteData		ATTRIBUTE

/*--------------------------------------------------------------------------*/
::METHOD init
	expose GLB.

	self~defaultname = 'The tcpSocket class'

	GLB.DumpData = 0
	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
	if RC = 0 then do
		GLB.TraceOpt = TraceOption
		RC = trace(GLB.TraceOpt)
		end

	self~RemoteData = "?"
	GLB.notClosed = 1
	if arg() = 1 then do                   /* Socket exists; accept descriptor  */
		GLB.SockDesc = arg(1)               /* Simply reuse this socket          */
		rc = SockGetSockName(GLB.SockDesc, "GLB.Local.!")
		rc = SockGetPeerName(GLB.SockDesc, "GLB.Remote.!")
		self~LocalHost = GLB.Local.!addr
		self~LocalPort = GLB.Local.!port
		self~RemoteHost = GLB.Remote.!addr
		self~RemotePort = GLB.Remote.!port
--		say "  (init)      Local:" GLB.Local.!addr":"GLB.Local.!port,
--	               "  Remote:" GLB.Remote.!addr":"GLB.Remote.!port
		end
	else do
		return self~socket
		end

/*--------------------------------------------------------------------------*/
::METHOD debug
	expose GLB.
	RC = trace(GLB.TraceOpt)
	
	use arg level
	GLB.DumpData = level

/*--------------------------------------------------------------------------*/
::METHOD socket
	expose GLB.
	RC = trace(GLB.TraceOpt)

	domain = "AF_INET"                /* "AF_INET" is default domain       */
	type = "SOCK_STREAM"              /* "SOCK_STREAM" is default type     */
	protocol = 0				          /* use the default protocol          */

	GLB.notClosed = 1

	-- Create a specific socket          
	GLB.SockDesc = SockSocket(domain, type, protocol)
	if GLB.SockDesc = -1 then do
		-- Failed to create socket           */
		SockPSock_Errno("SockSocket" errno)
		return -1
		end 
	else do
		-- Socket successfully created
		self~SetOption("SO_DEBUG", 1)
		return 0
		end

/*--------------------------------------------------------------------------*/
::METHOD SetOption
	expose GLB.
	RC = trace(GLB.TraceOpt)
	
	use arg  optName, optVal
   rc = SockSetSockOpt(GLB.SockDesc, "SOL_SOCKET",  optName, optVal)


/*--------------------------------------------------------------------------*/
::METHOD string
	expose GLB.
	RC = trace(GLB.TraceOpt)

	return "tcpSocket" GLB.SockDesc        /* Return the default string         */

/*--------------------------------------------------------------------------*/
::METHOD accept                        /* Accept client request             */
	expose GLB.
	RC = trace(GLB.TraceOpt)

	connection = SockAccept(GLB.SockDesc, "GLB.Remote.!")  /* ... this is a blocking call!      */
	if connection = -1 then do
		if errno \= 'ECONNABORTED' then SockPSock_Errno("SockAccept" errno)
		return -1
		end
	rc = SockGetSockName(GLB.SockDesc, "GLB.Local.!")
	self~LocalHost = GLB.Local.!addr
	self~LocalPort = GLB.Local.!port
--	say "  (accept)    Local:" GLB.Local.!addr":"GLB.Local.!port,
--	               "  Remote:" GLB.Remote.!addr":"GLB.Remote.!port

	return .tcpSocket~new(connection)    /* Return a new client socket        */ 

/*--------------------------------------------------------------------------*/
::METHOD bind                          /* Bind local name (port) to socket  */
	expose GLB.
	RC = trace(GLB.TraceOpt)

	use arg port

	server.!family = "AF_INET"           /* Default domain                    */ 
	server.!port = port                  /* Local name (port)                 */ 
	server.!addr = "INADDR_ANY"          /* Accept any client address         */

	rc = SockBind(GLB.SockDesc, "server.!")
	if rc = -1 then do
		SockPSock_Errno("SockBind" errno)
		return -1
		end
	rc = SockGetSockName(GLB.SockDesc, "GLB.Local.!")
	self~LocalHost = GLB.Local.!addr
	self~LocalPort = GLB.Local.!port
	return 0

/*--------------------------------------------------------------------------*/
::METHOD connect                       /* Connect client socket to server   */
	expose GLB.
	RC = trace(GLB.TraceOpt)

	use arg port, addr

	server.!family = "AF_INET"           /* Use default server domain         */ 
	server.!port = port                  /* at wellknown port                 */                     
	server.!addr = addr                  /* with IP address                   */

	rc = SockConnect(GLB.SockDesc, "server.!")
	if rc = -1 then do
		SockPSock_Errno("SockConnect" errno)
		return -1
		end
	rc = SockGetSockName(GLB.SockDesc, "GLB.Local.!")
	self~LocalHost = GLB.Local.!addr
	self~LocalPort = GLB.Local.!port
	rc = SockGetPeerName(GLB.SockDesc, "GLB.Remote.!")
	self~RemoteHost = GLB.Remote.!addr
	self~RemotePort = GLB.Remote.!port
--	say "  (connect)   Local:" GLB.Local.!addr":"GLB.Local.!port,
--	               "  Remote:" GLB.Remote.!addr":"GLB.Remote.!port
	return 0

/*--------------------------------------------------------------------------*/
::METHOD listen                        /* Listen to client's conn. request  */
	expose GLB.
	RC = trace(GLB.TraceOpt)

	use arg backlog                      

  rc = SockListen(GLB.SockDesc, backlog)
  if rc = -1 then do
    SockPSock_Errno("SockListen" errno)
    return -1
  end
  return 0
                     
/*--------------------------------------------------------------------------*/
::METHOD DotAddress                    /* Get dotaddr. of system on socket  */
	expose GLB.
	RC = trace(GLB.TraceOpt)

  rc = SockGetPeerName(GLB.SockDesc, "Addr.!")
  if rc = -1 then return -1
  return Addr.!addr

/*--------------------------------------------------------------------------*/
::METHOD HostName                      /* Get hostname of system on socket  */ 
	expose GLB.
	RC = trace(GLB.TraceOpt)

  DotAddr = self~DotAddress            /* Retrieve dot-address of host      */ 
  if DotAddr = -1 then  
    return -1                          /* No host available, socket invalid */ 
  else do                              /* Retrieve host name from address   */
    rc = SockGetHostByAddr(DotAddr, "Host.!")
    if rc = 0 then                      
      return "*Unknown*"               /* Host name not available           */
    else 
      return Host.!name                /* Return the host name              */
  end

/*--------------------------------------------------------------------------*/
::METHOD SendData UNGUARDED            /* Send data over socket             */ 
	expose GLB.
	RC = trace(GLB.TraceOpt)

	use arg data
	
	if GLB.DumpData > 0 then self~DumpData('<<<'self, data)
	return SockSend(GLB.SockDesc, data)

--	Alternative solution to transmit large amount od data   (with header)  */
--	esc = x2c('00')                      /* use null for separator            */ 
--	header = 'size='data~length          /* store length in header            */
--	data = header || esc || data         /* prefix data by header             */
--	do while data \= ''
--		parse var data packet 2000 data    /* 2000 bytes per packet             */
--		rc = SockSend(GLB.SockDesc, packet)  /* send the packet                   */
--		end
--	return 0                                                                  */


::METHOD DumpData

	expose GLB.
	use arg  prefix, data
	
	pblank = ' '~copies(prefix~length)
	x = data~c2x
	x1 = ''
	x2 = ''
	do xi = 1 to x~length by 2
		x1 = x1 || x~substr(xi,1)
		x2 = x2 || x~substr(xi+1,1)
		end
	s = 1
	l = 132

	do until s > data~length
	   if s + l > data~length then l = data~length - s + 1
		say prefix data~substr(s, l)~translate(copies('_', 32) || xrange('20'x, 'ff'x))
		if s = 1 then do
			prefix = '(cont.)'~right(prefix~length)
			end
		say pblank x1~substr(s, l)
		say pblank x2~substr(s, l)
		if self~RemoteData <> 'ASCII' then do
			say pblank e2a(data~substr(s, l))~translate(copies('_', 32) || xrange('20'x, 'ff'x))
			end
		say ' '
		s = s + l
		end
	
	

/*--------------------------------------------------------------------------*/
::METHOD ReceiveData UNGUARDED         /* Receive data from socket          */  
	expose GLB.
	RC = trace(GLB.TraceOpt)
  
	rc = SockRecv(GLB.SockDesc, "packet", 32767)
	if rc > 0 then do
		if GLB.DumpData > 0 then self~DumpData('>>>'self, packet)
		return packet                      /* Return the received packet of data*/ 
		end
	else do
		self~DumpData('>>>'self, 'error on socket receive, rc='RC)
		self~shutdown                      /* Shutdown communication on socket  */ 
		self~close                         /* and close it                      */
		end
	return rc

  /* Alternative solution to transmit large amount od data (with header)    */
/*esc = x2c('00')                      /* use null for separator            */ 
  rc = SockRecv(GLB.SockDesc, "data", 2000)/* receive first packet            */
  parse var data 'size='size (esc) data/* parse the header                  */
  do while data~length < size
    rc = SockRecv(GLB.SockDesc, "packet", 2000)/* receive next packet         */
    data = data || packet              /* append packet to data             */
  end
  return data                                                               */


/*--------------------------------------------------------------------------*/
::METHOD sendFile UNGUARDED            /* send the content of a file        */
	expose GLB.
	RC = trace(GLB.TraceOpt)

  use arg file
      
  stream = .stream~new(file)           /* create a stream object for file   */
                                       /* does file exist?                  */ 
  if stream~query("EXISTS") = "" then do
    say "The file '"file"' does not exist" 
    header = 'size='0'00'x             /* generate a dummy header           */
    rc = SockSend(GLB.SockDesc, header)  /* send a dummy packet               */
  end
  else do
    stream~open('READ')                /* open the file in read mode        */ 
    size = stream~chars                /* get the size of the file          */
    header = 'size='size'00'x          /* store length in header            */
                                       /* determin the size to be read      */ 
    gsize = size~min(2000 - header~length)
                                       /* generate the first packet         */  
    packet = header || stream~charin(, gsize)
    rc = SockSend(GLB.SockDesc, packet)  /* send the packet                   */
    size = size - gsize                /* calculate the remaining size      */ 

    do while size>0 & rc>0             /* read and send the remaining data  */
      gsize = size~min(2000)           /* determin the size to be read      */
      packet = stream~charin(, gsize)  /* read the next packet from file    */
      rc = SockSend(GLB.SockDesc, packet)/* send the packet                   */
      size = size - gsize              /* calculate the remaining size      */
    end
    stream~close                       /* close the file                    */
  end 
  return rc

/*--------------------------------------------------------------------------*/
::METHOD receiveFile UNGUARDED         /* receive the content of a file     */
	expose GLB.
	RC = trace(GLB.TraceOpt)
  
  if arg() = 0 then do                 /* receive as transient data         */
    size = fileHeader(GLB.SockDesc)      /* receive file header               */  
    if size <= 0 then do
      rc = size
      size = 0
    end
    data = ''                          /* start with empty data buffer      */
    if size > 0 then do
      do while data~length < size      /* receive 'size' bytes of data      */
        rc = SockRecv(GLB.SockDesc, "packet", (size-data~length)~min(2000) )
        if rc <= 0 then signal problem  
        data = data || packet          /* append packet to data             */
      end
    end 
    return data                        /* return the received file content  */                 
  end
  else do                              /* receive as persistent data (file) */
    length = 0                         /* open file                         */  
    stream = .stream~new(arg(1))~~open('WRITE REPLACE')
    if arg() = 1 | arg() > 1 & arg(2) \= 'NOHEADER' then do                
      size = fileHeader(GLB.SockDesc)    /* receive file header               */
      if size <= 0 then do             
        rc = size
        size = 0
      end
      do while length < size           /* receive 'size' bytes of data      */
        rc = SockRecv(GLB.SockDesc, "packet", (size-length)~min(2000))
        if rc <= 0 then leave 
        stream~charout(packet)         /* and write received packet to file */ 
        length = length + packet~length
      end 
    end 
    else do forever                    /* stream w/o header, NOHEADER opt.  */
      rc = SockRecv(GLB.SockDesc, "packet", 2000)
      if rc <= 0 | packet = '' then leave 
      stream~charout(packet)           /* and write received packet to file */ 
      length = length + packet~length
    end 
    state = stream~state               /* check the stream state            */
    stream~close                       /* now close the file                */
    if state \= 'READY' then return -1 /* return with stream problems       */
    if rc >= 0 then return length      /* if ok, return number of bytes rec */ 
  end 

problem:
  self~shutdown                        /* Shutdown communication on socket  */ 
  self~close                           /* and close it                      */
  return rc                            /* return bad (negative) code        */

/*--------------------------------------------------------------------------*/
::METHOD Shutdown UNGUARDED            /* Shutdown communication on socket  */ 
	expose GLB.
	RC = trace(GLB.TraceOpt)

  use arg mode

  if arg() = 0 then mode = 2           /* default: shutdown for read/write  */ 

  if GLB.notClosed then do 
    rc = SockShutDown(GLB.SockDesc, mode)
    if rc \= 0 then do
      SockPSock_Errno("SockShutDown" errno)
      return rc
    end
    if value('tcpDebug',, 'ENVIRONMENT')~translate = 'YES' then
      say self~string "shutdown"
  end
  return 0

/*--------------------------------------------------------------------------*/
::METHOD Close UNGUARDED               /* Recycle the socket resource       */   
	expose GLB.
	RC = trace(GLB.TraceOpt)
  
  if GLB.notClosed then do 
    GLB.notClosed = 0                      /* Set its status closed             */ 
    rc = SockSoClose(GLB.SockDesc)
    if rc = -1 then do                 /* Problem with closing socket       */
      SockPSock_Errno("SockSoClose" errno) 
      return -1
    end
    if value('tcpDebug',, 'ENVIRONMENT')~translate = 'YES' then
      say self~string "closed"
  end
  return 0

/*--------------------------------------------------------------------------*/
::METHOD StillOpen UNGUARDED           /* Provide status information        */
	expose GLB.
	RC = trace(GLB.TraceOpt)

  return GLB.notClosed

/*--------------------------------------------------------------------------*/
::METHOD uninit                        /* Just in case we forgot the Close  */  
	expose GLB.
	RC = trace(GLB.TraceOpt)

  if GLB.notClosed then self~Close

/*--------------------------------------------------------------------------*/
::ROUTINE fileHeader                   /* Read the file header              */  
  use arg GLB.SockDesc
                                       /* peek for the header               */
  rc = SockRecv(GLB.SockDesc, "data", 20, 'MSG_PEEK')
  if rc <= 0 then signal problem  
  parse var data 'size=' size '00'x .  /* parse the header                  */
                                       /* discard the header                */
  rc = SockRecv(GLB.SockDesc, "data", data~pos('00'x))
  if rc > 0 then
    return size

problem: 
  return rc


/*--------------------------------------------------------------------------*/
/* tcpHost Class definition                                                 */
/*                                                                          */
/*   tcpHost objects are used to test a supplied hostname. If the host is   */
/*   found, information about it is available via various methods.          */
/*                                                                          */
/*--------------------------------------------------------------------------*/
::CLASS tcpHost PUBLIC
::METHOD defaultname		ATTRIBUTE

/*--------------------------------------------------------------------------*/
::METHOD init
	expose GLB. name address addressArray aliasArray

	self~defaultname = 'The tcpHost class'

	GLB.TraceOpt = 'o'
--	parse value GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
--	if RC = 0 then do
--		GLB.TraceOpt = TraceOption
		RC = trace(GLB.TraceOpt)
--		end

  use arg hoststring
  
  if arg() = 0 | hoststring = '' then
    hoststring = SockGetHostId()

  if hoststring~left(1)~datatype('N') then
    rc = SockGetHostByAddr(hoststring, "Host.!")
  else
    rc = SockGetHostByName(hoststring, "Host.!")

  if rc = 0 then do
    name = ""
    address = ""
    say "Error" h_errno "accessing host. '"hoststring"' unknown."
    return 
  end 

  name = Host.!name
  address = Host.!addr

  addressArray = .array~new
  do i = 1 to Host.!addr.0
    addressArray[i] = Host.!addr.i
  end
    
  aliasArray = .array~new
  do i = 1 to Host.!alias.0
    aliasArray[i] = Host.!alias.i
  end

/*--------------------------------------------------------------------------*/
::METHOD name
  expose name 
  return name

/*--------------------------------------------------------------------------*/
::METHOD address
  expose address 
  return address

/*--------------------------------------------------------------------------*/
::METHOD addressArray
  expose addressArray
  return addressArray~copy

/*--------------------------------------------------------------------------*/
::METHOD aliasArray
  expose aliasArray
  return aliasArray~copy
