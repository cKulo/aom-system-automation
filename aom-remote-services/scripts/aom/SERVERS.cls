/*--------------------------------------------------------------------------*/
/*                                                                          */
/*  NetCentric Computing with Object Rexx                                   */
/*  Programming Example                                                     */
/*                                                                          */
/*    IBM Corporation 1998                                                  */
/*                                                                          */
/*  Servers.cls  -  Base Class for TCP/IP Socket Servers                    */
/*                                                                          */
/*  History:                                                                */
/*    06/30/97  added client alias option for multiple clients per host     */
/*                                                                          */
/*--------------------------------------------------------------------------*/
                                       
::REQUIRES "sockets.cls"               /* Load the sockets framework        */   
::REQUIRES "aomrs.cls"               /* Load the sockets framework        */   



::CLASS tcpServer PUBLIC

::METHOD defaultname		ATTRIBUTE

::METHOD init                          /* Get sockets and binds port        */ 
	expose GLB. sSocket port

	self~defaultname = 'The tcpServer class'

	GLB.TraceOpt = 'o'
	parse value GetRunTimeOptions(self~defaultname, 'TraceOption') with RC TraceOption
	if RC = 0 then do
		GLB.TraceOpt = TraceOption
		RC = trace(GLB.TraceOpt)
		end

	use arg port                         /* Server port is parameter          */                          

	say "*** tcpServer starting"
	sSocket = .tcpSocket~new             /* Get a stream socket               */
  

::METHOD StartAccepting                 /* Accept and service clients        */ 
	expose GLB. sSocket port
	RC = trace(GLB.TraceOpt)

	if sSocket~Bind(port) < 0 then do    /* Bind server socket to known port  */
		say "Bind of port" port "to" sSocket "failed!"
		say "Server could not be started!"
		return -999                       /* Terminate server process          */
		end

	say "*** tcpServer at "sSocket~LocalHost":"sSocket~LocalPort "started on" sSocket
	say "    Enter 'Ctrl-c' to shut down server"
         
	sSocket~listen(10)                   /* Listen to queue of max 10 entries */
	signal on syntax name Attention        /* Intercept ctrl-c                  */

	do forever                           /* Start service until 'shutdown'    */   
		say "*** Server is waiting to accept clients"
                                        /* Accept client request, get socket */             
		cSocket = sSocket~accept          /* this is blocking until a client   */
                                        /* connects / server socket goes down*/ 
		if cSocket = -1 then leave        /* request queue still active?       */ 

		say " ** Accepting client,  Local Host" cSocket~LocalHost" ("HostByAddr(cSocket~LocalHost)") port "cSocket~LocalPort" on" cSocket

		self~NewClient(cSocket)           /* New client, must be non-blocking! */
		say " ** Accepted client,  Remote Host" cSocket~RemoteHost" ("HostByAddr(cSocket~RemoteHost)") port "cSocket~RemotePort" on" cSocket
		end
	return
	
Attention:                                
	say 'Server terminating on request...'
	return                               /* return upon 'Ctrl-c' or Close     */


::METHOD Close UNGUARDED                /* Close server request queue        */ 
	expose sSocket

	sSocket~shutdown                     /* Shutdown the server socket        */ 


::METHOD Shutdown UNGUARDED             /* Shutdown the server               */ 
	expose sSocket
          
	say "*** tcpServer shutdown"
	sSocket~Close                        /* Close the server socket           */


::METHOD NewClient UNGUARDED            /* Process client request on socket  */    
	use arg cSocket            

	cSocket~SendData(cSocket~ReceiveData)/* Reflect packet back to client     */   
	cSocket~Close                        /* Close client's socket             */  

-- NOTE: nothing must be returned otherwise accepting new clients would
--       be blocked!


::METHOD RemoveClient UNGUARDED        /* Remove a client connection        */    
	use arg cSocket, Name                                                       
                    
	cSocket~Close                        /* Close client's socket             */  
	say " ** Removed client:" Name                                              
                                                                              