/* Rexx */                                                              00010017
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020017
/*%Copyright All Rights Reserved.  */                                   00030017
/*%Copyright Version 01.23  2006.07.21   10:39:42.203772 */             00031022
/*                                                                      00032017
<help>                                                                  00033017
                                                                        00034017
   AO/Batch from System Automation, by Christian Kulovits               00035017
                                                                        00036017
   Automated Operation from Batch                                       00037017
   AOB is the Batch Interface to AF/Operator.                           00038017
   Enables and processes requests from Batch Jobs.                      00039017
                                                                        00040017
   Available activities                                                 00050017
      START                                                             00060017
      ENABLE                                                            00070017
      DISABLE                                                           00080017
      MANAGE CONNECTION                                                 00090017
      STOP                                                              00100017
                                                                        00110017
                                                                        00120017
                                                                        00130017
   Use "AO/Batch from System Automation" to issue automation            00140017
   requests to System Automation from Batch Jobs.                       00150017
   AO/Batch uses the External CICS interface available with             00160017
   CICS/ESA 4.1 to issue CICS CEMT and CEDA commands from Batch         00170017
   jobs.                                                                00180017
                                                                        00190017
   Return codes may be set when a command can not be processed so       00200017
   subsequent job steps can automatically be bypassed.                  00210017
                                                                        00220017
                                                                        00230017
   Valid Parameter                                                      00240017
                                                                        00250017
      LOGO     Display copyright information                            00260017
      NOLOGO   Suppress copyright information                           00260117
      TRACE    Write RXDPL trace information                            00260217
      NOTRACE  Do not write any RXDPL trace information                 00260317
      DEBUG    Write REXX trace information                             00260417
      NODEBUG  Do not write any REXX trace information                  00260517
      ?        Display detailed information and terminate               00260617
                                                                        00260717
                                                                        00260817
   Valid Commands                                                       00260917
                                                                        00261017
      Pass any command for processing to file SYSIN.  You can           00262017
      enter one ore more commands. Data from column 73 to column        00263017
      80 is ignored.                                                    00264017
                                                                        00265017
      When it is necessary to continue to the next line, use a          00266017
      plus (+) or minus sign (-) as the last character of the           00267017
      line you wish to continue.  A plus sign causes leading            00268017
      delimiters to be removed from the continuation line.              00269017
                                                                        00270017
      To include a comment, start a line with *. Blank lines are        00280017
      ignored.                                                          00290017
                                                                        00300017
                                                                        00310017
      + APPLID                                                          00320017
      + CEDA                                                            00330017
      + CEMT                                                            00340017
      + CMD                                                             00350017
      + DO ... END                                                      00360017
      + DOM                                                             00370017
      + EXCI                                                            00380017
      + EXIT                                                            00390017
      + HELP or ?                                                       00400017
      + IF ... THEN ... ELSE                                            00410017
      + MAIL                                                            00420017
      + NOP                                                             00430017
      + RSM                                                             00440017
      + RESETRC                                                         00450017
      + SET                                                             00460017
      + SMS                                                             00470017
      + TSO                                                             00480017
      + WTO                                                             00490017
      + WTOR                                                            00500017
                                                                        00510017
                                                                        00520017
    Return Codes                                                        00530017
                                                                        00540017
       0     Ok                                                         00550017
                                                                        00560017
       4     + One ore more commands were not processed, because the    00561017
               CICS System was not up and running, or EXCI connection   00562017
               was currently not available.                             00563017
             + A WTOR timed out and the default Reply was returned.     00564017
                                                                        00565017
       8     + A command was not successfully executed.                 00566017
             + No response received from the server program.            00567017
             + An invalid option was specified                          00568017
             + A security violation has occured                         00569017
                                                                        00570017
      12     + A CEDA or CEMT command failed in the translation         00580017
               stage and will not continue to execution.                00590017
             + An invalid command was found on input.                   00600017
             + No command to process found on input.                    00610017
             + No CICS applid was specified.                            00620017
             + Command syntax error.                                    00630017
                                                                        00640017
      16     + An error during EXCI processing has occured.             00650017
             + A REXX execution error has occured.                      00660017
                                                                        00670017
      20     + Environment error, TSO/E environment is required         00680017
               to run AO/Batch from System Automation.                  00690017
                                                                        00700017
                                                                        00710017
                                                                        00720017
    APPLID Command                                                      00730017
                                                                        00740017
      Use the APPLID command to preset the CICS Application ID.         00750017
      The specified Id is translated using information read from        00760017
      SYSPARM file if a match is found. Use this function to use        00770017
      short form Application IDs. (See SYSPARM description below)       00780017
      A connection to the specified CICS is done via the EXCI           00790017
      interface and the return code is set to 4 if the CICS is          00800017
      not running or the EXCI connection fails. If the EXCI             00810017
      connection was successful, an internal SET HOSTNAME=sysname       00820017
      command is performed. This will route all following               00830017
      commands to the System Automation Function running on this        00840017
      host.                                                             00850017
                                                                        00860017
      Syntax:                                                           00870017
                                                                        00880017
      >>--- APPLID --- cics-applid ---------------------------><        00890017
                                                                        00900017
                                                                        00910017
                                                                        00920017
    CEDA Command                                                        00930017
                                                                        00940017
      Use the CEDA command to define resources to your CICS             00941017
      system while the system is running. With CEDA, you can            00942017
      update both the CICS system definition (CSD) file and the         00943017
      running CICS system.                                              00944017
                                                                        00945017
      Syntax:                                                           00946017
                                                                        00947017
      >>---+----------+-- CEDA -- parameters -----------------><        00948017
           +- applid -+                                                 00949017
                                                                        00950017
      applid                                                            00960017
        specifies the CICS Application Identifier for the CICS          00970017
        system to execute the specified CEDA command. You can           00980017
        specify different CICS Applids in one step if appropriate.      00990017
                                                                        01000017
      parameter                                                         01010017
        specifies any valid CEDA parameter.                             01020017
        (see Manual: CICS/ESA V4R1 CICS-Supplied Transactions)          01030017
                                                                        01040017
      NOTE: The CEMT and CEDA Commands use an alternate Syntax          01050017
            and are maintained for compatibility reasons only.          01060017
            You are encouraged to use the EXCI Command instead.         01070017
                                                                        01080017
                                                                        01090017
    CEMT Command                                                        01100017
                                                                        01110017
      Use the CEMT command to invoke all the master terminal            01120017
      functions.  By using this function, you can inquire about         01130017
      and change the values of parameters used by CICS, alter the       01140017
      status of the system resources, terminate tasks, and shut         01150017
      down the CICS system.                                             01160017
                                                                        01170017
                                                                        01180017
      Syntax:                                                           01190017
                                                                        01200017
      >>---+----------+-- CEMT -- parameters -----------------><        01210017
           +- applid -+                                                 01220017
                                                                        01230017
                                                                        01240017
      applid                                                            01250017
        specifies the CICS Application Identifier for the CICS          01260017
        system to execute the specified CEMT command. You can           01270017
        specify different CICS Applids in one step if appropriate.      01280017
                                                                        01290017
      parameter                                                         01300017
        specifies any valid CEMT parameter.                             01310017
        (see Manual: CICS/ESA V4R1 CICS-Supplied Transactions)          01320017
                                                                        01330017
      NOTE: The CEMT and CEDA Commands use an alternate Syntax          01340017
            and are maintained for compatibility reasons only.          01350017
            You are encouraged to use the EXCI Command instead.         01360017
                                                                        01370017
                                                                        01380017
                                                                        01390017
    CMD Command                                                         01400017
                                                                        01410017
      Use the CMD command to issue commands to the operating            01420017
      system and to receive the response if available.                  01430017
                                                                        01440017
      Syntax:                                                           01450017
                                                                        01460017
      >--- CMD --- operating system command ------------------><        01470017
                                                                        01480017
                                                                        01490017
                                                                        01500017
    DO Command                                                          01510017
                                                                        01520017
      Use the DO command to group instructions together and process     01530017
      them conditionaly.                                                01540017
                                                                        01550017
      Syntax:                                                           01560017
                                                                        01570017
      >--- DO ---+-----------------------+------------ END ---><        01580017
                 +  +-- instruction -+   +                              01590017
                 +  v                +   +                              01600017
                 +--+-- instruction -+---+                              01610017
                                                                        01620017
                                                                        01630017
                                                                        01640017
    DOM Command                                                         01650017
                                                                        01660017
      Use the DOM command to delete all operator messages               01670017
      previously issued immediately or after a specified delay          01680017
      time.                                                             01690017
                                                                        01700017
      Syntax:                                                           01710017
                                                                        01720017
                  +-- DELAY( 0 ) ------+                                01730017
      >--- DOM ---+--------------------+-----------------------><       01740017
                  +-- DELAY( delay ) --+                                01750017
                                                                        01760017
                                                                        01770017
      delay                                                             01780017
        specifies the amount of seconds to wait in the range from       01790017
        0 to 1800.                                                      01800017
                                                                        01810017
                                                                        01820017
                                                                        01830017
    EXCI Command                                                        01840017
                                                                        01850017
      Use the EXCI command to invoke CICS transactions through          01860017
      the External CICS Interface.                                      01870017
                                                                        01880017
                                                                        01890017
      Syntax:                                                           01900017
                                                                        01910017
      >>-- EXCI --- 'input' -----+-----------------------------+--->    01920017
                                 +            +- applid -+     +        01930017
                                 +            v          +     +        01940017
                                 +-- APPLID( -+- applid -+- )--+        01950017
                                                                        01960017
                                                                        01970017
      >--------------------------+----------------------+---------><    01980017
                                 +                      +               01990017
                                 +-- OPTION( options )--+               02000017
                                                                        02010017
                                                                        02020017
      input                                                             02030017
        specifies a supported CICS transaction and parameters.          02040017
        The following transactions are valid:                           02050017
            + CEMT                                                      02060017
            + CEDA                                                      02070017
                                                                        02080017
      applid                                                            02090017
        specifies one or more the CICS Application Identifiers          02100017
        to execute the EXCI request.                                    02101017
                                                                        02102017
        NOTE: If applid is specified as an *, the command is routed     02102117
              to all active CICS subsystems in the sysplex.             02102217
                                                                        02102317
      OPTIONS                                                           02102417
        specifies the processing options for the EXCI request.          02102517
                                                                        02102617
        LIST ! NOLIST                                                   02102717
          allows you to control the type of information included        02102817
          in the SYSPRINT data.                                         02102917
                                                                        02103017
          LIST specifies messages are to be listed. LIST is the         02104017
               default.                                                 02105017
                                                                        02106017
          NOLIST specifies no messages are to be listed.                02107017
                                                                        02108017
                                                                        02109017
                                                                        02110017
    EXEC Command                                                        02110117
                                                                        02110217
      Use the EXEC command to invoke automation execs designed          02110317
      to run with AO/Batch from System Automation.                      02110417
                                                                        02110517
                                                                        02110617
      Syntax:                                                           02110717
                                                                        02110817
      >>-- EXEC --- execname ----+----------------------+---------><    02110917
                                 +                      +               02111017
                                 +-- 'parameter list' --+               02111117
                                                                        02111217
                                                                        02111317
                                                                        02111417
      execname                                                          02111517
        name of the automation exec to run. These automation exec       02111617
        needs a special design to get a return code and result back     02111717
        to AO/Batch from System Automation.                             02111817
                                                                        02111917
      parameter list                                                    02112017
        parameter list passed to the automation exec.                   02113017
                                                                        02114017
                                                                        02114117
                                                                        02114217
    EXIT Command                                                        02114317
                                                                        02114417
      Use the EXIT command to terminate unconditionally.                02114517
                                                                        02114617
      Syntax:                                                           02114717
                                                                        02114817
      >>-- EXIT ----------------------------------------------><        02114917
                                                                        02115017
                                                                        02115117
                                                                        02115217
    HELP Command                                                        02115317
                                                                        02115417
      Use the HELP command to get detailed information on AO/Batch      02115517
      from System Automation.                                           02115617
                                                                        02115717
      Syntax:                                                           02115817
                                                                        02115917
      >>--+-- HELP --+----------------------------------------><        02116017
          +-- ? -----+                                                  02116117
                                                                        02116217
                                                                        02116317
                                                                        02116417
    IF Command                                                          02116517
                                                                        02116617
      Use the IF command to process instructions conditionally if       02116717
      a certain specified condition occurs.                             02116817
                                                                        02116917
      Syntax:                                                           02117017
                                                                        02117117
      >>- IF --- expression --- THEN --- instruction ------->           02117217
                                                                        02117317
      >---+--------------------------+------------------------><        02117417
          +-- ELSE --- instruction --+                                  02117517
                                                                        02117617
                                                                        02117717
      expression:                                                       02117817
                                                                        02117917
          >>---+-- LASTCC operator integer --+----><                    02118017
               +-- MAXCC  operator integer --+                          02119017
               +-- REPLY  operator value ----+                          02120017
                                                                        02130017
                                                                        02140017
      LASTCC                                                            02150017
        specifies the return code from the previous function is to      02160017
        be tested according to the values specified for operator        02170017
        and integer.                                                    02180017
                                                                        02190017
      MAXCC                                                             02200017
        specifies the highest return code from any previous             02210017
        function is to be tested according to the values                02220017
        specified for operator and integer.                             02230017
                                                                        02240017
      REPLY                                                             02250017
        specifies the operators reply to a WTOR is to be tested         02260017
        according to the specified value.                               02270017
                                                                        02280017
      operator                                                          02290017
        specifies one of the following operators:                       02300017
                                                                        02310017
        EQ or  =   means equal to                                       02320017
        NE or  \=  means not equal to                                   02330017
        GT or  >   means greater than                                   02340017
        LT or  <   means less than                                      02350017
        GE or  >=  means greater than or equal to                       02360017
        NG or  \>  means not greater than                               02370017
        LE or  <=  means less than or equal to                          02380017
        NL or  \<  means not less than                                  02390017
                                                                        02400017
      integer                                                           02410017
        specifies the numeric constant that the return code is          02420017
        compared to                                                     02430017
                                                                        02440017
      value                                                             02450017
        specifies the value that the operators reply is compared        02460017
        to                                                              02470017
                                                                        02480017
                                                                        02490017
                                                                        02500017
    MAIL Command                                                        02510017
                                                                        02520017
      Use the MAIL command to issue a message to one ore more           02530017
      valid SMTP adressee or to defined nick names.                     02540017
      The MAIL command supports different subcommands, which must       02550017
      start in a new line. The last subcommand must be the mail         02560017
      delimiter, a period on a seperate line. Any line not              02570017
      starting with a valid MAIL subcommand is treated as mail          02580017
      text.                                                             02590017
                                                                        02600017
      Syntax:                                                           02610017
                                                                        02620017
      >--- MAIL ----------------------------------------------><        02630017
                                                                        02640017
           >--- FROM: --- from --------------------><                   02650017
           >--- TO: ----- to ----------------------><                   02660017
           >--- CC: ----- cc ----------------------><                   02670017
           >--- SUBJECT: --- subject --------------><                   02680017
           >--- message ---------------------------><                   02690017
           >--- . ---------------------------------><                   02700017
                                                                        02710017
      from                                                              02720017
        ....                                                            02730017
                                                                        02740017
      to                                                                02750017
        ....                                                            02760017
                                                                        02770017
      cc                                                                02780017
        ....                                                            02781017
                                                                        02782017
      subject                                                           02783017
        ....                                                            02784017
                                                                        02785017
      message                                                           02786017
        ....                                                            02787017
                                                                        02788017
      NOTE: Any occurence of System Symbols, AO System Variables,       02789017
            or AO Global Match Variables in the subject or message      02789117
            body will be substituted by there current value !!          02789217
                                                                        02789317
                                                                        02789417
    NOP Command                                                         02789517
                                                                        02789617
      Use the NOP command as an alternative methods for comments        02789717
      or to seperate WTOs, issue seperate WTOs instead of multiline     02789818
      WTOs.                                                             02789917
                                                                        02790017
      Syntax:                                                           02790117
                                                                        02790217
      >--- NOP -----------------------------------------------><        02790317
                                                                        02790417
                                                                        02790517
                                                                        02790617
    RESETRC Command                                                     02790717
                                                                        02790817
      Use the RESETRC command to reset the LASTCC and MAXCC to 0.       02790917
                                                                        02791017
      Syntax:                                                           02791117
                                                                        02791217
      >--- RESETRC -------------------------------------------><        02791317
                                                                        02791417
                                                                        02791517
                                                                        02791617
    RSM Command                                                         02791717
                                                                        02791817
      Use the RSM command to control RSM managed resources.             02791917
                                                                        02792017
      Syntax:                                                           02792117
                                                                        02792217
      >>-- RSM --- 'command' ---------------------------------->        02792317
                                                                        02792417
                                                                        02792517
      >--+---------------------+------------------------------->        02792617
         +-- TIMEOUT( secs ) --+                                        02792717
                                                                        02792817
                                                                        02792917
      >--+---------------------------------+------------------><        02793017
         +-- PROMPT( wait -+- YES --+- ) --+                            02793117
                           +- NO ---+                                   02793217
                           +- WAIT -+                                   02793317
                                                                        02793417
                                                                        02793517
                                                                        02793617
      command                                                           02793717
        specifies one of the supported RSM commands and parameters.     02793817
        The commands must start with the defined RSM command            02793917
        prefix (e.g.: RCF). Supported RSM commands are:                 02794017
           ACTIVATE                                                     02794117
           CHECK                                                        02794217
           INACTIVATE                                                   02794317
           PREDECESSOR                                                  02794417
           SHOW                                                         02794517
           START                                                        02794617
           STOP                                                         02794717
           STATUS                                                       02794817
           SUCCESSOR                                                    02794917
                                                                        02795017
      secs                                                              02796017
        specifies the amount of time in seconds to wait for             02797017
        completion of the requested command. The default value is       02798017
        the timeout value defined in RSM for the specified              02799017
        resource and the specified activity or 600 secs if no           02800017
        value can be retrieved from RSM.                                02810017
                                                                        02820017
      PROMPT                                                            02830017
        If specified and the requested command has failed, a            02840017
        message is issued to one ore more consoles and an operator      02850017
        reply is requested.                                             02860017
                                                                        02870017
      wait                                                              02880017
        specifies the amount of time in seconds to wait before          02890017
        deleting the operator message. The value can be an              02900017
        integer fromt 5 to 3600. If 0 is specified, no prompting        02910017
        will be done.                                                   02920017
                                                                        02921017
      YES/NO/WAIT                                                       02922017
        Supplies a default reply. This is the reply after the prompt    02923017
        wait time is exceeded.                                          02924017
                                                                        02925017
                                                                        02926017
                                                                        02927017
    SET Command                                                         02928017
                                                                        02929017
      Use the SET command to set a control option to a specified        02930017
      value.                                                            02940017
                                                                        02950017
      Syntax:                                                           02960017
                                                                        02970017
      >--- SET option = newvalue ----------------------------><         02980017
                                                                        02990017
      option                                                            03000017
        supported options and newvalues are:                            03010017
           APPLID         CICSid, or *, the asterisk is replaced        03020017
                          by the CICS identifier of all active          03030017
                          CICS subsystems in the sysplex.               03040017
           HOSTNAME       IP Address for RSM Connection                 03050017
           PORT           Port Number for RSM Connection                03060017
           MAXCC          Highest Condition Code                        03070017
                                                                        03080017
                                                                        03090017
                                                                        03100017
    SMS Command                                                         03110017
                                                                        03120017
      Use the SMS command to issue a message to a mobile device,        03130017
      like a handy or pager.                                            03140017
                                                                        03150017
      Syntax:                                                           03160017
                                                                        03170017
      >--- SMS  number --- 'message' -------------------------><        03180017
                                                                        03190017
      number                                                            03200017
        Specifies the number of mobile device.                          03210017
                                                                        03220017
      message                                                           03230017
        Defines the message text to be send.                            03240017
                                                                        03250017
      NOTE: Any occurence of System Symbols, AO System Variables,       03260017
            or AO Global Match Variables in the message text            03270017
            will be substituted by there current value !!               03280017
                                                                        03290017
                                                                        03300017
    TSO Command                                                         03310017
                                                                        03320017
      Use the TSO command to issue commands and receive the             03330017
      response.                                                         03340017
                                                                        03350017
      Syntax:                                                           03360017
                                                                        03370017
      >--- TSO --- command -----------------------------------><        03380017
                                                                        03390017
                                                                        03400017
                                                                        03410017
    WTO Command                                                         03420017
                                                                        03430017
      Use the WTO command to issue a message to the operator.           03440017
      Multiple continous WTO Statements are issued as one multi         03450017
      line WTO. To issue continous WTOs as single line WTOs use         03460017
      the NOP command between the WTO commands.                         03470017
                                                                        03480017
      Syntax:                                                           03481017
                                                                        03482017
      >--- WTO 'text' ----------------------------------------><        03483017
                                                                        03484017
      text                                                              03485017
        The message text within quotes.                                 03486017
                                                                        03487017
                                                                        03488017
                                                                        03489017
    WTOR Command                                                        03490017
                                                                        03500017
      Use the WTOR command to issue a message to the operator           03510017
      and prompt for response.                                          03520017
                                                                        03530017
      Syntax:                                                           03540017
                                                                        03550017
                              +-- VALID( U ) ------------+              03560017
      >--- WTOR 'text' -------+--------------------------+----><        03570017
                              +                          +              03580017
                              +-- VALID( v1 v2 v3 ... )--+              03590017
                                                                        03600017
                                                                        03610017
         +-- TIMEOUT( 60 U) ------------+                               03620017
      >--+------------------------------+---------------------><        03630017
         +                              +                               03640017
         +-- TIMEOUT( wait response ) --+                               03650017
                                                                        03660017
                                                                        03670017
      text                                                              03680017
        The message text within quotes.                                 03690017
                                                                        03700017
      VALID                                                             03710017
        Defines a list a valid operator replies. Default is U.          03720017
                                                                        03730017
      TIMEOUT                                                           03740017
        Defines a timeout value in seconds and a default reply          03750017
        if the operator does not respond within this limit.             03760017
                                                                        03770017
                                                                        03780017
                                                                        03790017
    comment Line                                                        03800017
      Any line having an asterisk as first nonblank character           03810017
      is treated as comment. You cannot include comments on other       03820017
      command lines.                                                    03830017
                                                                        03840017
                                                                        03850017
                                                                        03860017
    SYSPARM                                                             03870017
                                                                        03880017
      Use input read from file SYSPARM to set short form CICS IDs.      03890017
      Simply enter one line for each short form:                        03900017
        shortform  longform                                             03910017
                                                                        03920017
                                                                        03930017
      Sample:                                                           03940017
                                                                        03950017
        T1    CICST1                                                    03960017
                                                                        03970017
                                                                        03980017
                                                                        03990017
                                                                        04000017
   Sample Job                                                           04010017
                                                                        04020017
      //AOBATCH  JOB ,'Kulovits',...                                    04030017
      //GO       EXEC PGM=IKJEFT1A,PARM='AOM$AOB NOLOGO'                04040017
      //STEPLIB  DD DSN=CICS410.SDFHEXCI,DISP=SHR                       04050017
      //SYSEXEC  DD DSN=AOM.LIB.CEXEC,DISP=SHR                          04060017
      //SYSPARM  DD *                                                   04070017
      T2 CICST2                                                         04080017
      T4 CICST4                                                         04090017
      //SYSTSPRT DD SYSOUT=*                                            04100017
      //SYSIN  DD *,DLM=õõ                                              04110017
                                                                        04120017
         APPLID T4                                                      04130017
         IF LASTCC = 4 THEN DO                                          04140017
            WTOR 'TCICS4 will be started now, +                         04150017
                  Enter YES or NO  (YES after 60 secs)' +               04160017
                  TIMEOUT(60 YES) VALID(YES NO)                         04170017
            IF REPLY = YES THEN DO                                      04180017
               DOM                                                      04190017
               WTO 'Starting now TCICS4 .......'                        04200017
               RSM 'RCF START TCICS4' TIMEOUT(300) PROMPT(120 W)        04210017
               IF LASTCC = 0 THEN DO                                    04220017
                  APPLID T4                                             04230017
                  IF LASTCC = 0 THEN DO                                 04240017
                     DOM                                                04250017
                     WTO 'TCICS4 is now started ........'               04260017
                     EXCI 'CEMT SET FILE ALL OPE ENA'                   04270017
                     END                                                04280017
                  ELSE DO                                               04290017
                     WTO 'TCICS4 failed to start'                       04300017
                     SMS 069908150815 'TCICS4 failed to start'          04310017
                     SET MAXCC = 8                                      04320017
                     EXIT                                               04330017
                     END                                                04340017
                  END                                                   04350017
               END                                                      04360017
            ELSE SET MAXCC = 8                                          04370017
            END                                                         04380017
         ELSE WTO 'TCICS4 is already started, isn''t it?'               04390017
         DOM DELAY(60)                                                  04400017
                                                                        04410017
      õõ                                                                04420017
      //                                                                04430017
                                                                        04440017
                                                                        04450017
</help>                                                                 04460017
*/                                                                      04470017
                                                                        04480017
/*%INCLUDE AO$EXC */                                                    04490017
/*%INCLUDE AO$TRACE */                                                  04500017
/*%INCLUDE AO$ARG */                                                    04510017
                                                                        04520017
LASTCC = 0                                                              04530017
MAXCC = 0                                                               04540017
                                                                        04550017
Socket. = ''                                                            04560017
                                                                        04570017
Glb.HostName = 'LOCALHOST'                                              04580017
Glb.Port = 2087                                                         04590017
Glb.Version = GetExecVersion()                                          04600017
                                                                        04610017
Select                                                                  04620017
   When Src.Hostcmd = 'TSO'    Then Call ProcessBatch                   04630017
   When Src.Hostcmd = 'MVS'    Then Call ProcessBatch                   04640017
   When Src.Hostcmd = 'AFHOST' Then Call ProcessAfHost                  04650017
   Otherwise                                                            04660017
   End                                                                  04670017
                                                                        04680017
Return MAXCC                                                            04690017
                                                                        04700017
StopProcessing:                                                         04710017
MAXCC = max(MAXCC, LASTCC)                                              04720017
Call PrintStop                                                          04730017
Exit MAXCC                                                              04740017
                                                                        04750017
                                                                        04760017
                                                                        04770017
GetExecVersion:                                                         04780017
                                                                        04790017
   v = 'Version n/a'                                                    04800017
   Do i = 1 To min(10,sourceline())                                     04810017
      Line = sourceline(i)                                              04820017
      If wordpos('/*%Copyright Version ', Line) > 0 Then Do             04830017
         Parse Var Line . v1 v2 v3 v4 .                                 04840017
         v = v1 v2 v3 v4                                                04850017
         Leave                                                          04860017
         End                                                            04870017
      End                                                               04871017
   Return v                                                             04872017
                                                                        04873017
                                                                        04874017
ProcessBatch:                                                           04875017
                                                                        04876017
   DEBUG = 'O'                                                          04877017
   LOGO = 'Y'                                                           04878017
   Glb.Cid = ''                                                         04879017
   Glb.cCid = ''                                                        04880017
   n = 0                                                                04890017
   Stmt. =                                                              04900017
   Glb.CmdCnt = 0                                                       04910017
   s = 0                                                                04920017
   RXDPLTRACE = 'OFF' /* COMMON INIT TERM LINK SV GV *  */              04930017
                                                                        04940017
   Numeric digits 10                                                    04950017
   TCB      = c2d(storage(21C,4))                                       04960017
   TIOT     = c2d(storage(d2x(TCB+12),4))                               04970017
                                                                        04980017
   Glb.TIOCNJOB = storage(d2x(TIOT+0),8)                                04990017
   Glb.TIOCPSTN = storage(d2x(TIOT+8),8)                                04991017
   Glb.TIOCJSTN = storage(d2x(TIOT+16),8)                               04992017
                                                                        04993017
   Parse Value RxASCB('?'),                                             04994017
         With 2 dlm 3 . (dlm) . (dlm) . (dlm) . (dlm) Asid (dlm) .      04995017
                                                                        04996017
   Socket.LinkId = Glb.TIOCNJOB                                         04997017
   Socket.ClientId = 'ASID'Asid                                         04998017
                                                                        04999017
   Parse Upper Var arg option                                           05000017
                                                                        05010017
   Do i = 1 to words(option)                                            05020017
      word = word(option,i)                                             05030017
      Select                                                            05040017
         When abbrev('LOGO', word, 1 ) Then LOGO = 'Y'                  05050017
         When abbrev('NOLOGO', word, 3 ) Then LOGO = 'N'                05060017
         When abbrev('TRACE', word, 1 ) Then RXDPLTRACE = '*'           05070017
         When abbrev('NOTRACE', word, 3 ) Then RXDPLTRACE = 'OFF'       05080017
         When abbrev('DEBUG', word, 3 ) Then DEBUG = 'I'                05090017
         When abbrev('NODEBUG', word, 3 ) Then DEBUG = 'O'              05100017
         When word = '?' Then Do                                        05110017
            Call PrintHelp                                              05120017
            Return 0                                                    05130017
            End                                                         05140017
         Otherwise                                                      05150017
         Say 'Invalid Option, found' word                               05160017
         Return 8                                                       05170017
         End                                                            05180017
      End                                                               05190017
                                                                        05200017
   If LOGO = 'Y' Then Do                                                05210017
      Say 'AO/Batch from System Automation  ' v                         05220017
      Say 'Copyright (c) Christian Kulovits, 2002'                      05230017
      Say                                                               05240017
      Say 'Enter ? or HELP for detailed Information !!'                 05250017
      Say                                                               05260017
      Say                                                               05270017
      End                                                               05280017
                                                                        05290017
   Call LoadSYSPARM                                                     05300017
                                                                        05310017
   "EXECIO * DISKR SYSIN 1 (STEM SYSIN. FINIS)"                         05320017
                                                                        05330017
   Call PrintHeader SYSIN.0' Line(s) read from file SYSIN:'             05340017
   Say                                                                  05350017
   Do i = 1 to SYSIN.0                                                  05360017
      Say right(i,6,'0')  strip(left(SYSIN.i,80),'T')                   05370017
      End                                                               05380017
                                                                        05390017
   rc = trace(Debug)                                                    05400017
                                                                        05410017
   If Phase1() = 0 Then Do                                              05420017
      Call Phase2 1, Stmt.0                                             05430017
      If Glb.CmdCnt = 0 Then Do                                         05440017
         MAXCC = 12                                                     05450017
         Call PrintNoCMD                                                05460017
         End                                                            05470017
      Call PerformCleanup                                               05480017
      End                                                               05490017
                                                                        05500017
   Call PrintEnd                                                        05510017
   Return MAXCC                                                         05520017
                                                                        05530017
                                                                        05540017
LoadSYSPARM:                                                            05550017
                                                                        05560017
   CICSID.0 = 0                                                         05570017
   CICSID.IDs = ''                                                      05580017
                                                                        05590017
   Signal Off Error                                                     05600017
                                                                        05610017
   "EXECIO * DISKR SYSPARM 1 (STEM SYSPARM. FINIS)"                     05620017
                                                                        05630017
   If RC = 0 Then Do                                                    05640017
      Do i = 1 to SYSPARM.0                                             05650017
         SYSPARM.i = left(SYSPARM.i,72)                                 05660017
         If SYSPARM.i = '' Then Iterate                                 05670017
         If left(space(SYSPARM.i),1) = '*' Then Iterate                 05680017
         parse upper var SYSPARM.i id1 id2 .                            05690017
         CICSID.0 = CICSID.0 + 1                                        05700017
         c = CICSID.0                                                   05710017
         CICSID.IDs = CICSID.IDs id1                                    05720017
         CICSID.c = id2                                                 05730017
         End                                                            05740017
      End                                                               05750017
   Return                                                               05760017
                                                                        05770017
                                                                        05780017
Phase1:                                                                 05790017
                                                                        05800017
   n = 1                                                                05810017
   s = 0                                                                05820017
   Stmt.0.LVL.0 = n                                                     05830017
   Stmt.0.LVL.n.DO = 0                                                  05840017
   Stmt.0.LVL.n.IF = 0                                                  05850017
   Stmt.0.LVL.n.ELSE = 0                                                05860017
                                                                        05870017
   Do i = 1 to SYSIN.0                                                  05880017
      MAXCC = max(MAXCC, LASTCC)                                        05890017
      Call GetNextLine                                                  05900017
                                                                        05910017
      Select                                                            05920017
         When input = '' Then Iterate                                   05930017
                                                                        05940017
         When left(input,1) = '*' Then Iterate                          05950017
                                                                        05960017
         When word1 = 'IF' Then Do                                      05970017
            s = s + 1                                                   05980017
            Stmt.s.OPCODE = 'IF'                                        05990017
            Stmt.s.LINENO = i                                           06000017
            Stmt.s.CMDLINE = input                                      06010017
            Stmt.s.THEN = s + 1                                         06020017
            Stmt.s.ELSE = 0                                             06030017
            Stmt.s.NEXT = 0                                             06040017
            Call ParseIF(input)                                         06050017
            Stmt.0.LVL.n.IF = s                                         06060017
            Stmt.0.LVL.n.ELSE = 0                                       06070017
            End                                                         06080017
                                                                        06090017
         When word1 = 'ELSE' Then Do                                    06100017
            If Stmt.0.LVL.n.IF = 0,                                     06110017
             ! Stmt.0.LVL.n.ELSE = 1 Then Do                            06120017
               out.MSG = 'Unexpected ELSE found on line' i              06130017
               Call PrintSyntaxError                                    06140017
               LASTCC = 12                                              06150017
               End                                                      06160017
            Stmt.0.LVL.n.ELSE = 1                                       06170017
            d = Stmt.0.LVL.n.IF                                         06180017
            Stmt.d.ELSE = s + 1                                         06190017
                                                                        06200017
            Parse Var input . v2                                        06210017
            If v2 >< '' Then Do                                         06220017
               SYSIN.i = v2                                             06230017
               i = i - 1                                                06240017
               Iterate                                                  06250017
               End                                                      06260017
            End                                                         06270017
                                                                        06280017
         When word1 = 'DO' Then Do                                      06290017
            s = s + 1                                                   06300017
            Stmt.s.OPCODE = 'DO'                                        06310017
            Stmt.s.LINENO = i                                           06320017
            Stmt.s.CMDLINE = input                                      06330017
            Stmt.s.LAST = 0                                             06340017
            n = n + 1                                                   06350017
            Stmt.0.LVL.0 = n            /* Save max index */            06360017
            Stmt.0.LVL.n.DO = s                                         06370017
            End                                                         06380017
                                                                        06390017
         When word1 = 'END' Then Do                                     06400017
            If Stmt.0.LVL.n.DO = 0 Then Do                              06410017
               out.MSG = 'Unexpected END found on line' i               06420017
               Call PrintSyntaxError                                    06430017
               LASTCC = 12                                              06440017
               End                                                      06450017
            d = Stmt.0.LVL.n.DO                                         06460017
            Stmt.d.LAST = s                                             06470017
            Stmt.0.LVL.n.DO = 0                                         06480017
            Call SetIF s                                                06490017
            n = n - 1                                                   06500017
/*          Stmt.0.LVL.0 = n*/                                          06510017
            End                                                         06520017
                                                                        06530017
         Otherwise                                                      06540017
         LASTCC = ParseStmt()                                           06550017
/*       Call SetIf s */                                                06560017
         d = Stmt.0.LVL.n.IF                                            06570017
         If d > 0 Then Do                                               06580017
            If s > Stmt.d.THEN Then Do                                  06590017
               Stmt.d.NEXT = s+1                                        06600017
               Stmt.0.LVL.n.IF = 0                                      06610017
               Stmt.0.LVL.n.ELSE = 0                                    06620017
               End                                                      06630017
            End                                                         06640017
         End                                                            06650017
      End                                                               06660017
                                                                        06670017
   Stmt.0 = s                                                           06680017
   If trace() = 'I' Then Call PrintStem                                 06690017
   MAXCC = max(MAXCC, LASTCC)                                           06700017
   Return MAXCC                                                         06710017
                                                                        06720017
                                                                        06730017
SetIF: Procedure Expose Stmt. n                                         06740017
   Parse Arg s                                                          06750017
   d = Stmt.0.LVL.n.IF                                                  06760017
   If d > 0 Then Do                                                     06770017
      Stmt.d.NEXT = s+1                                                 06780017
      Stmt.0.LVL.n.IF = 0                                               06790017
      End                                                               06800017
   Return                                                               06810017
                                                                        06820017
                                                                        06830017
PrintStem: Procedure Expose Stmt.                                       06840017
   ot = trace('O')                                                      06850017
   Do s = 1 To Stmt.0                                                   06860017
      sn = right(s,2,'0')                                               06870017
      op = right(Stmt.s.OPCODE,8,' ')                                   06880017
      Select                                                            06890017
          When Stmt.s.OPCODE = 'IF' Then Do                             06900017
             Say 'Stmt' sn  op'   'Stmt.s.THEN',',                      06910017
                                   Stmt.s.ELSE',',                      06920017
                                   Stmt.s.NEXT'     ',                  06930017
                                   Stmt.s.CMDLINE                       06940017
             End                                                        06950017
          When Stmt.s.OPCODE = 'DO' Then Do                             06960017
             Say 'Stmt' sn  op'   'Stmt.s.LAST                          06970017
             End                                                        06980017
          Otherwise                                                     06990017
          Say 'Stmt' sn  op'              'Stmt.s.CMDLINE               07000017
          End                                                           07010017
       End                                                              07020017
   ct = trace(ot)                                                       07030017
   Return                                                               07040017
                                                                        07050017
                                                                        07060017
ParseStmt:                                                              07070017
                                                                        07080017
   s = s + 1                                                            07090017
   Select                                                               07100017
      When abbrev('HELP', word1, 2) ! word1 = '?' Then Do               07110017
         Stmt.s.OPCODE = 'HELP'                                         07120017
         Stmt.s.LINENO = i                                              07130017
         Stmt.s.CMDLINE = input                                         07140017
         End                                                            07150017
                                                                        07160017
      When abbrev('RESETRC', word1, 5) Then Do                          07170017
         Stmt.s.OPCODE = 'RESETRC'                                      07180017
         Stmt.s.LINENO = i                                              07190017
         Stmt.s.CMDLINE = input                                         07200017
         End                                                            07210017
                                                                        07220017
      When word1 = 'SET' Then Do                                        07230017
         Stmt.s.OPCODE = 'SET'                                          07240017
         Stmt.s.LINENO = i                                              07250017
         Stmt.s.CMDLINE = input                                         07260017
         Call ParseSET(input)                                           07270017
         End                                                            07280017
                                                                        07290017
      When abbrev('APPLID', word1, 4) Then Do                           07300017
         Stmt.s.OPCODE = 'APPLID'                                       07310017
         Stmt.s.LINENO = i                                              07320017
         Stmt.s.CMDLINE = input                                         07330017
         Stmt.s.CID = VerifyCID(word2)                                  07340017
         End                                                            07350017
                                                                        07360017
      When word1 = 'EXIT' Then Do                                       07370017
         Stmt.s.OPCODE = 'EXIT'                                         07380017
         Stmt.s.LINENO = i                                              07390017
         Stmt.s.CMDLINE = input                                         07400017
         End                                                            07410017
                                                                        07420017
      When word1 = 'NOP' Then Do                                        07430017
         Stmt.s.OPCODE = 'NOP'                                          07440017
         Stmt.s.LINENO = i                                              07450017
         Stmt.s.CMDLINE = input                                         07460017
         End                                                            07470017
                                                                        07480017
      When word1 = 'EXCI' Then Do                                       07490017
         Stmt.s.OPCODE = 'EXCI'                                         07500017
         Stmt.s.LINENO = i                                              07510017
         Parse Var input . input                                        07520017
         Stmt.s.CMDLINE = translate(GetQString())                       07530017
         Call ParseEXCI(input)                                          07540017
         End                                                            07550017
                                                                        07560017
      When word1 = 'CEMT' ! word1 = 'CEDA' Then Do                      07570017
         Stmt.s.OPCODE = 'EXCI'                                         07580017
         Stmt.s.LINENO = i                                              07590017
         Stmt.s.CMDLINE = translate(input)                              07600017
         Stmt.s.CID = ''                                                07610017
         Stmt.s.OPTS = 'LIST'                                           07611020
         End                                                            07620017
                                                                        07630017
      When word2 = 'CEMT' ! word2 = 'CEDA' Then Do                      07640017
         Stmt.s.OPCODE = 'EXCI'                                         07650017
         Stmt.s.LINENO = i                                              07660017
         Stmt.s.CMDLINE = translate(subword(input,2))                   07670017
         Parse Var input Stmt.s.CID Command                             07680017
         Stmt.s.CID = VerifyCID(Stmt.s.CID)                             07690017
         Stmt.s.OPTS = 'LIST'                                           07691020
         End                                                            07700017
                                                                        07710017
      When word1 = 'EXEC' Then Do                                       07720017
         Stmt.s.OPCODE = "AOM"                                          07730017
         Stmt.s.LINENO = i                                              07740017
         Stmt.s.CMDLINE = input                                         07750017
         Stmt.s.TEXT.0 = 1                                              07760017
         Parse Var input . Stmt.s.TEXT.1                                07770017
         End                                                            07780017
                                                                        07790017
      When word1 = 'CMD' Then Do                                        07800017
         Stmt.s.OPCODE = "CMD"                                          07810017
         Stmt.s.LINENO = i                                              07820017
         Stmt.s.CMDLINE = input                                         07830017
         Stmt.s.TEXT.0 = 1                                              07840017
         Parse Var input . input                                        07850017
         Stmt.s.Text.1 = GetQString()                                   07851017
         End                                                            07852017
                                                                        07853017
      When word1 = 'RSM' Then Do                                        07854017
         Stmt.s.OPCODE = "RSM"                                          07855017
         Stmt.s.LINENO = i                                              07856017
         Stmt.s.CMDLINE = input                                         07857017
         Parse Var input . input                                        07858017
         Stmt.s.RSMCMD  = translate(GetQString())                       07859017
         Call ParseRSM(input)                                           07860017
         End                                                            07870017
                                                                        07880017
      When word1 = 'TSO' Then Do                                        07890017
         Stmt.s.OPCODE = "TSO"                                          07900017
         Stmt.s.LINENO = i                                              07910017
         Stmt.s.CMDLINE = input                                         07920017
         Stmt.s.TEXT.0 = 1                                              07930017
         Parse Var input . input                                        07940017
         Stmt.s.Text.1 = GetQString()                                   07950017
         End                                                            07960017
                                                                        07970017
      When word1 = 'WTO' Then Do                                        07980017
         p = s - 1                                                      07990017
         If Stmt.p.OPCODE = "WTO" Then Do                               08000017
            t = Stmt.p.TEXT.0 + 1                                       08010017
            s = p                                                       08011017
            End                                                         08012017
         Else Do                                                        08013017
            Stmt.s.OPCODE = "WTO"                                       08014017
            Stmt.s.LINENO = i                                           08015017
            Stmt.s.CMDLINE = input                                      08016017
            t = 1                                                       08017017
            End                                                         08018017
         Stmt.s.TEXT.0 = t                                              08019017
         Parse Var input . input                                        08020017
         Stmt.s.Text.t = GetQString()                                   08030017
         End                                                            08040017
                                                                        08050017
      When word1 = 'WTOR' Then Do                                       08060017
         Stmt.s.OPCODE = "WTOR"                                         08070017
         Stmt.s.LINENO = i                                              08080017
         Stmt.s.CMDLINE = input                                         08090017
         Stmt.s.TEXT.0 = 1                                              08100017
         Parse Var input . input                                        08110017
         Stmt.s.Text.1 = GetQString()                                   08120017
         Call ParseWTOR(input)                                          08130017
         End                                                            08140017
                                                                        08150017
      When word1 = 'DOM' Then Do                                        08160017
         Stmt.s.OPCODE = "DOM"                                          08170017
         Stmt.s.LINENO = i                                              08180017
         Stmt.s.CMDLINE = input                                         08190017
         Call ParseDOM(input)                                           08200017
         End                                                            08210017
                                                                        08220017
      When word1 = 'SMS' Then Do                                        08230017
         Stmt.s.OPCODE = "SMS"                                          08240017
         Stmt.s.LINENO = i                                              08250017
         Stmt.s.CMDLINE = input                                         08260017
         Parse Var input . Stmt.s.SMSNO input                           08270017
         Stmt.s.SMSTEXT = GetQString()                                  08280017
         End                                                            08290017
                                                                        08300017
      When word1 = 'MAIL' Then Do                                       08310017
         Stmt.s.OPCODE = "MAIL"                                         08320017
         Stmt.s.LINENO = i                                              08330017
         Stmt.s.CMDLINE = input                                         08340017
         Stmt.s.TEXT.0 = 0                                              08350017
         Call ParseMAIL                                                 08360017
         End                                                            08370017
                                                                        08380017
      Otherwise Do                                                      08390017
         out.MSG = 'Invalid command found on line' i',' word1           08400017
         Call PrintSyntaxError                                          08410017
         LASTCC = 12                                                    08420017
         End                                                            08430017
      End                                                               08440017
                                                                        08450017
   MAXCC = max(MAXCC, LASTCC)                                           08460017
   Return MAXCC                                                         08470017
                                                                        08480017
                                                                        08490017
VerifyCID: Procedure expose CICSID.                                     08500017
                                                                        08510017
   Parse Arg aCID                                                       08520017
                                                                        08530017
   CID = ''                                                             08540017
   aCID = translate(aCID,' ',',')                                       08550017
   Do i = 1 To words(aCID)                                              08560017
      c = wordpos(word(aCID,i), CICSID.IDs)                             08570017
      If c > 0 Then CID = CID CICSID.c                                  08580017
               Else CID = CID word(aCID,i)                              08590017
      End                                                               08600017
   Return space(CID)                                                    08610017
                                                                        08620017
                                                                        08630017
GetNextLine:                                                            08640017
   input = ''                                                           08650017
   cont = ''                                                            08660017
   Do i = i to SYSIN.0                                                  08670017
      If cont = '-' Then O = 'T'                                        08680017
                    Else O = 'B'                                        08690017
      input = input !! strip(left(SYSIN.i,72),O)                        08700017
      cont = right(input,1)                                             08710017
      If cont = '+' ! cont = '-' Then Do                                08720017
         input = left(input,length(input)-1)                            08730017
         Iterate                                                        08740017
         End                                                            08750017
      Else Leave                                                        08760017
      End                                                               08770017
   Parse Upper Var input word1 word2 .                                  08780017
   Return                                                               08790017
                                                                        08800017
                                                                        08810017
MustBeBlank:                                                            08820017
   Parse Arg String                                                     08830017
   If String >< '' Then Do                                              08840017
      out.MSG = 'Invalid Keyword on line' i', found: ' CmdBuf           08850017
      Call PrintSyntaxError                                             08860017
      LASTCC = 12                                                       08870017
      End                                                               08880017
   Return                                                               08890017
                                                                        08900017
                                                                        08910017
ParseIF:                                                                08911017
                                                                        08912017
   Parse Upper Arg CmdBuf                                               08913017
   Parse Var CmdBuf . v1 v2 v3 v4 v5                                    08914017
                                                                        08915017
   Select                                                               08916017
      When v1 = 'MAXCC' Then Stmt.s.OP1 = 'MAXCC'                       08917017
      When v1 = 'LASTCC' Then Stmt.s.OP1 = 'LASTCC'                     08918017
      When v1 = 'REPLY' Then Do                                         08919017
         Stmt.s.OP1 = 'REPLY'                                           08920017
         p = s - 1                                                      08930017
         If Stmt.p.OPCODE = 'WTOR' Then Do                              08940017
            If wordpos(v3,Stmt.p.VALID) = 0 Then Do                     08950017
               out.MSG = 'Invalid value in IF command on line',         08960017
                      i', expected: 'Stmt.p.VALID',  found:' v3         08970017
               Call PrintSyntaxError                                    08980017
               LASTCC = 12                                              08990017
               End                                                      09000017
            End                                                         09010017
         Else Do                                                        09020017
            out.MSG = 'REPLY in IF command on line' i,                  09030017
                      'is invalid, no preceeding WTOR found'            09040017
            Call PrintSyntaxError                                       09050017
            LASTCC = 12                                                 09060017
            End                                                         09070017
         End                                                            09080017
      Otherwise                                                         09090017
      out.MSG = 'Syntax error in IF command on line' i,                 09100017
                ', expected: LASTCC, MAXCC, REPLY   found:' v1          09110017
      Call PrintSyntaxError                                             09120017
      LASTCC = 12                                                       09130017
      End                                                               09140017
                                                                        09150017
   If Stmt.s.OP1 >< 'REPLY' Then Do                                     09160017
      If verify(v3, '0123456789') > 0 Then Do                           09170017
         out.MSG = 'Syntax error in IF command on line' i,              09180017
                   ', integer not numeric     found:' v3                09190017
         Call PrintSyntaxError                                          09200017
         LASTCC = 12                                                    09210017
         End                                                            09220017
      End                                                               09230017
   Stmt.s.OP2 = v3                                                      09240017
                                                                        09250017
   Select                                                               09260017
      When v2 = 'EQ' ! v2 = '='  Then Stmt.s.OP = '='                   09270017
      When v2 = 'NE' ! v2 = '\=' Then Stmt.s.OP = '\='                  09280017
      When v2 = 'GT' ! v2 = '>'  Then Stmt.s.OP = '>'                   09290017
      When v2 = 'LT' ! v2 = '<'  Then Stmt.s.OP = '<'                   09300017
      When v2 = 'GE' ! v2 = '>=' Then Stmt.s.OP = '>='                  09310017
      When v2 = 'NG' ! v2 = '\>' Then Stmt.s.OP = '\>'                  09320017
      When v2 = 'LE' ! v2 = '<=' Then Stmt.s.OP = '<='                  09330017
      When v2 = 'NL' ! v2 = '\<' Then Stmt.s.OP = '\<'                  09340017
      Otherwise                                                         09350017
      out.MSG = 'Syntax error in IF command on line' i,                 09360017
                ', expected:',                                          09370017
                'EQ or =, NE or \=, GT or >, LT or <,',                 09380017
                'GE or >=, NG or \>, LE or <=,',                        09390017
                'NL or \<   found:' v2                                  09400017
      Call PrintSyntaxError                                             09410017
      LASTCC = 12                                                       09420017
      End                                                               09430017
                                                                        09440017
   If v4 >< 'THEN' Then Do                                              09450017
      out.MSG = 'Syntax error in IF command on line' i,                 09460017
                ', expected: THEN   found:' v4                          09470017
      Call PrintSyntaxError                                             09480017
      LASTCC = 12                                                       09490017
      End                                                               09500017
                                                                        09510017
   If v5 >< '' Then Do                                                  09520017
      SYSIN.i = v5                                                      09530017
      i = i - 1                                                         09540017
      End                                                               09550017
   Return                                                               09560017
                                                                        09570017
                                                                        09580017
ParseSET:                                                               09590017
                                                                        09600017
   Parse Upper Arg CmdBuf                                               09610017
   Parse Var CmdBuf . v1 '=' v3 CmdBuf                                  09620017
                                                                        09630017
   Call MustBeBlank CmdBuf                                              09640017
                                                                        09650017
   Select                                                               09660017
      When v1 = 'APPLID' Then Do                                        09670017
         Stmt.s.OP1 = v1                                                09680017
         Stmt.s.VNAME = 'Glb.Cid'                                       09690017
         End                                                            09700017
      When v1 = 'MAXCC' Then Do                                         09710017
         Stmt.s.OP1 = v1                                                09720017
         Stmt.s.VNAME = 'MAXCC'                                         09730017
         End                                                            09740017
      When v1 = 'HOSTNAME' Then Do                                      09750017
         Stmt.s.OP1 = v1                                                09760017
         Stmt.s.VNAME = 'Glb.HostName'                                  09770017
         End                                                            09780017
      When v1 = 'PORT' Then Do                                          09790017
         Stmt.s.OP1 = v1                                                09800017
         Stmt.s.VNAME = 'Glb.Port'                                      09810017
         End                                                            09820017
      Otherwise                                                         09830017
      out.MSG = 'Syntax error in SET command on line' i,                09840017
                ', expected: APPLID, HOSTNAME, PORT, MAXCC   found:' v1 09850017
      Call PrintSyntaxError                                             09860017
      LASTCC = 12                                                       09870017
      End                                                               09880017
                                                                        09890017
   Stmt.s.OP = '='                                                      09900017
                                                                        09910017
   If v1 = 'MAXCC',                                                     09920017
    ! v1 = 'PORT' Then Do                                               09930017
      If verify(v3, '0123456789') > 0 Then Do                           09940017
         out.MSG = 'Syntax error in SET command on line' i,             09950017
                   ', value not numeric     found:' v3                  09960017
         Call PrintSyntaxError                                          09970017
         LASTCC = 12                                                    09980017
         End                                                            09990017
      End                                                               10000017
   If v1 = 'APPLID' Then Do                                             10010017
      If strip(v3) >< '*' Then v3 = VerifyCID(v3)                       10011017
      End                                                               10012017
   Stmt.s.OP2 = v3                                                      10013017
                                                                        10013117
   Return                                                               10013217
                                                                        10013317
                                                                        10013417
ParseRSM:                                                               10013517
                                                                        10013617
/*                                                                      10013717
     RSM 'RCF START DSNC' ENV(SY1) TIMEOUT(600) PROMPT(60 W)            10013817
*/                                                                      10013917
   Number   = "0123456789"                                              10014017
   RemoteId = ""                                                        10015017
                                                                        10016017
   Parse Upper Arg CmdBuf                                               10017017
                                                                        10018017
   Parse Var CmdBuf c1 "ENV(" Stmt.s.ENV ")" c2                         10019017
   CmdBuf = c1 c2                                                       10020017
   Parse Var CmdBuf c1 "TIMEOUT(" Stmt.s.TIMEOUT ")" c2                 10030017
   CmdBuf = c1 c2                                                       10040017
   Parse Var CmdBuf c1 "PROMPT(" c ")" c2                               10050017
   c = translate(c,' ',',')                                             10060017
   Parse Var c Stmt.s.SECONDS Stmt.s.DEFAULT                            10070017
   CmdBuf = c1 c2                                                       10080017
                                                                        10090017
   Call MustBeBlank CmdBuf                                              10100017
                                                                        10110017
   If Stmt.s.RSMCMD = '' Then Do                                        10120017
      out.MSG = 'Missing Command in RSM command on line' i              10130017
      Call PrintSyntaxError                                             10140017
      LASTCC = 12                                                       10150017
      End                                                               10160017
   Parse Var Stmt.s.RSMCMD RCF activity resource .                      10170017
   Select                                                               10180017
      When activity = 'ACTIVATE' Then Nop                               10190017
      When activity = 'CHECK' Then Nop                                  10200017
      When activity = 'INACTIVATE' Then Nop                             10210017
      When activity = 'PREDECESSOR' Then Nop                            10220017
      When activity = 'SHOW' Then Nop                                   10230017
      When activity = 'START' Then Do                                   10240017
         If Resource = '*' Then Do                                      10250017
            out.MSG = 'STOP * is not supported'                         10260017
            Call PrintSyntaxError                                       10270017
            LASTCC = 12                                                 10280017
            End                                                         10290017
         End                                                            10300017
      When activity = 'STATUS' Then Nop                                 10310017
      When activity = 'STOP' Then Do                                    10320017
         If Resource = '*' Then Do                                      10330017
            out.MSG = 'STOP * is not supported'                         10340017
            Call PrintSyntaxError                                       10350017
            LASTCC = 12                                                 10360017
            End                                                         10370017
         End                                                            10380017
      When activity = 'SUCCESSOR' Then Nop                              10390017
      When activity = 'DISABLE',                                        10400017
         ! activity = 'INITIATE',                                       10410017
         ! activity = 'LIST',                                           10420017
         ! activity = 'MONITOR',                                        10430017
         ! activity = 'NOMONITOR',                                      10440017
         ! activity = 'PURGE',                                          10450017
         ! activity = 'RECOVERY',                                       10460017
         ! activity = 'REFRESH',                                        10470017
         ! activity = 'SCHEDULE',                                       10480017
         ! activity = 'SET',                                            10490017
         ! activity = 'TERMINATE',                                      10500017
         ! activity = 'TRAPGROUP' Then Do                               10510017
         out.MSG = 'Invalid or unsupported RSM command on line' i,      10520017
                   ', found:' activity                                  10530017
         Call PrintSyntaxError                                          10540017
         LASTCC = 12                                                    10550017
         End                                                            10560017
      Otherwise                                                         10570017
      out.MSG = 'Invalid or unsupported RSM command on line' i,         10580017
                ', found:' activity                                     10590017
      Call PrintSyntaxError                                             10600017
      LASTCC = 12                                                       10610017
      End                                                               10620017
                                                                        10630017
   If Stmt.s.TIMEOUT >< '' Then Do                                      10640017
      If verify( Stmt.s.TIMEOUT, Number) > 0 Then Do                    10650017
         out.MSG = 'Invalid TIMEOUT value in RSM command on line' i,    10660017
                   ', expected: numeric value   found:' Stmt.s.TIMEOUT  10670017
         Call PrintSyntaxError                                          10680017
         LASTCC = 12                                                    10690017
         End                                                            10700017
      If Stmt.s.TIMEOUT > 1800 Then Do                                  10710017
         out.MSG = 'Invalid TIMEOUT value in RSM command on line' i,    10720017
                   ', expected: 0 <= Timeout < 1800   found:',          10730017
                   Stmt.s.TIMEOUT                                       10740017
         Call PrintSyntaxError                                          10750017
         LASTCC = 12                                                    10760017
         End                                                            10770017
      End                                                               10780017
   /* Else Stmt.s.TIMEOUT = 600    this is the default if no timeout    10790017
                                   value can be retrieved from RSM      10800017
                                   variables !! */                      10810017
                                                                        10820017
   If Stmt.s.SECONDS = '' Then Stmt.s.SECONDS = 0                       10830017
   Else Do                                                              10840017
      If verify( Stmt.s.SECONDS, Number) > 0 Then Do                    10850017
         out.MSG = 'Invalid PROMPT value in RSM command on line' i,     10860017
                   ', expected: numeric value   found:' Stmt.s.SECONDS  10870017
         Call PrintSyntaxError                                          10880017
         LASTCC = 12                                                    10890017
         End                                                            10900017
      If Stmt.s.SECONDS < 0,                                            10910017
       & (Stmt.s.SECONDS < 5 ! Stmt.s.SECONDS > 3600),                  10920017
      Then Do                                                           10930017
         out.MSG = 'Invalid PROMPT value in RSM command on line' i,     10940017
                   ', expected: 0, or 5 < seconds < 3600   found:',     10950017
                   Stmt.s.SECONDS                                       10960017
         Call PrintSyntaxError                                          10970017
         LASTCC = 12                                                    10980017
         End                                                            10990017
      End                                                               11000017
                                                                        11010017
   Select                                                               11020017
      When abbrev('YES', Stmt.s.DEFAULT, 1 ) Then Stmt.s.DEFAULT = 'Y'  11030017
      When abbrev('NO', Stmt.s.DEFAULT, 1 ) Then Stmt.s.DEFAULT = 'N'   11040017
      When abbrev('WAIT', Stmt.s.DEFAULT, 1 ) Then Stmt.s.DEFAULT = 'W' 11050017
      When Stmt.s.DEFAULT = '' Then Stmt.s.DEFAULT = 'Y'                11060017
      Otherwise                                                         11070017
      out.MSG = 'Invalid PROMPT value in RSM command on line' i,        11080017
                ', expected: YES, NO, or WAIT   found:' Stmt.s.DEFAULT  11090017
      Call PrintSyntaxError                                             11100017
      LASTCC = 12                                                       11110017
      End                                                               11120017
                                                                        11130017
   Return 0                                                             11140017
                                                                        11150017
                                                                        11160017
ParseEXCI:                                                              11170017
                                                                        11180017
/*                                                                      11181017
     EXCI 'text' APPLID(cicsid)                                         11182017
*/                                                                      11183017
                                                                        11184017
   Parse Upper Arg CmdBuf                                               11185017
                                                                        11186017
   Parse Var CmdBuf c1 "APPLID(" Stmt.s.CID ")" c2                      11187017
   CmdBuf = c1 c2                                                       11188017
   Parse Var CmdBuf c1 "OPTIONS(" Stmt.s.OPTS ")" c2                    11189017
   CmdBuf = c1 c2                                                       11190017
                                                                        11191017
   Call MustBeBlank CmdBuf                                              11192017
                                                                        11193017
   If strip(Stmt.s.CID) = '*' Then Do                                   11194017
   /* Stmt.s.CID = ''                                                   11195017
      Do c = 1 to CICSID.0                                              11196017
         Stmt.s.CID = Stmt.s.CID CICSID.c                               11197017
         End*/                                                          11198017
      End                                                               11199017
   Else Stmt.s.CID = VerifyCID(Stmt.s.CID)                              11200017
                                                                        11210017
   Stmt.s.OPT.LIST = 1                                                  11220017
   Do w = 1 to words(Stmt.s.OPTS)                                       11230017
      word = word(Stmt.s.OPTS,w)                                        11240017
      Select                                                            11250017
         When abbrev('LIST', word, 1 ) Then Stmt.s.OPT.LIST = 1         11260017
         When abbrev('NOLIST', word, 3 ) Then Stmt.s.OPT.LIST = 2       11270017
         Otherwise                                                      11280017
         out.MSG = 'Invalid option found in EXCI command on line' i,    11290017
                   ', expected: LIST, NOLIST   found:' word             11300017
         Call PrintSyntaxError                                          11310017
         LASTCC = 12                                                    11320017
         End                                                            11330017
      End                                                               11340017
   Stmt.s.OPTS = ''                                                     11350017
   Stmt.s.OPTS = Stmt.s.OPTS word('LIST NOLIST',Stmt.s.OPT.LIST)        11351017
                                                                        11352017
   Parse Var Stmt.s.CMDLINE Trx .                                       11353017
   Select                                                               11354017
      When Trx = 'CEMT' Then Nop                                        11355017
      When Trx = 'CEDA' Then Nop                                        11356017
      Otherwise                                                         11357017
      out.MSG = 'Invalid transaction found in EXCI command on line' i,  11358017
                ', expected: CEMT, CEDA   found:' Trx                   11359017
      Call PrintSyntaxError                                             11359117
      LASTCC = 12                                                       11359217
      End                                                               11359317
                                                                        11359417
   Return 0                                                             11359517
                                                                        11359617
                                                                        11359717
ParseWTOR:                                                              11359817
                                                                        11359917
/*                                                                      11360017
     WTOR 'text' TIMEOUT(60 reply) VALID(aaa bbb ccc)                   11370017
*/                                                                      11380017
   Number   = "0123456789"                                              11390017
                                                                        11400017
   Parse Upper Arg CmdBuf                                               11410017
                                                                        11420017
   Parse Var CmdBuf c1 "TIMEOUT(" Stmt.s.SECONDS Stmt.s.DEFAULT ")" c2  11430017
   CmdBuf = c1 c2                                                       11440017
   Parse Var CmdBuf c1 "VALID(" Stmt.s.VALID ")" c2                     11450017
   CmdBuf = c1 c2                                                       11460017
                                                                        11470017
   Call MustBeBlank CmdBuf                                              11470117
                                                                        11470217
   If Stmt.s.SECONDS = '' Then Stmt.s.SECONDS = 600                     11470317
   If verify( Stmt.s.SECONDS, Number) > 0 Then Do                       11470417
      out.MSG = 'Invalid TIMEOUT value in WTOR command on line' i,      11470517
                ', expected: numeric value   found:' Stmt.s.SECONDS     11470617
      Call PrintSyntaxError                                             11470717
      LASTCC = 12                                                       11470817
      End                                                               11470917
   If Stmt.s.SECONDS < 5,                                               11471017
    ! Stmt.s.SECONDS > 1800 Then Do                                     11472017
      out.MSG = 'Invalid TIMEOUT value in WTOR command on line' i,      11473017
                ', expected: 5 <= Timeout < 1800   found:',             11474017
                Stmt.s.SECONDS                                          11475017
      Call PrintSyntaxError                                             11476017
      LASTCC = 12                                                       11477017
      End                                                               11478017
                                                                        11479017
   If Stmt.s.VALID = '' Then Stmt.s.VALID = Stmt.s.DEFAULT              11480017
   If Stmt.s.VALID = '' Then Stmt.s.VALID = 'U'                         11490017
   Else If wordpos(Stmt.s.DEFAULT, Stmt.s.VALID) = 0 Then Do            11500017
      out.MSG = 'Invalid default reply in WTOR command on line' i,      11510017
                ', expected: 'Stmt.s.VALID'   found:' Stmt.s.DEFAULT    11520017
      Call PrintSyntaxError                                             11530017
      LASTCC = 12                                                       11540017
      End                                                               11550017
                                                                        11560017
   If Stmt.s.DEFAULT = '' Then Stmt.s.DEFAULT = word(Stmt.s.VALID, 1)   11570017
                                                                        11580017
   Return 0                                                             11590017
                                                                        11600017
                                                                        11610017
ParseDOM:                                                               11620017
                                                                        11630017
/*                                                                      11640017
     DOM DELAY(seconds)                                                 11650017
*/                                                                      11660017
   Number   = "0123456789"                                              11670017
                                                                        11680017
   Parse arg CmdBuf                                                     11690017
                                                                        11700017
   Parse Var CmdBuf . c1 "DELAY(" Stmt.s.DELAY ")" c2                   11710017
   CmdBuf = c1 c2                                                       11720017
                                                                        11730017
   Call MustBeBlank CmdBuf                                              11740017
                                                                        11750017
   Stmt.s.DELAY = strip(Stmt.s.DELAY)                                   11760017
   If Stmt.s.DELAY = '' Then Stmt.s.DELAY = 0                           11770017
   If verify( Stmt.s.DELAY, Number) > 0 Then Do                         11780017
      out.MSG = 'Invalid DELAY value in DOM command on line' i,         11790017
                ', expected: numeric value   found:' Stmt.s.DELAY       11800017
      Call PrintSyntaxError                                             11801017
      LASTCC = 12                                                       11801117
      End                                                               11801217
   If Stmt.s.DELAY > 1800 Then Do                                       11801317
      out.MSG = 'Invalid DELAY value in DOM command on line' i,         11801417
                ', expected: 0 <= DELAY < 1800   found:',               11801517
                Stmt.s.DELAY                                            11801617
      Call PrintSyntaxError                                             11801717
      LASTCC = 12                                                       11801817
      End                                                               11801917
                                                                        11802017
   Return 0                                                             11803017
                                                                        11804017
                                                                        11805017
ParseMAIL:                                                              11806017
                                                                        11807017
/*                                                                      11808017
     MAIL                                                               11809017
     FROM:                                                              11810017
     TO:                                                                11820017
     CC:                                                                11830017
     SUBJECT:                                                           11840017
     text line                                                          11850017
     text line                                                          11860017
     .                                                                  11870017
*/                                                                      11880017
   Do i = i+1 to SYSIN.0                                                11890017
      MAXCC = max(MAXCC, LASTCC)                                        11900017
      Call GetNextLine                                                  11910017
                                                                        11920017
      Select                                                            11930017
         When input = '' & i > SYSIN.0 Then Iterate                     11940017
         When left(input,1) = '*' Then Iterate                          11950017
                                                                        11960017
         When word1 = 'FROM:' Then Do                                   11970017
            Parse Var input . Stmt.s.MAILFROM                           11980017
            End                                                         11990017
                                                                        12000017
         When word1 = 'TO:' Then Do                                     12010017
            Parse Var input . Stmt.s.MAILTO                             12020017
            End                                                         12030017
                                                                        12040017
         When word1 = 'CC:' Then Do                                     12050017
            Parse Var input . Stmt.s.MAILCC                             12060017
            End                                                         12070017
                                                                        12080017
         When word1 = 'SUBJECT:' Then Do                                12090017
            Parse Var input . Stmt.s.SUBJECT                            12100017
            End                                                         12110017
                                                                        12120017
         When word1 = '.' Then Do                                       12130017
            If Stmt.s.MAILFROM = '' Then,                               12140017
               Stmt.s.MAILFROM = space('AOBATCH.'Glb.TIOCNJOB'.',       12150017
                                        Glb.TIOCPSTN'.'Glb.TIOCJSTN,    12160017
                                       '@AUA.COM',0)                    12170017
            Leave                                                       12180017
            End                                                         12190017
                                                                        12200017
         Otherwise                                                      12210017
         t = Stmt.s.TEXT.0 + 1                                          12220017
         Stmt.s.TEXT.t = input                                          12230017
         Stmt.s.TEXT.0 = t                                              12240017
         End                                                            12250017
      End                                                               12260017
   Return 0                                                             12270017
                                                                        12280017
                                                                        12290017
GetQString:                                                             12300017
                                                                        12310017
   /* extracts a QSTRING from Variable "input" */                       12320017
                                                                        12330017
   String = ''                                                          12340017
   input = strip(input)                                                 12350017
   dlm = left(input,1)                                                  12360017
   If dlm = "'" ! dlm = '"' Then Do                                     12370017
      dlm1 = 0                                                          12380017
      Do p = 2 to length(input)                                         12390017
         If substr(input,p,1) = dlm Then Do                             12400017
            If dlm1 = 0 Then Do                                         12410017
               dlm1 = 1                                                 12420017
               Iterate                                                  12430017
               End                                                      12440017
            End                                                         12450017
         Else Do                                                        12460017
            If dlm1 = 1 Then Leave                                      12470017
            End                                                         12480017
         String = String !! substr(input,p,1)                           12490017
         dlm1 = 0                                                       12500017
         End                                                            12510017
      If dlm1 = 0 Then Do                                               12520017
         out.MSG = 'Mis-matched delimiter in',                          12530019
                    Stmt.s.OPCODE,                                      12540017
                   'command on line' Stmt.s.LINENO                      12550017
         Call PrintSyntaxError                                          12560017
         LASTCC = 12                                                    12570017
         End                                                            12580017
      input = substr(input,p)                                           12590017
      End                                                               12600017
   Else Do                                                              12610017
      out.MSG = 'Invalid delimiter in',                                 12620017
                 Stmt.s.OPCODE,                                         12630017
                'command on line' Stmt.s.LINENO,                        12640017
                ', expected: '' or "   found:' dlm                      12650017
      Call PrintSyntaxError                                             12660017
      LASTCC = 12                                                       12670017
      End                                                               12680017
                                                                        12690017
   Return String                                                        12700017
                                                                        12710017
                                                                        12720017
VerifyCC: Procedure expose LASTCC MAXCC REPLY                           12730017
                                                                        12740017
   Parse arg op1 op op2                                                 12750017
   Interpret "If" op1 op "value('op2') Then c = 1; Else c = 0"          12760017
   Return c                                                             12770017
                                                                        12780017
                                                                        12790017
SetValue: Procedure expose Glb. MAXCC                                   12800017
                                                                        12810017
   Parse arg op1 op op2                                                 12820017
   old = value(op1, op2)                                                12830017
   Return old                                                           12840017
                                                                        12850017
                                                                        12860017
SortXCFGroup: Procedure expose PLXQUERY.                                12870017
                                                                        12880017
   If PLXQUERY.0 < 2 Then Return                                        12890017
   Do c = 1 to PLXQUERY.0                                               12900017
                                                                        12910017
      min.0 = c                                                         12920017
      min.1 = subword(PLXQUERY.c,1,1)                                   12930017
      min.2 = PLXQUERY.c                                                12940017
                                                                        12950017
      Do i = c+1 to PLXQUERY.0 Until c+1 = PLXQUERY.0                   12960017
         If subword(PLXQUERY.i,1,1) < min.1 Then Do                     12970017
            min.0 = i                                                   12980017
            min.1 = subword(PLXQUERY.i,1,1)                             12990017
            min.2 = PLXQUERY.i                                          13000017
            End                                                         13010017
         End                                                            13020017
                                                                        13030017
      /* swap current With lowest */                                    13040017
      If min.0 > c Then Do                                              13050017
         a = PLXQUERY.c                                                 13060017
         PLXQUERY.c = min.2                                             13070017
         i = min.0                                                      13080017
         PLXQUERY.i = a                                                 13090017
         End                                                            13100017
      End                                                               13110017
                                                                        13120017
   Return                                                               13130017
                                                                        13140017
                                                                        13150017
GetActiveCicsIds:                                                       13160017
                                                                        13170017
   Call PerformPLXQUERY                                                 13180017
   Call SortXCFGroup                                                    13190017
   CIDs = ''                                                            13191017
   Do p = 1 To PLXQUERY.0                                               13192017
      Parse Var PLXQUERY.p xcfmbr status system .                       13192117
      If status = 'ACTIVE' Then CIDs = CIDs xcfmbr                      13192217
      End                                                               13192317
   Return space(CIDs)                                                   13192417
                                                                        13192517
                                                                        13192617
Phase2: Procedure expose Glb. Src. Stmt. MAXCC LASTCC SOCKET. n         13192717
                                                                        13192817
   Parse arg lbound, hbound .                                           13192917
   If arg(2,'O') Then hbound = lbound                                   13193017
                                                                        13193117
   If trace() = 'I' Then Say 'Phase2' lbound'-'hbound                   13193217
                                                                        13193317
   Do s = lbound to hbound                                              13193417
      Select                                                            13193517
         When Stmt.s.OPCODE = 'IF' Then Do                              13193617
            c = VerifyCC(Stmt.s.OP1 Stmt.s.OP Stmt.s.OP2)               13193717
            Call PrintIf                                                13193817
            If c = 1 Then Do                                            13193917
               Call Phase2 s+1                                          13194017
               If Stmt.s.ELSE > 0 Then Call PrintElse                   13195017
               End                                                      13196017
            Else Do                                                     13197017
               If Stmt.s.ELSE > 0 Then Do                               13198017
                  Call PrintElse                                        13199017
                  Call Phase2 Stmt.s.ELSE                               13200017
                  End                                                   13201017
               End                                                      13202017
            If Stmt.s.NEXT > 0 Then s = Stmt.s.NEXT - 1                 13202117
                               Else s = hbound                          13202217
            End                                                         13202317
                                                                        13202417
         When Stmt.s.OPCODE = 'DO' Then Do                              13202517
            Call PrintDo                                                13202617
            n = n + 1                                                   13202717
            Call Phase2 s+1, Stmt.s.LAST                                13202817
            Call PrintEndDo                                             13202917
            s = Stmt.s.LAST + 1                                         13203017
            n = n - 1                                                   13203117
            End                                                         13203217
                                                                        13203317
         When Stmt.s.OPCODE = 'EXIT' Then Do                            13203417
            Call PrintExit                                              13203517
            Leave                                                       13203617
            End                                                         13203717
                                                                        13203817
         Otherwise                                                      13203917
         Call ExecuteStmt s                                             13204017
         End                                                            13205017
                                                                        13206017
      MAXCC = max(MAXCC, LASTCC)                                        13207017
      End                                                               13208017
                                                                        13209017
   MAXCC = max(MAXCC, LASTCC)                                           13210017
   If trace() = 'I' Then Say 'Phase2' lbound'-'hbound 'Exit'            13220017
   Return                                                               13230017
                                                                        13240017
                                                                        13250017
ExecuteStmt:                                                            13260017
                                                                        13270017
   Parse Arg s                                                          13280017
                                                                        13290017
   If trace() = 'I' Then,                                               13300017
   Say left('Exec',15) s subword(Stmt.s.CMDLINE,1,8)                    13310017
                                                                        13320017
   Glb.CmdCnt = Glb.CmdCnt + 1                                          13320117
                                                                        13320217
   Select                                                               13320317
      When Stmt.s.OPCODE = 'HELP' Then Do                               13320417
         Call PrintHeader Stmt.s.CMDLINE                                13320517
         Call PrintHelp                                                 13320617
         LASTCC = 0                                                     13320717
         End                                                            13320817
                                                                        13320917
      When Stmt.s.OPCODE = 'RESETRC' Then Do                            13321017
         Call PrintHeader Stmt.s.CMDLINE                                13322017
         Call PrintReset                                                13323017
         LASTCC = 0                                                     13324017
         MAXCC = 0                                                      13325017
         End                                                            13326017
                                                                        13327017
      When Stmt.s.OPCODE = 'SET' Then Do                                13328017
         Call PrintHeader Stmt.s.CMDLINE                                13329017
                                                                        13330017
         If Stmt.s.OP1 = 'HOSTNAME',                                    13340017
          ! Stmt.s.OP1 = 'PORT' Then Call PerformCleanup                13350017
                                                                        13360017
         If Stmt.s.OP1 = 'APPLID',                                      13370017
          & Stmt.s.OP2 = '*' Then Stmt.s.OP2 = GetActiveCicsIds()       13380017
                                                                        13390017
         OldValue = SetValue(Stmt.s.VNAME Stmt.s.OP Stmt.s.OP2)         13400017
         Call PrintSet                                                  13410017
         End                                                            13420017
                                                                        13430017
      When Stmt.s.OPCODE = 'NOP' Then Do                                13440017
         Call PrintNop                                                  13450017
         End                                                            13460017
                                                                        13470017
      When Stmt.s.OPCODE = 'APPLID' Then Do                             13480017
         Glb.Cid = Stmt.s.CID                                           13490017
         Glb.cCid = Glb.Cid                                             13500017
         Call PrintHeader Stmt.s.CMDLINE, Glb.Cid                       13510017
         If SecurityCheck(s) = 0 Then,                                  13520017
            LASTCC = PerformEXCI(Stmt.s.CID, Stmt.s.CMDLINE, '')        13530017
         End                                                            13540017
                                                                        13550017
      When Stmt.s.OPCODE = 'EXCI' Then Do                               13560017
         If Stmt.s.CID = '' Then Do                                     13570017
            If Glb.Cid >< '' Then Stmt.s.CID = Glb.CID                  13580017
            Else Do                                                     13590017
               Call PrintHeader Stmt.s.CMDLINE, ''                      13600017
               out.MSG = 'No CICS Applid available for ',               13610017
                          word(Stmt.s.CMDLINE,1) 'Command'              13620017
               Call PrintSyntaxError                                    13630017
               LASTCC = 12                                              13640017
               End                                                      13650017
            End                                                         13660017
         If Stmt.s.CID = '*' Then Do                                    13670017
            Stmt.s.CID = GetActiveCicsIds()                             13680017
            If Stmt.s.CID = '' Then Do                                  13690017
               Call PrintHeader Stmt.s.CMDLINE, ''                      13700017
               out.MSG = 'No CICS is currently active '                 13710017
               LASTCC = 0                                               13720017
               End                                                      13730017
            End                                                         13740017
         Do c = 1 To words(Stmt.s.CID)                                  13750017
            Glb.cCID = word(Stmt.s.CID,c)                               13760017
            Call PrintHeader Stmt.s.CMDLINE, Glb.cCid                   13770017
            If SecurityCheck(s) = 0 Then,                               13780017
               LASTCC = PerformEXCI(Glb.cCID,,                          13790017
                                    Stmt.s.CMDLINE,,                    13800017
                                    Stmt.s.OPTS)                        13810017
            MAXCC = max(MAXCC, LASTCC)                                  13820017
            Call PrintTrailer                                           13830017
            End                                                         13840017
         End                                                            13841017
                                                                        13842017
      When Stmt.s.OPCODE = 'AOM' Then Do                                13843017
         Call PrintHeader Stmt.s.CMDLINE                                13844017
         If SecurityCheck(s) = 0 Then,                                  13845017
            LASTCC = PerformAOM()                                       13846017
         Call PrintTrailer                                              13847017
         End                                                            13848017
                                                                        13849017
      When Stmt.s.OPCODE = 'CMD' Then Do                                13850017
         Call PrintHeader Stmt.s.CMDLINE                                13860017
         If SecurityCheck(s) = 0 Then,                                  13870017
            LASTCC = PerformCMD()                                       13880017
         Call PrintTrailer                                              13890017
         End                                                            13900017
                                                                        13901017
      When Stmt.s.OPCODE = 'RSM' Then Do                                13902017
         Call PrintHeader Stmt.s.CMDLINE                                13903017
         If SecurityCheck(s) = 0 Then,                                  13904017
            LASTCC = PerformRSM()                                       13905017
         Call PrintTrailer                                              13906017
         End                                                            13907017
                                                                        13908017
      When Stmt.s.OPCODE = 'TSO' Then Do                                13909017
         Call PrintHeader Stmt.s.CMDLINE                                13910017
         LASTCC = PerformTSO()                                          13920017
         Call PrintTrailer                                              13930017
         End                                                            13940017
                                                                        13950017
      When Stmt.s.OPCODE = 'WTO' Then Do                                13960017
         Call PrintHeader Stmt.s.CMDLINE                                13970017
         If SecurityCheck(s) = 0 Then,                                  13980017
            LASTCC = PerformWTO()                                       13990017
         Call PrintTrailer                                              14000017
         End                                                            14010017
                                                                        14020017
      When Stmt.s.OPCODE = 'WTOR' Then Do                               14030017
         Call PrintHeader Stmt.s.CMDLINE                                14040017
         If SecurityCheck(s) = 0 Then,                                  14050017
            LASTCC = PerformWTOR()                                      14060017
         Call PrintTrailer                                              14070017
         End                                                            14080017
                                                                        14081017
      When Stmt.s.OPCODE = 'DOM' Then Do                                14082017
         Call PrintHeader Stmt.s.CMDLINE                                14083017
         If SecurityCheck(s) = 0 Then,                                  14084017
            LASTCC = PerformDOM()                                       14085017
         Call PrintTrailer                                              14086017
         End                                                            14087017
                                                                        14088017
      When Stmt.s.OPCODE = 'SMS' Then Do                                14089017
         Call PrintHeader Stmt.s.CMDLINE                                14090017
         If SecurityCheck(s) = 0 Then,                                  14100017
            LASTCC = PerformSMS()                                       14110017
         Call PrintTrailer                                              14120017
         End                                                            14130017
                                                                        14140017
      When Stmt.s.OPCODE = 'MAIL' Then Do                               14150017
         Call PrintHeader Stmt.s.CMDLINE                                14160017
         If SecurityCheck(s) = 0 Then,                                  14170017
            LASTCC = PerformMAIL()                                      14180017
         Call PrintTrailer                                              14190017
         End                                                            14200017
                                                                        14210017
      Otherwise Do                                                      14220017
         Call PrintHeader input                                         14230017
         out.MSG = 'Error in Phase 2,',                                 14240017
                   'Command not recognized:' Stmt.s.OPCODE              14250017
         Call PrintSyntaxError                                          14260017
         LASTCC = 12                                                    14270017
         End                                                            14280017
      End                                                               14290017
                                                                        14300017
   MAXCC = max(MAXCC, LASTCC)                                           14310017
   Return                                                               14320017
                                                                        14330017
                                                                        14340017
SecurityCheck:                                                          14350017
                                                                        14360017
   Parse Arg s                                                          14370017
   LASTCC = 0                                                           14380017
   Entity = 'AOBATCH.'Stmt.s.OPCODE                                     14390017
   Select                                                               14400017
      When Stmt.s.OPCODE = 'APPLID' Then Do                             14410017
         Entity = 'AOBATCH.EXCI.'Stmt.s.CID'.APPLID'                    14420017
         End                                                            14430017
      When Stmt.s.OPCODE = 'CMD' Then Do                                14440017
         Entity = Entity'.'word(Stmt.s.CMDLINE,1)                       14450017
         End                                                            14460017
      When Stmt.s.OPCODE = 'EXCI' Then Do                               14470017
         Entity = Entity'.'Glb.cCID'.'word(Stmt.s.CMDLINE,1)            14480017
         End                                                            14490017
      When Stmt.s.OPCODE = 'AOM' Then Do                                14500017
         Entity = 'AOBATCH.EXEC.'word(Stmt.s.CMDLINE,2)                 14510017
         End                                                            14520017
      When Stmt.s.OPCODE = 'MAIL' Then Nop                              14530017
      When Stmt.s.OPCODE = 'RSM' Then Do                                14540017
         /* AOBATCH.RSM.STOP.resource */                                14550017
         Entity = Entity'.'word(Stmt.s.RSMCMD,2)'.'word(Stmt.s.RSMCMD,3)14560017
         End                                                            14570017
      When Stmt.s.OPCODE = 'SMS' Then Nop                               14580017
      When Stmt.s.OPCODE = 'WTO' Then Nop                               14590017
      When Stmt.s.OPCODE = 'WTOR' Then Do                               14600017
         End                                                            14610017
      Otherwise                                                         14620017
      Entity = ''                                                       14630017
      End                                                               14640017
                                                                        14650017
   If Entity = '' Then LASTCC = 0                                       14660017
   Else Do                                                              14670017
      Signal Off Error                                                  14680017
      "RACHECK NOMSG CLASS(FACILITY) ENTITY("Entity") ACCESS(READ)"     14690017
      LASTCC = RC                                                       14700017
/*%INCLUDE AO$EXCE */                                                   14710017
      Select                                                            14720017
         When LASTCC = -3 Then Do                                       14730017
            Say                                                         14740017
            Say 'AO/Batch is not running in TSO/E Environment!'         14750017
            LASTCC = 20                                                 14760017
            Signal StopProcessing                                       14770017
            End                                                         14780017
         When LASTCC = 4 Then Do                                        14790017
            Say                                                         14800017
            Say 'AO/Batch Security warning'                             14810017
            Say 'CLASS(FACILITY) PROFILE('Entity') is not protected'    14820017
            LASTCC = 0                                                  14830017
            End                                                         14840017
         When LASTCC >= 8 Then Do                                       14850017
            Say                                                         14860017
            Say 'AO/Batch Security violation'                           14870017
            Say '         User' USERID() 'has insufficient authority',  14880017
                'to CLASS(FACILITY) PROFILE('Entity')'                  14890017
            Say 'AO/Batch Request failed,  ',                           14900017
                'RC('LASTCC', 'SYSRACFRC', 'SYSRACFRS')'                14910017
            End                                                         14920017
         Otherwise                                                      14930017
         End                                                            14940017
      End                                                               14950017
   Return LASTCC                                                        14960017
                                                                        14970017
                                                                        14980017
PrintHeader:                                                            14990017
   Parse arg Command, .                                                 15000017
   If arg(2,'E') Then Glb.cCID = arg(2)                                 15010017
   Say copies('_',131)                                                  15020017
   line = 'AO/Batch from System Automation, by Christian Kulovits'      15030017
   line = right(line, 131)                                              15040017
   line = overlay(date() time(), line, 1)                               15050017
   If Stmt.s.OPCODE = 'EXCI',                                           15060017
    ! Stmt.s.OPCODE = 'APPLID' Then Do                                  15070017
      If Glb.cCID >< '' Then,                                           15080017
      line = overlay('Applid( 'left(Glb.cCID,8)' )', line, 25)          15090017
      End                                                               15100017
   If n > 0 Then indent = right(n,2,'0') copies(' ',n * 3)              15110017
            Else indent = copies(' ',8)                                 15120017
   Say line                                                             15130017
   Say                                                                  15140017
   If s > 0 Then indent = right(Stmt.s.LINENO,6,'0') indent             15150017
   bindent = copies(' ',length(indent))                                 15160017
   Say indent !! Command                                                15170017
   Return                                                               15180017
                                                                        15190017
PrintTrailer:                                                           15200017
   Say                                                                  15210017
   Say 'AO/Batch Request completed, RC('LASTCC')'                       15220017
   Return                                                               15230017
                                                                        15240017
PrintEnd:                                                               15250017
   Say                                                                  15260017
   Say 'AO/Batch from System Automation ended with',                    15270017
       'RC('MAXCC')'                                                    15280017
   Return                                                               15290017
                                                                        15300017
PrintStop:                                                              15310017
   Say                                                                  15320017
   Say 'AO/Batch from System Automation ended abnormally with',         15330017
       'RC('MAXCC')'                                                    15340017
   Return                                                               15350017
                                                                        15360017
PrintNoCMD:                                                             15370017
   Say                                                                  15380017
   Say 'No command processed, RC('MAXCC')'                              15390017
   Return                                                               15400017
                                                                        15410017
PrintAppl:                                                              15420017
   Parse Var out.1 l +2 v1 +8 v2 +4 v3 +6 v4 +8 v5 +8 v6 +4 v7 +6 .     15430017
   Say                                                                  15440017
   Say 'CICS Application ID is now set to' Glb.cCid                     15450017
   Say                                                                  15460017
   Say '     Running on System:' v1 '  Level' v3 '   SMF Id:' v2        15470017
   Say                                                                  15480017
   Say '               JobName:' v4                                     15490017
   Say '           Cics Applid:' v5 '  Level' v7 '    Sysid:' V6        15500017
   Say                                                                  15510017
   If Glb.HostName >< v1 Then Do                                        15520017
      OldValue = SetValue('Glb.HostName' '=' v1)                        15530017
      Say '     HOSTNAME changed from' OldValue 'to' v1                 15540017
      End                                                               15550017
   Return                                                               15560017
                                                                        15570017
                                                                        15580017
PrintCemt:                                                              15590017
   If left(out.1,length(in.1)) = in.1 Then Do                           15600017
      Say 'No response received'                                        15610017
      MAXCC = 8                                                         15620017
      Return                                                            15630017
      End                                                               15640017
                                                                        15650017
   NL = '15'x                                                           15660017
   Parse Var out.1 sf1 3 sf2 5 sf3 7 .                                  15670017
   TR.Length = c2d(sf1)                                                 15680017
   TR.MsgCount = c2d(sf2)                                               15690017
   TR.Severity = c2d(sf3)                                               15700017
   Say                                                                  15720017
   Say Trx 'Translate Stage:' right(TR.MsgCount,5),                     15730017
       'Message(s),  Severity('Tr.Severity')'                           15740017
   If TR.MsgCount > 0 Then Do                                           15750017
      TR.Msgs = substr(substr(out.1,7,TR.Length-6),2)                   15751019
      Do Until TR.Msgs = ''                                             15760017
         Parse Var TR.Msgs line (NL) TR.Msgs                            15770017
         Say line                                                       15780017
         End                                                            15790017
      End                                                               15800017
                                                                        15810017
   If TR.Severity < 8 ! (Trx = 'CEMT' & TR.Severity < 12) Then Do       15821022
      out.1 = substr(out.1,TR.Length+1)                                 15830017
      Parse Var out.1 sf1 3 sf2 5 sf3 7 .                               15840017
      EX.Length = c2d(sf1)                                              15850017
      EX.ResourceCount = c2d(sf2)                                       15860017
      EX.ErrorCode = c2d(sf3)                                           15870017
      Say Trx ' Execute Stage:' right(EX.ResourceCount,5),              15890017
          'Resource(s), Last Error('EX.ErrorCode')  ',                  15900017
           DFHEIMDS(EX.ErrorCode)                                       15910017
      Say                                                               15920017
      If EX.Length > 6 Then Do                                          15921022
         EX.Msgs = substr(substr(out.1,7,EX.Length-6),2)                15922022
         If wordpos('LIST',Option) > 0 Then Do Until EX.Msgs = ''       15930022
            Parse Var EX.Msgs line (NL) EX.Msgs                         15940022
            Say line                                                    15950022
            End                                                         15960022
         End                                                            15961022
      If EX.ErrorCode > 0 Then EX.Severity = 8                          15970017
                          Else EX.Severity = 0                          15980017
      MAXCC = max(TR.Severity, EX.Severity)                             15990017
      End                                                               16000017
   Else MAXCC = TR.Severity                                             16010017
   Return                                                               16020017
                                                                        16030017
PrintReset:                                                             16040017
   Say                                                                  16050017
   Say 'RESETRC done, highest Return Code was RC('MAXCC')'              16060017
   Return                                                               16070017
                                                                        16080017
PrintSet:                                                               16090017
   Say                                                                  16100017
   Say 'SET done,' Stmt.s.OP1 "changed from '"OldValue"'",              16110017
                                        "to '"Stmt.s.OP2"'"             16120017
   Return                                                               16130017
                                                                        16140017
PrintExit:                                                              16150017
   s = s + 1                                                            16160017
   Say                                                                  16170017
   Say 'AO/Batch processing stopping, 'xcc'('rcc')' op cc               16180017
   Return                                                               16190017
                                                                        16200017
PrintIf:                                                                16210017
   indent = right(Stmt.s.LINENO,6,'0'),                                 16220017
            right(n,2,'0') copies(' ',n * 3)                            16230017
   Say                                                                  16240017
   Say indent !! 'IF 'Stmt.s.OP1'('value(stmt.s.OP1)')' Stmt.s.OP,      16250017
                      Stmt.s.OP2 'THEN'                                 16260017
   Return                                                               16270017
                                                                        16280017
PrintElse:                                                              16290017
   indent = right(Stmt.s.ELSE,6,'0'),                                   16300017
            right(n,2,'0') copies(' ',n * 3)                            16310017
   Say                                                                  16320017
   Say indent !! 'ELSE'                                                 16330017
   Return                                                               16340017
                                                                        16350017
PrintNop:                                                               16360017
   indent = right(Stmt.s.LINENO,6,'0'),                                 16370017
            right(n,2,'0') copies(' ',n * 3)                            16380017
   Say indent !! Stmt.s.CMDLINE                                         16390017
   Return                                                               16400017
                                                                        16410017
PrintDo:                                                                16420017
   indent = right(Stmt.s.LINENO,6,'0'),                                 16430017
            right(n,2,'0') copies(' ',n * 3)                            16440017
   Say indent !! 'DO'                                                   16450017
   Return                                                               16460017
                                                                        16470017
PrintEndDo:                                                             16480017
   indent = right(Stmt.s.LAST,6,'0'),                                   16490017
            right(n,2,'0') copies(' ',n * 3)                            16500017
   Say indent !! 'END'                                                  16510017
   Return                                                               16520017
                                                                        16530017
PrintHelp:                                                              16540017
   HelpLine = 0                                                         16550017
   Do i = 1 To sourceline()                                             16560017
      Line = sourceline(i)                                              16570017
      If HelpLine = 1 Then Do                                           16580017
         If wordpos('</help>', Line) > 0 Then Leave                     16590017
         Say strip(Line, 'Trailing')                                    16600017
         End                                                            16610017
      Else Do                                                           16620017
         If wordpos('<help>', Line) > 0 Then Do                         16630017
            HelpLine = 1                                                16640017
            Iterate                                                     16650017
            End                                                         16660017
         End                                                            16670017
      End                                                               16680017
   If HelpLine = 0 Then Do                                              16690017
      Say 'Sorry, no help is currently available !'                     16700017
      Say                                                               16710017
      End                                                               16720017
   Return                                                               16730017
                                                                        16740017
PrintSyntaxError:                                                       16750017
                                                                        16760017
   Say                                                                  16770017
   Say strip(out.MSG)                                                   16780017
   Return                                                               16790017
                                                                        16800017
PrintEXCIError:                                                         16810017
                                                                        16820017
   Say                                                                  16830017
   Say 'External CICS Interface request failed,  ' strip(out.MSG)       16840017
   Say                                                                  16850017
   Say 'Application:' cs.applid                                         16860017
   Say '    Program:' cs.prog                                           16870017
   Say 'Transaction:' cs.tran                                           16880017
   Say '     Userid:' cs.userid                                         16890017
   Say                                                                  16900017
   Say '     Diagnose Data:' space(rcc)                                 16910017
   Say '  EXCI Flow Status:' out.DIDFLOW                                16920017
   v = strip(out.AC,,'0')                                               16930017
   If symbol('RXDPL.RCMAP.'v) = 'VAR' Then Do                           16940017
      v = substr(RXDPL.RCMAP.v,7)                                       16950017
      v = translate(v,' ','_')                                          16960017
      End                                                               16970017
   Else v = ''                                                          16980017
   Say '  EXCI Reason Code:' out.AC '    ' v                            16990017
   v = strip(out.RESP,,'0')                                             17000017
   If symbol('RXDPL.RCMAP.'v) = 'VAR' Then Do                           17010017
      v = substr(RXDPL.RCMAP.v,7)                                       17020017
      v = translate(v,' ','_')                                          17030017
      End                                                               17040017
   Else v = ''                                                          17050017
   Say '  EXEC Return Code:' out.RESP '    ' v                          17060017
   Say '  EXEC Reason Code:' out.RESP2                                  17070017
   Say '  EXEC  Abend Code:' out.ABEND                                  17080017
   Return                                                               17090017
                                                                        17100017
DFHEIMDS: Procedure                                                     17110017
   Parse Arg RC                                                         17120017
   MSG.0   = ''                                                         17131021
   MSG.1   = 'NOT FOUND'                                                17140017
   MSG.2   = 'CLASS NOT FOUND'                                          17150017
   MSG.3   = 'Error'                                                    17160017
   MSG.4   = 'BEGINS With DFH'                                          17170017
   MSG.5   = 'CHANGE INVALID'                                           17180017
   MSG.6   = 'CANNOT NEWCOPY'                                           17190017
   MSG.7   = 'NOT AUTHORIZED'                                           17200017
   MSG.8   = 'OPTION CONFLICT'                                          17210017
   MSG.9   = 'PRIORITY > 255'                                           17220017
   MSG.10  = 'NOT FOR CONSOLE'                                          17230017
   MSG.11  = 'PROGRAM NOT FOUND'                                        17240017
   MSG.12  = 'BROWSE Error'                                             17250017
   MSG.13  = 'INVALID ATI / TTI'                                        17260017
   MSG.14  = 'IS NOT INTRA'                                             17270017
   MSG.15  = 'OPEN/SWITCH FAIL'                                         17280017
   MSG.16  = 'SDUMP BUSY'                                               17290017
   MSG.17  = 'NOT SUCCESSFUL'                                           17300017
   MSG.18  = '0 > TRIGGER > 32767'                                      17310017
   MSG.19  = 'NOT FOR INDIRECT'                                         17320017
   MSG.20  = '0 > MAXIMUM > 999'                                        17330017
   MSG.21  = 'IS NOT EXTRA'                                             17340017
   MSG.22  = 'OPEN/CLOSE FAILED'                                        17350017
   MSG.23  = 'SDUMP SUPPRESSED'                                         17360017
   MSG.24  = 'BEGINS With C'                                            17370017
   MSG.25  = 'JACD I/O Error'                                           17380017
   MSG.26  = 'JACD LOGIC Error'                                         17390017
   MSG.27  = 'NOT FOR SMF'                                              17400017
   MSG.28  = 'ALREADY EXISTS'                                           17410017
   MSG.29  = 'CATALOG I/O Error'                                        17420017
   MSG.30  = '32 > MAXTASKS > 999'                                      17430017
   MSG.31  = 'NOT FOR REMOTE'                                           17440017
   MSG.32  = 'NOSTG DSALIMIT'                                           17450017
   MSG.33  = '0 > AGING > 65535'                                        17460017
   MSG.34  = 'AKP NOT IN SYSTEM'                                        17470017
   MSG.35  = 'MAXTASK < AMAXTASK'                                       17480017
   MSG.36  = 'NOT IN SYSTEM'                                            17490017
   MSG.37  = 'ENA/DISA FAILED'                                          17500017
   MSG.38  = '200 > AKP > 65535'                                        17510017
   MSG.39  = 'CATALOG FULL'                                             17520017
   MSG.40  = '2M > DSALIMIT > 16MB'                                     17530017
   MSG.41  = '1 > MAXACTIVE > 999'                                      17540017
   MSG.42  = 'INVALID DUMPCODE'                                         17550017
   MSG.43  = 'FAILING'                                                  17560017
   MSG.44  = '500 > RUN. > 2700000'                                     17570017
   MSG.45  = '100 > TIME > 3600000'                                     17580017
   MSG.46  = 'BAD TRANSACTION CLASS'                                    17590017
   MSG.47  = 'TIME < SCANDELAY'                                         17600017
   MSG.48  = 'CEILING REACHED'                                          17610017
   MSG.49  = '1 > MROBATCH > 255'                                       17620017
   MSG.50  = '10M > EDSALIMIT > 1G'                                     17630017
   MSG.51  = 'CLOSE FAILED'                                             17640017
   MSG.52  = 'NOT FOR BDAM'                                             17650017
   MSG.53  = 'CLOCK INOPERATIVE'                                        17660017
   MSG.54  = 'NOT VALID VTAM'                                           17670017
   MSG.55  = 'NOT FOR PATH'                                             17680017
   MSG.56  = 'OPEN FILE'                                                17690017
   MSG.57  = 'BEING CLOSED'                                             17700017
   MSG.58  = 'BEING IMMCLOSED'                                          17710017
   MSG.59  = '0 > SCANDELAY > 5000'                                     17720017
   MSG.60  = 'NOT FOR SNASVCMG'                                         17730017
   MSG.61  = 'NOT FOR THIS TASK'                                        17740017
   MSG.62  = 'NOT FOR YOUR TERM'                                        17750017
   MSG.63  = 'NOT FOR YOUR CU'                                          17760017
   MSG.64  = 'NOT FOR YOUR LINE'                                        17770017
   MSG.65  = 'Queue IS DISABLED'                                        17780017
   MSG.66  = 'NOSTG EDSALIMIT'                                          17790017
   MSG.67  = 'PARTIAL DUMP'                                             17800017
   MSG.68  = 'DDNAME NOT FOUND'                                         17810017
   MSG.69  = 'BEING ACQUIRED'                                           17820017
   MSG.70  = 'BEING FORCECLOSED'                                        17830017
   MSG.71  = 'NOT FOR HOLD PROG'                                        17840017
   MSG.72  = 'LOAD FAILED'                                              17850017
   MSG.73  = 'SDUMP FAILED'                                             17860017
   MSG.74  = 'NOT CLOSED'                                               17870017
   MSG.75  = 'NOT DISABLED'                                             17880017
   MSG.76  = 'CLOSE REQUESTED'                                          17890017
   MSG.77  = 'BEING OPENED'                                             17900017
   MSG.78  = 'BEING UNENABLED'                                          17910017
   MSG.79  = 'BEING DISABLED'                                           17920017
   MSG.80  = 'READY FOR RECOVER'                                        17930017
   MSG.81  = 'READY FOR DUMP'                                           17940017
   MSG.82  = 'START/SWITCH FAIL'                                        17950017
   MSG.83  = 'DLI NOT ACTIVE'                                           17960017
   MSG.84  = 'INVALID INTERVAL'                                         17970017
   MSG.85  = 'OUT & ACQ INVALID'                                        17980017
   MSG.86  = 'SEE MSG DFH3768'                                          17990017
   MSG.87  = 'SEE MSG DFH3786'                                          18000017
   MSG.88  = 'NOT FOR MAPSET'                                           18010017
   MSG.89  = 'SEE MSG DFH3771'                                          18020017
   MSG.90  = 'NOT FOR PARTITION'                                        18030017
   MSG.91  = 'SEE MSG DFH3773'                                          18040017
   MSG.92  = 'SEE MSG DFH3787'                                          18050017
   MSG.93  = 'SEE MSG DFH3775'                                          18060017
   MSG.94  = 'SEE MSG DFH3776'                                          18070017
   MSG.95  = 'SEE MSG DFH3777'                                          18080017
   MSG.96  = 'SEE MSG DFH3778'                                          18090017
   MSG.97  = 'SEE MSG DFH3779'                                          18100017
   MSG.98  = 'SEE MSG DFH3780'                                          18110017
   MSG.99  = 'SEE MSG DFH3781'                                          18120017
   MSG.100 = 'SEE MSG DFH3791'                                          18130017
   MSG.101 = 'ONLY FOR VTAM'                                            18140017
   MSG.102 = 'GOING OUT'                                                18150017
   MSG.103 = 'SPECIFY NUMBER'                                           18160017
   MSG.104 = 'NUMBER Error'                                             18170017
   MSG.105 = 'NEGPOLL INVALID'                                          18180017
   MSG.106 = '> 20000'                                                  18190017
   MSG.107 = 'INVALID ENDOFDAY'                                         18200017
   MSG.108 = 'MAX ! SHUTDOWN'                                           18210017
   MSG.109 = 'LINE DCB NOT OPEN'                                        18220017
   MSG.110 = 'JOURNAL NOT FOUND'                                        18230017
   MSG.111 = 'SET FAILED'                                               18240017
   MSG.112 = 'REMOVE FAILED'                                            18250017
   MSG.113 = 'REQUEST FAILED'                                           18260017
   MSG.114 = 'FILECOUNT > 0'                                            18270017
   MSG.115 = 'NOT OPEN'                                                 18280017
   MSG.116 = 'BACKOUT FAILED'                                           18290017
   MSG.117 = 'DAT X NOT READY'                                          18300017
   MSG.118 = '> MAXIMUM'                                                18310017
   MSG.119 = 'NOT LUC'                                                  18320017
   MSG.120 = 'PREV IRLM CLEANUP'                                        18330017
   MSG.121 = 'NO LOCAL DLI'                                             18340017
   MSG.122 = 'CONNECTION NOT ACQD'                                      18350017
   MSG.123 = 'IRLM REQUEST FAIL'                                        18360017
   MSG.124 = 'IN PROGRESS'                                              18370017
   MSG.125 = 'IRLM NOT UP YET'                                          18380017
   MSG.126 = 'NO IRLM SUPPORT'                                          18390017
   MSG.127 = 'ALREADY CONNECTED'                                        18400017
   MSG.128 = 'RESOURCE MISSING'                                         18410017
   MSG.129 = 'STATS MISSING'                                            18420017
   MSG.130 = 'IS SIT PARAMETER'                                         18430017
   MSG.131 = 'CANNOT LOAD PLT'                                          18440017
   MSG.132 = 'ALREADY EXISTS'                                           18450017
   MSG.133 = 'NO DATASET'                                               18460017
   MSG.134 = 'DLI I/F Error'                                            18470017
   MSG.135 = 'PURGE FAILED'                                             18480017
   MSG.136 = 'FILE IN USE'                                              18490017
   MSG.137 = 'ONLY FOR BDAM'                                            18500017
   MSG.138 = 'STOPPED'                                                  18510017
   MSG.139 = 'SEE MSG DFH3798'                                          18520017
   MSG.140 = 'PROGRAM IS URM'                                           18530017
   MSG.141 = 'IN USE'                                                   18540017
   MSG.142 = 'IN USE BY ICE'                                            18550017
   MSG.143 = 'IN USE BY PCT'                                            18560017
   MSG.144 = 'NOT RELEASED'                                             18570017
   MSG.145 = 'DELETE FAILED'                                            18580017
   MSG.146 = 'WORK PENDING'                                             18590017
   MSG.147 = 'NOT OUTSERVICE'                                           18600017
   MSG.148 = 'IN USE BY TCT'                                            18610017
   MSG.149 = 'AUTOINSTALLED'                                            18620017
   MSG.150 = 'IS ENABLED Exit'                                          18630017
   MSG.151 = 'INV DTRPROGRAM'                                           18640017
   MSG.152 = 'IN USE BY AID'                                            18650017
   MSG.153 = 'NOT FOR SESSION'                                          18660017
   MSG.154 = 'NOT FOR PIPELINE'                                         18670017
   MSG.155 = 'NOT DISCARDABLE'                                          18680017
   MSG.156 = 'NOT LOCAL SYSTEM'                                         18690017
   MSG.157 = 'NOT FOR SYSTEM'                                           18700017
   MSG.158 = 'NOT FOR MODEL'                                            18710017
   MSG.159 = 'NO ACTION'                                                18720017
   MSG.160 = 'CANNOT LOAD XLT'                                          18730017
   MSG.161 = 'ISC NOT DEFINED'                                          18740017
   MSG.162 = 'ALREADY ACTIVE'                                           18750017
   MSG.163 = 'JOURNAL NOT TAPE'                                         18760017
   MSG.164 = 'JOURNAL NOT SL'                                           18770017
   MSG.165 = 'NO BWO SUPPORT'                                           18780017
   MSG.166 = 'DSNB IS INVALID'                                          18790017
   MSG.167 = 'DSNB BDAM OR PATH'                                        18800017
   MSG.168 = 'UPDATE COUNT > 0'                                         18810017
   MSG.169 = 'DSN NOT SMS MGD'                                          18820017
   MSG.170 = 'BWO Error'                                                18830017
   MSG.171 = 'DFHTMP Error'                                             18840017
   MSG.172 = 'PRESET SIGNON ERR'                                        18850017
   MSG.173 = 'NOT FOR CPSVCMG'                                          18860017
   MSG.174 = 'PRM UNAVAILABLE'                                          18870017
   MSG.175 = 'NOT When XLN DONE'                                        18880017
   MSG.176 = 'INV PROGAUTOINST'                                         18890017
   MSG.177 = 'INV PROGAUTOCTLG'                                         18900017
   MSG.178 = 'INV PROGAUTOEXIT'                                         18910017
   MSG.179 = 'FREE NOT COMPLETE'                                        18920017
   MSG.180 = 'BEING RELEASED'                                           18930017
   MSG.181 = 'REUSE DEFINED'                                            18940017
   MSG.182 = 'UNBLOCKED DEFINED'                                        18950017
   MSG.183 = '16 < MAX. < 16777215'                                     18960017
   MSG.184 = 'FORMAT NOT VARBLE'                                        18970017
   MSG.185 = 'NO LSRPOOL'                                               18980017
   MSG.186 = 'NEVER OPENED'                                             18990017
   MSG.187 = 'INVALID FREQUENCY'                                        19000017
   MSG.188 = '1 > PURGET. > 1000000'                                    19010017
   MSG.189 = 'INVALID PSDINT'                                           19020017
   MSG.190 = 'NOT With XRF'                                             19030017
   MSG.191 = 'SETLOGON FAILURE'                                         19040017
   MSG.192 = 'BACK LEVEL VTAM'                                          19050017
   MSG.193 = 'ACB CLOSED'                                               19060017
   MSG.194 = 'RECOVERY Error'                                           19070017
   MSG.195 = 'DEFERRED'                                                 19080017
   MSG.196 = 'NOT FOR LOCAL SYS'                                        19090017
   MSG.197 = 'SEE MSG DFH3799'                                          19100017
   MSG.198 = 'ONLY FOR APPC'                                            19110017
   MSG.199 = 'ESM INACTIVE'                                             19120017
   MSG.200 = 'REGISTER Error'                                           19130017
   MSG.201 = 'DEREGISTER Error'                                         19140017
   MSG.202 = 'AIDS CANCELED'                                            19150017
   MSG.203 = 'ALREADY IN USE'                                           19160017
   MSG.204 = 'SUFFIX NOT FOUND'                                         19170017
   MSG.205 = 'INVALID SUFFIX'                                           19180017
   MSG.206 = 'NOT REQUIRED'                                             19190017
   MSG.207 = 'STILL CLOSING'                                            19200017
   MSG.208 = 'NO AIDS CANCELED'                                         19210017
   MSG.209 = 'INVALID IDLE'                                             19220017
   MSG.210 = 'NOT If IN RESYNC'                                         19230017
                                                                        19240017
   If RC > 210 Then Do                                                  19241021
      RC = 'unknown'                                                    19242021
      MSG.RC = 'unknown'                                                19243021
      End                                                               19244021
   Return MSG.RC                                                        19250017
                                                                        19260017
                                                                        19270017
PerformEXCI:                                                            19280017
                                                                        19290017
   MAXCC = 0                                                            19300017
   Parse Upper Arg CICSid, Command, Option                              19310017
   Trx = word(Command,1)                                                19320017
                                                                        19330017
   rcc = RXDPL('INIT')                                                  19340017
                                                                        19350017
   Drop cs.                                                             19360017
   cs.applid = CICSid                                                   19370017
   cs.prog = 'AOMEXCI'                                                  19380017
   cs.tran = 'CSMI'                                                     19390017
   cs.userid = userid()                                                 19400017
/*                                                                      19410017
    If a DPL request has been issued specifying a USERID parameter, the 19420017
    userid specified is subject to a surrogate user security if         19430017
    SURROGCHK=YES is specified in the EXCI options table, DFHXCOPT.  The19440017
    surrogate security check verifies whether the EXCI batch region's   19450017
    userid is authorized as a surrogate of the userid specified on the  19460017
    DPL call.                                                           19470017
                                                                        19480017
    If you want surrogate user checking, ensure that the EXCI batch     19490017
    region's userid has READ access to the profile userid.DFHEXCI in the19500017
    SURROGAT general resource class, where userid is the userid         19510017
    specified on the DPL call.                                          19520017
                                                                        19530017
    If you don't want surrogate user security checking, specify         19540017
    SURROGCHK=NO in the DFHXCOPT options table.                         19550017
*/                                                                      19560017
/* If cs.userid = 'CA7' Then cs.userid = 'AOM'*/                        19570017
                                                                        19580017
                                                                        19590017
   Drop in.                                                             19600017
   in.1 = ''                                                            19610017
   in.1 = overlay(Glb.TIOCNJOB, in.1, 1)                                19620017
   in.1 = overlay(Glb.TIOCPSTN, in.1, 9)                                19630017
   in.1 = overlay(Glb.TIOCJSTN, in.1, 17)                               19640017
   in.1 = overlay(copies('00'x,16), in.1, 25)                           19650017
   in.1 = overlay(Command, in.1, 43)                                    19660017
   in.1 = overlay(d2c(length(Command),2), in.1, 41)                     19670017
   in.0 = length(in.1)                                                  19680017
                                                                        19690017
   Drop out.                                                            19700017
   out.0 = 32500                                                        19710017
                                                                        19720017
   rcc = RXDPL('LINK', 'cs.', 'in.', 'out.')                            19730017
                                                                        19740017
   If symbol('out.DIDFLOW') = 'LIT' Then Do                             19750017
      out.DIDFLOW = 'N'                                                 19760017
      Parse Var rcc out.AC .                                            19770017
      out.RESP = 'n/a'                                                  19780017
      out.RESP2 = 'n/a'                                                 19790017
      out.ABEND = 'n/a'                                                 19800017
      out.MSG = ''                                                      19810017
      End                                                               19820017
                                                                        19830017
   If out.DIDFLOW = 'Y' Then Do                                         19840017
      If Trx = "APPLID" Then Call PrintAppl                             19850017
                        Else Call PrintCemt                             19860017
      End                                                               19870017
   Else Do /* out.DIDFLOW = 'N' */                                      19880017
      Call PrintEXCIError                                               19890017
      If out.AC = RXDPL.NO_CICS,                                        19900017
       ! out.AC = RXDPL.NO_CICS_IRC_STARTED,                            19900117
      Then MAXCC = 4                                                    19900217
      Else MAXCC = 16                                                   19900317
      End                                                               19900417
                                                                        19900517
   rcc = RXDPL('TERM')                                                  19900617
   Return MAXCC                                                         19900717
                                                                        19900817
                                                                        19900917
PerformAOM:                                                             19901017
                                                                        19902017
   Call PerformProlog                                                   19903017
   c = dlm !! Glb.TIOCNJOB                                              19904017
   c = c !! dlm !! 'n/a'                                                19905017
   c = c !! dlm !! Stmt.s.TEXT.0                                        19906017
   c = c !! dlm !! Stmt.s.TEXT.1                                        19907017
   c = c !! dlm                                                         19908017
   Call SockSendRequest "AOM ." c                                       19909017
   Call PerformEpilog                                                   19910017
   Return LASTCC                                                        19920017
                                                                        19930017
                                                                        19940017
PerformCMD:                                                             19950017
                                                                        19960017
   Call PerformProlog                                                   19970017
   c = dlm !! Glb.TIOCNJOB                                              19980017
   c = c !! dlm !! 'n/a'                                                19990017
   c = c !! dlm !! Stmt.s.TEXT.0                                        20000017
   c = c !! dlm !! Stmt.s.TEXT.1                                        20010017
   c = c !! dlm                                                         20020017
   Call SockSendRequest "CMD ." c                                       20030017
   Call PerformEpilog                                                   20040017
   Return LASTCC                                                        20050017
                                                                        20060017
                                                                        20070017
PerformRSM:                                                             20080017
                                                                        20090017
   Call PerformProlog                                                   20100017
   c = dlm !! Glb.TIOCNJOB                                              20110017
   c = c !! dlm !! 'n/a'                                                20120017
   c = c !! dlm !! Stmt.s.RSMCMD                                        20130017
   c = c !! dlm !! Stmt.s.ENV                                           20131017
   c = c !! dlm !! Stmt.s.TIMEOUT                                       20132017
   c = c !! dlm !! Stmt.s.SECONDS                                       20133017
   c = c !! dlm !! Stmt.s.DEFAULT !! dlm                                20134017
   Call SockSendRequest "RSM ." c                                       20135017
   Call PerformEpilog                                                   20136017
   Return LASTCC                                                        20137017
                                                                        20138017
                                                                        20139017
PerformTSO:                                                             20140017
                                                                        20150017
   x = outtrap('line.','*','CONCAT')                                    20160017
   Signal Off Error                                                     20170017
   Interpret 'Address TSO "'Stmt.s.TEXT.1'"'                            20180017
   LASTCC = RC                                                          20190017
/*%INCLUDE AO$EXCE */                                                   20200017
   x = outtrap('OFF')                                                   20210017
   Say                                                                  20220017
   Do l = 1 To Line.0                                                   20230017
      Say Line.l                                                        20240017
      End                                                               20250017
   Return LASTCC                                                        20260017
                                                                        20270017
                                                                        20280017
PerformWTO:                                                             20290017
                                                                        20300017
   Call PerformProlog                                                   20310017
   c = dlm !! Glb.TIOCNJOB                                              20320017
   c = c !! dlm !! 'n/a'                                                20330017
   c = c !! dlm !! Stmt.s.TEXT.0                                        20340017
   do t = 1 to Stmt.s.TEXT.0                                            20350017
      c = c !! dlm !! Stmt.s.TEXT.t                                     20360017
      If t > 1 Then Say bindent '   'Stmt.s.TEXT.t                      20370017
      End                                                               20380017
   c = c !! dlm                                                         20390017
   Call SockSendRequest "WTO ." c                                       20400017
   Call PerformEpilog                                                   20410017
   Return LASTCC                                                        20420017
                                                                        20421017
                                                                        20422017
PerformWTOR:                                                            20423017
                                                                        20423117
   Call PerformProlog                                                   20423217
   c = dlm !! Glb.TIOCNJOB                                              20423317
   c = c !! dlm !! 'n/a'                                                20423417
   c = c !! dlm !! Stmt.s.TEXT.0                                        20423517
   c = c !! dlm !! Stmt.s.TEXT.1                                        20423617
   c = c !! dlm !! Stmt.s.SECONDS                                       20423717
   c = c !! dlm !! Stmt.s.DEFAULT                                       20423817
   c = c !! dlm !! Stmt.s.VALID                                         20423917
   c = c !! dlm                                                         20424017
   Call SockSendRequest "WTOR ." c                                      20425017
   Call PerformEpilog                                                   20426017
   Parse Var Line . 'Reply to WTOR is;' REPLY .                         20427017
   Return LASTCC                                                        20428017
                                                                        20429017
                                                                        20430017
PerformDOM:                                                             20440017
                                                                        20450017
   Call PerformProlog                                                   20460017
   c = dlm !! Glb.TIOCNJOB                                              20470017
   c = c !! dlm !! 'n/a'                                                20480017
   c = c !! dlm !! Stmt.s.DELAY                                         20490017
   c = c !! dlm                                                         20500017
   Call SockSendRequest "DOM ." c                                       20510017
   Call PerformEpilog                                                   20520017
   Return LASTCC                                                        20530017
                                                                        20540017
                                                                        20550017
PerformSMS:                                                             20560017
                                                                        20570017
   Call PerformProlog                                                   20580017
   c = dlm !! Glb.TIOCNJOB                                              20590017
   c = c !! dlm !! 'n/a'                                                20600017
   c = c !! dlm !! Stmt.s.SMSNO                                         20610017
   c = c !! dlm !! Stmt.s.SMSTEXT !! dlm                                20620017
   Call SockSendRequest "SMS ." c                                       20630017
   Call PerformEpilog                                                   20640017
   Return LASTCC                                                        20650017
                                                                        20660017
                                                                        20670017
PerformMAIL:                                                            20680017
                                                                        20690017
   Say bindent'   From:' Stmt.s.MAILFROM                                20700017
   Say bindent'     To:' Stmt.s.MAILTO                                  20710017
   Say bindent'     Cc:' Stmt.s.MAILCC                                  20720017
   Say bindent'Subject:' Stmt.s.SUBJECT                                 20730017
   Call PerformProlog                                                   20740017
   c = dlm !! Glb.TIOCNJOB                                              20750017
   c = c !! dlm !! 'n/a'                                                20760017
   c = c !! dlm !! Stmt.s.MAILFROM                                      20770017
   c = c !! dlm !! Stmt.s.MAILTO                                        20780017
   c = c !! dlm !! Stmt.s.MAILCC                                        20790017
   c = c !! dlm !! Stmt.s.SUBJECT                                       20800017
   c = c !! dlm !! Stmt.s.TEXT.0                                        20810017
   do t = 1 to Stmt.s.TEXT.0                                            20820017
      c = c !! dlm !! Stmt.s.TEXT.t                                     20830017
      Say bindent'        ' Stmt.s.TEXT.t                               20840017
      End                                                               20850017
   c = c !! dlm                                                         20860017
   Call SockSendRequest "MAIL ." c                                      20870017
   Call PerformEpilog                                                   20880017
   Return LASTCC                                                        20890017
                                                                        20900017
                                                                        20910017
PerformPLXQUERY:                                                        20920017
                                                                        20930017
   Call PerformProlog                                                   20940017
   c = dlm !! Glb.TIOCNJOB                                              20950017
   c = c !! dlm !! 'n/a'                                                20960017
   c = c !! dlm !! 'PLXQUERY'                                           20970017
   c = c !! dlm !! 'GROUP'                                              20980017
   c = c !! dlm !! 'DFHIR000'                                           20990017
   c = c !! dlm                                                         21000017
   Call SockSendRequest "PLXQUERY ." c                                  21010017
   Call SockReceiveData                                                 21020017
   Parse Var RESULT LASTCC Packet                                       21030017
   If LASTCC = 0 Then Do                                                21040017
      Parse Var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data   21050017
      Parse Var Data dlm 2 Lines (dlm) Data                             21060017
                                                                        21070017
      Parse Var Data lLine (dlm) CC LASTCC (dlm) Data                   21080017
      Do i = 1 by 1 While length(Data) > 0                              21090017
         Parse Var Data lLine (dlm) Data                                21100017
         Parse Var Data PLXQUERY.i +(lLine) (dlm) Data                  21110017
         End                                                            21120017
      PLXQUERY.0 = i-1                                                  21130017
      End                                                               21140017
   Else Signal StopProcessing                                           21150017
   Return                                                               21160017
                                                                        21170017
                                                                        21180017
PerformProlog:                                                          21190017
                                                                        21200017
   If Socket.SocketId = '' Then Do                                      21210017
      LASTCC = SockInit()                                               21220017
      If LASTCC = 0 Then Do                                             21230017
         LASTCC = SockConnect(Glb.HostName, Glb.Port, 3 20)             21240017
         If LASTCC = 0 Then Do                                          21250017
            LASTCC = SockSendId()                                       21260017
            If LASTCC = 0 Then LASTCC = SockReceiveId()                 21270017
            End                                                         21280017
         End                                                            21290017
      If LASTCC > 0 Then Signal StopProcessing                          21300017
      End                                                               21310017
                                                                        21320017
   dlm = '00'x                                                          21330017
   Return                                                               21340017
                                                                        21350017
                                                                        21360017
PerformEpilog:                                                          21370017
   Call SockReceiveData                                                 21380017
   Parse Var RESULT LASTCC Packet                                       21390017
   If LASTCC = 0 Then Do                                                21400017
      Parse Var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data   21410017
      Parse Var Data dlm 2 Lines (dlm) Data                             21420017
                                                                        21430017
      i = 0                                                             21440017
      Say                                                               21450017
      If length(Data) > 0 Then Do                                       21460017
         Do While length(Data) > 0                                      21470017
            Parse Var Data lLine (dlm) Line (dlm) Data                  21480017
            If i = 0 Then Do                                            21490017
               i = 1                                                    21500017
               Parse Var Line CC LASTCC Line                            21510017
               If datatype(LASTCC) = 'CHAR' Then LASTCC = 12            21520017
               End                                                      21530017
            Say Line                                                    21540017
            End                                                         21550017
         End                                                            21560017
      Else Do                                                           21570017
         LASTCC = 16                                                    21580017
         Say 'No Response received from TCPIP server program'           21590017
         End                                                            21600017
      End                                                               21610017
   Else Signal StopProcessing                                           21620017
                                                                        21630017
/* Call SockSendRequest "DISCONNECT"                                    21640017
   Call SockDisconnect                                                  21650017
   Call SockTerminate */                                                21660017
   Return LASTCC                                                        21670017
                                                                        21680017
                                                                        21690017
PerformCleanup:                                                         21700017
                                                                        21710017
/* Teminate all existing EXCI connections */                            21720017
                                                                        21730017
/* Teminate Socket connection */                                        21740017
   If Socket.SocketId >< '' Then Do                                     21750017
      Call SockSendRequest "DISCONNECT"                                 21760017
      Call SockDisconnect                                               21770017
      Call SockTerminate                                                21780017
      End                                                               21790017
   Return                                                               21800017
                                                                        21810017
                                                                        21820017
                                                                        21830017
ProcessAfHost:                                                          21840017
   Call SYSVGET 'AOSYSID', 'AOTASK', 'AOSUBSYS', 'AOSMFID'              21850017
   Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOCONNM'                          21860017
                                                                        21870017
   If AOTTYPE = 'WTO' Then Do                                           21880017
      Return                                                            21890017
      End                                                               21900017
                                                                        21910017
   If AOTTYPE = 'CMD' ! AOTTYPE = 'TOD' Then Do                         21920017
      Parse Upper Var Arg arg1 arg2 arg3 arg4 arg5 arg6 .               21930017
                                                                        21940017
      If arg2 = '.' Then arg2 = ''                                      21950017
      activity = space(arg1 arg2)                                       21960017
                                                                        21970017
      Select                                                            21980017
/*%INCLUDE AO$HELP */                                                   21990017
                                                                        22000017
         When activity = 'START' Then Do                                22010017
            "TRAP DEL("Src.TrapId"*)"                                   22020017
            If arg3 = '' Then SrvPort = Glb.Port                        22030017
                         Else SrvPort = arg3                            22040017
            Signal Off Error                                            22050017
            "COMM STOP TYPE(TCPIP)",                                    22060017
                       "PORTNUMBER("SrvPort")"                          22070017
            "COMM START TYPE(TCPIP)",                                   22080017
                       "PORTNUMBER("SrvPort")",                         22090017
                       "AFPACKET(OFF)",                                 22100017
                       "CONNECT_EXEC("Src.Exec")"                       22110017
/*%INCLUDE AO$EXCE */                                                   22120017
            End                                                         22130017
                                                                        22140017
         When activity = 'ENABLE' Then Do                               22150017
            "TRAP CHANGE("Src.TrapId"*) ENABLE"                         22160017
            End                                                         22170017
                                                                        22180017
         When activity = 'DISABLE' Then Do                              22190017
            "TRAP CHANGE("Src.TrapId"*) DISABLE"                        22200017
            End                                                         22210017
                                                                        22220017
         When activity = 'MANAGE CONNECTION' Then Do                    22230017
            rc = COMADMIN('TAKE', arg4)                                 22240017
                                                                        22250017
            If RC = 0 Then Do                                           22260017
               Call ConnectionManager arg3, arg4, arg6                  22270017
               If RESULT > 0 Then Do                                    22271017
                  Data = 'Disconnected ...'                             22272017
                  Out.LinkId = ""                                       22273017
                  Out.dType = "DATARERR"                                22274017
                  Out.lReply = 0                                        22275017
                  Out.lData = length(Data)                              22276017
                                                                        22277017
                  Buffer = ''                                           22278017
                  Buffer = overlay(Out.LinkId,        Buffer, 1, 8)     22279017
                  Buffer = overlay(Out.dType,         Buffer, 9, 8)     22280017
                  Buffer = overlay(d2c(Out.lReply,2), Buffer, 17, 2)    22290017
                  Buffer = overlay(d2c(Out.lData,2),  Buffer, 19, 2)    22300017
                  Buffer = overlay(Data,              Buffer, 21)       22310017
                                                                        22320017
                  RC = COMSDRCV(arg4, Buffer, 'SEND')                   22330017
                  End                                                   22340017
               End                                                      22350017
            End                                                         22360017
                                                                        22370017
         When activity = 'STOP' Then Do                                 22380017
            "TRAP DEL("Src.TrapId"*)"                                   22390017
            If arg3 = '' Then SrvPort = Glb.Port                        22400017
                         Else SrvPort = arg3                            22410017
            Signal Off Error                                            22420017
            "COMM STOP TYPE(TCPIP)",                                    22430017
                       "PORTNUMBER("SrvPort")"                          22440017
/*%INCLUDE AO$EXCE */                                                   22450017
            End                                                         22460017
                                                                        22470017
         Otherwise                                                      22480017
         Queue "Exec" Src.Exec "does not support activity" activity     22490017
         End                                                            22500017
      End                                                               22510017
                                                                        22520017
   If AOTTYPE = 'COM' Then Do                                           22530017
                                                                        22540017
      Call GLBVGET 'AOMATNUM'                                           22550017
                                                                        22560017
      AOMATNUM = AOMATNUM                                               22570017
                                                                        22580017
      RC = COMSDRCV(,, 'RECEIVE',4096)                                  22590017
                                                                        22600017
      Packet = COMDATA.1                                                22610017
      Void = c2x(Packet)                                                22620017
      Parse Var Packet 1 In.LinkId,                                     22630017
                       9 In.dType,                                      22640017
                      17 In.lReply,                                     22650017
                      19 In.lSend,                                      22660017
                      21 Data                                           22670017
                                                                        22670117
      If a2e(In.dType) = 'ID' Then Do                                   22670217
         In.LinkId = a2e(In.LinkId)                                     22670317
         In.dType  = a2e(In.dType)                                      22670417
         In.lReply = reverse(In.lReply)                                 22670517
         In.lSend  = reverse(In.lSend)                                  22670617
         Data = a2e(Data)                                               22670717
         End                                                            22670817
                                                                        22670917
      In.lReply = c2d(In.lReply)                                        22671017
      In.lSend  = c2d(In.lSend)                                         22672017
                                                                        22673017
      If In.dType = 'ID' Then Do                                        22674017
         Parse Var Data . 'NAME=' Conn.Name ';' .                       22675017
         Parse Var Data . 'VERSION=' Conn.Version ';' .                 22676017
         Parse Var Data . 'MAINTENANCE=' Conn.Maint ';' .               22677017
         Parse Var Data . 'DATA=' Conn.DType ';' .                      22678017
         Parse Var Data . 'CLIENTID=' Conn.ConnId ';' .                 22679017
         Parse Var Data . 'REPLY=' Conn.Reply ';' .                     22680017
                                                                        22690017
         Select                                                         22700017
            When Conn.DType = 'EBCDIC' Then Nop                         22710017
            When Conn.DType = 'ASCII' Then Nop                          22720017
            When Conn.DType = '' Then Conn.DType = 'EBCDIC'             22730017
            Otherwise                                                   22740017
            Say "++ "Src.Exec": Invalid ID record, found DATA=" !!,     22750017
                                Conn.DType                              22760017
            Return 12                                                   22770017
            End                                                         22780017
                                                                        22781017
         Select                                                         22782017
            When Conn.Reply = 'YES' Then Nop                            22783017
            When Conn.Reply = 'NO' Then Nop                             22784017
            When Conn.Reply = '' Then Conn.Reply = 'NO'                 22785017
            Otherwise                                                   22786017
            Say "++ "Src.Exec": Invalid ID record, found REPLY=" !!,    22787017
                                Conn.Reply                              22788017
            Return 12                                                   22789017
            End                                                         22789117
                                                                        22789217
         If Conn.Reply = "YES" Then Do                                  22789317
            Data = "NAME="Src.Exec";" !!,                               22789417
                   "VERSION=1;" !!,                                     22789517
                   "MAINTENANCE=INITIAL," !!,                           22789617
                   " (c) Copyright Christian Kulovits 2003;" !!,        22789717
                   "DATA="Conn.DType";" !!,                             22789817
                   "REPLY=NO;"                                          22789917
                                                                        22790017
            Out.LinkId = In.LinkId                                      22800017
            Out.dType = "ID"                                            22810017
            Out.lReply = 0                                              22820017
            Out.lData = length(Data)                                    22830017
                                                                        22840017
            Buffer = ''                                                 22850017
            Buffer = overlay(Out.LinkId,        Buffer, 1, 8)           22860017
            Buffer = overlay(Out.dType,         Buffer, 9, 8)           22870017
            Buffer = overlay(d2c(Out.lReply,2), Buffer, 17, 2)          22880017
            Buffer = overlay(d2c(Out.lData,2),  Buffer, 19, 2)          22890017
            Buffer = overlay(Data,              Buffer, 21)             22900017
                                                                        22910017
            RC = COMSDRCV(, Buffer, 'SEND')                             22920017
            End                                                         22930017
                                                                        22940017
         Do 10                                                          22950017
            RC = COMADMIN('ASSIGN', Conn.ConnId)                        22960017
            If RC = 0 Then Leave                                        22970017
            "WAIT SECONDS(1)"                                           22980017
            End                                                         22990017
                                                                        23000017
        "TRAP ADD("Src.TrapId"CONN"AOMATNUM")",                         23010017
             "TOD(*)",                                                  23020017
             "ENABLE LOG",                                              23030017
             "ACTION('EX "Src.Exec" ''MANAGE CONNECTION "AOMATNUM,      23040017
                         Conn.ConnId In.Linkid Conn.DType"''')"         23050017
                                                                        23060017
         rc = COMADMIN('GIVE', Conn.ConnId, 30)                         23070017
                                                                        23080017
         End                                                            23090017
      End                                                               23100017
                                                                        23110017
/*%INCLUDE AO$INFO */                                                   23120017
   Return                                                               23130017
                                                                        23140017
                                                                        23150017
                                                                        23160017
ConnectionManager:                                                      23170017
                                                                        23180017
   Parse Arg MatNo, Conn.ConnId, Conn.DType                             23190017
                                                                        23200017
   Do Forever                                                           23210017
                                                                        23220017
      Packet = ''                                                       23230017
      In.lSend = 0                                                      23240017
      Do While length(Packet) < In.lSend + 20                           23250017
         RC = COMSDRCV(Conn.Connid,, 'RECEIVE',4096)                    23260017
         If RC = 0 Then Do                                              23270017
            Void = c2x(COMDATA.1)                                       23280017
            If Packet = '' Then Do                                      23290017
               Parse Var COMDATA.1 1 In.LinkId,                         23300017
                                   9 In.dType,                          23310017
                                  17 In.lReply,                         23320017
                                  19 In.lSend,                          23330017
                                  21 In.Data                            23340017
               If Conn.DType = "ASCII" Then Do                          23350017
                  In.LinkId = a2e(In.LinkId)                            23360017
                  In.dType  = a2e(In.dType)                             23370017
                  In.lReply = reverse(In.lReply)                        23380017
                  In.lSend  = reverse(In.lSend)                         23390017
                  In.Data   = a2e(In.Data)                              23391017
                  End                                                   23392017
               Packet = In.LinkId !!,                                   23393017
                        In.dType !!,                                    23394017
                        In.lReply !!,                                   23395017
                        In.lSend !!,                                    23396017
                        In.Data                                         23397017
               In.lSend  = c2d(In.lSend)                                23398017
               End                                                      23399017
            Else Do                                                     23400017
               If Conn.DType = "ASCII" Then COMDATA.1 = a2e(COMDATA.1)  23410023
               Packet = Packet !! COMDATA.1                             23420017
               End                                                      23430017
            End                                                         23440017
         Else Do                                                        23450017
            Say "++ COMSDRCV RECEIVE failed, RC="RC                     23460017
            Return 16                                                   23470017
            End                                                         23480017
         End                                                            23490017
                                                                        23500017
/*%INCLUDE AO$TRACE */                                                  23510017
                                                                        23520017
      Parse Var Packet 1 In.LinkId,                                     23530017
                       9 In.dType,                                      23540017
                      17 In.lReply,                                     23550017
                      19 In.lSend,                                      23560017
                      21 Data                                           23570017
      In.lReply = c2d(In.lReply)                                        23580017
      In.lSend  = c2d(In.lSend)                                         23590017
                                                                        23600017
      Parse Var Data arg1 arg2 .                                        23610017
                                                                        23620017
      If arg2 = '.' Then arg2 = ''                                      23630017
      activity = space(arg1 arg2)                                       23640017
                                                                        23650017
      Select                                                            23660017
                                                                        23670017
         When activity = 'CMD' Then Do                                  23680017
            Parse Var Data . . CBUF                                     23690017
            Parse Var CBUF dlm +1,                                      23700017
                           JobName (dlm),                               23710017
                           JobId (dlm),                                 23720017
                           Text.0 (dlm),                                23730017
                           Command (dlm),                               23740017
                           .                                            23750017
            l = 0                                                       23760017
            Call ExecCMD                                                23770017
            Line.0 = l                                                  23780017
            End                                                         23790017
                                                                        23800017
         When activity = 'AOM' Then Do                                  23810017
            Parse Var Data . . CBUF                                     23820017
            Parse Var CBUF dlm +1,                                      23830017
                           JobName (dlm),                               23840017
                           JobId (dlm),                                 23850017
                           Text.0 (dlm),                                23860017
                           Command (dlm),                               23870017
                           .                                            23880017
            l = 0                                                       23890017
            Call ExecAOM                                                23900017
            Line.0 = l                                                  23910017
            End                                                         23920017
                                                                        23930017
         When activity = 'RSM' Then Do                                  23940017
            Parse Var Data . . CBUF                                     23941017
            Parse Var CBUF dlm +1,                                      23942017
                           JobName (dlm),                               23943017
                           JobId (dlm),                                 23944017
                           Command (dlm),                               23945017
                           Environment (dlm),                           23946017
                           Timeout (dlm),                               23947017
                           Seconds (dlm),                               23948017
                           Default (dlm),                               23949017
                           .                                            23950017
            l = 0                                                       23960017
            Call ExecRSM Command,,                                      23970017
                         Environment,,                                  23980017
                         Timeout,,                                      23990017
                         Seconds,,                                      24000017
                         Default                                        24010017
            Line.0 = l                                                  24020017
            End                                                         24030017
                                                                        24040017
         When activity = 'WTO' Then Do                                  24050017
            Parse Var Data . . CBUF                                     24060017
            Parse Var CBUF dlm +1,                                      24070017
                           JobName (dlm),                               24080017
                           JobId (dlm),                                 24090017
                           Text.0 (dlm),                                24100017
                           Text                                         24110017
            l = 0                                                       24120017
            Call ExecWTO                                                24130017
            Line.0 = l                                                  24140017
            End                                                         24150017
                                                                        24160017
         When activity = 'WTOR' Then Do                                 24170017
            Parse Var Data . . CBUF                                     24180017
            Parse Var CBUF dlm +1,                                      24190017
                           JobName (dlm),                               24200017
                           JobId (dlm),                                 24210017
                           Text.0 (dlm),                                24220017
                           Text.1 (dlm),                                24230017
                           Seconds (dlm),                               24240017
                           Default (dlm),                               24250017
                           Valid (dlm),                                 24260017
                           .                                            24270017
            l = 0                                                       24280017
            Call ExecWTOR                                               24290017
            Line.0 = l                                                  24300017
            End                                                         24310017
                                                                        24320017
         When activity = 'DOM' Then Do                                  24330017
            Parse Var Data . . CBUF                                     24340017
            Parse Var CBUF dlm +1,                                      24350017
                           JobName (dlm),                               24360017
                           JobId (dlm),                                 24370017
                           DomDelay (dlm),                              24380017
                           .                                            24390017
            l = 0                                                       24400017
            Call ExecDOM DomDelay                                       24410017
            Line.0 = l                                                  24420017
            End                                                         24430017
                                                                        24440017
         When activity = 'SMS' Then Do                                  24450017
            Parse Var Data . . CBUF                                     24460017
            Parse Var CBUF dlm +1,                                      24470017
                           JobName (dlm),                               24480017
                           JobId (dlm),                                 24490017
                           Number (dlm),                                24500017
                           MsgText (dlm),                               24510017
                           .                                            24520017
            l = 0                                                       24530017
            Call ExecSMS Number, MsgText                                24540017
            Line.0 = l                                                  24550017
            End                                                         24560017
                                                                        24570017
         When activity = 'MAIL' Then Do                                 24580017
            Parse Var Data . . CBUF                                     24590017
            Parse Var CBUF dlm +1,                                      24600017
                           JobName (dlm),                               24610017
                           JobId (dlm),                                 24620017
                           Mailfrom (dlm),                              24630017
                           Mailto (dlm),                                24640017
                           Mailcc (dlm),                                24650017
                           Subject (dlm),                               24660017
                           Text.0 (dlm),                                24670017
                           Text                                         24680017
            l = 0                                                       24690017
            Call ExecMAIL                                               24700017
            Line.0 = l                                                  24710017
            End                                                         24720017
                                                                        24730017
         When activity = 'PLXQUERY' Then Do                             24740017
            Parse Var Data . . CBUF                                     24750017
            Parse Var CBUF dlm +1,                                      24760017
                           JobName (dlm),                               24770017
                           JobId (dlm),                                 24780017
                           Function (dlm),                              24790017
                           Parm1 (dlm),                                 24800017
                           Parm2 (dlm) .                                24810017
            l = 0                                                       24820017
            Call ExecPLXQUERY                                           24830017
            Line.0 = l                                                  24840017
            End                                                         24850017
                                                                        24860017
         When activity = 'DISCONNECT' Then Do                           24870017
            Call DOM 120                                                24880017
            Leave                                                       24890017
            End                                                         24900017
                                                                        24910017
         Otherwise                                                      24920017
         Line.0 = 1                                                     24930017
         Line.1 = "Exec" Src.Exec "does not support activity" activity  24940017
         End                                                            24950017
                                                                        24960017
      dlm = '00'x                                                       24970017
      COMReply = dlm !! Line.0 !! dlm                                   24980017
      Do l = 1 To Line.0                                                24990017
         Line.l = strip(Line.l,'T')                                     25000017
         COMReply = COMReply !! length(Line.l) !! dlm !! Line.l !! dlm  25010017
         End                                                            25020017
                                                                        25030017
      Out.LinkId = In.LinkId                                            25040017
      Out.dType = "DATARESP"                                            25050017
      Out.lReply = 0                                                    25060017
      Out.lData = length(COMReply)                                      25070017
                                                                        25080017
      Out.lReply = d2c(Out.lReply,2)                                    25090017
      Out.lData = d2c(Out.lData,2)                                      25090117
                                                                        25090217
      If Conn.DType = "ASCII" Then Do                                   25090317
         Out.LinkId = e2a(Out.LinkId)                                   25090417
         Out.dType = e2a(Out.dType)                                     25090517
         Out.lData = reverse(Out.lData)                                 25090617
         COMReply = e2a(COMReply)                                       25090717
         End                                                            25090817
                                                                        25090917
      Buffer = ''                                                       25091017
      Buffer = overlay(Out.LinkId, Buffer, 1, 8)                        25092017
      Buffer = overlay(Out.dType,  Buffer, 9, 8)                        25093017
      Buffer = overlay(Out.lReply, Buffer, 17, 2)                       25094017
      Buffer = overlay(Out.lData,  Buffer, 19, 2)                       25095017
      Buffer = overlay(COMReply,   Buffer, 21)                          25096017
                                                                        25097017
      Do While length(Buffer) > In.lReply                               25098017
         RC = COMSDRCV(Conn.Connid, left(Buffer,In.lReply), 'SEND')     25099017
         Buffer = substr(Buffer,In.lReply+1)                            25100017
         If RC > 0 Then Return 16                                       25110017
         End                                                            25120017
      RC = COMSDRCV(Conn.Connid, Buffer, 'SEND')                        25130017
      If RC > 0 Then Return 16                                          25140017
      End                                                               25150017
                                                                        25160017
   Return 0                                                             25170017
                                                                        25180017
                                                                        25190017
ExecCMD:                                                                25200017
                                                                        25210017
   l = 1                                                                25220017
   Resp.0 = 0                                                           25230017
   RC = REDIRECT("Resp.", "*")                                          25240017
   Call On Error Name ExecError                                         25250017
   "OPER '"Command"' RESP "                                             25260017
/*%INCLUDE AO$EXCE */                                                   25270017
   Line.1 = 'END 'RC                                                    25280017
   RC = REDIRECT("OFF")                                                 25290017
   Do r = 1 To Resp.0                                                   25300017
      l = l + 1                                                         25310017
      Line.l = Resp.r                                                   25320017
      End                                                               25330017
   Return                                                               25340017
                                                                        25350017
ExecError:                                                              25360017
   pad = 16   /* Pad size */                                            25370017
   pc  = "."  /* Pad character */                                       25380017
   Line.2 = left("Check method",pad,pc) "Exception condition detected." 25390017
   Line.3 = left("Exception type",pad,pc) condition("c")                25400017
   Line.4 = left("Source line #",pad,pc) SIGL                           25410017
   Line.5 = left("Source",pad,pc) strip(sourceline(SIGL),"t")           25420017
   Line.6 = left("Failed cmd",pad,pc) condition("d")                    25430017
   l = 6                                                                25440017
   Return                                                               25450017
                                                                        25460017
                                                                        25461017
ExecAOM:                                                                25462017
                                                                        25463017
   l = 1                                                                25464017
   Call On Error  Name ExecError                                        25465017
   Signal On Syntax Name ExecAOMSyntaxError                             25466017
   Interpret "Call" Command                                             25467017
   If symbol('RESULT') = 'VAR' Then Do                                  25468017
      RC = word(RESULT,1)                                               25469017
      If datatype(RC) = 'CHAR' Then RC = 4                              25470017
      End                                                               25480017
   Else RC = 4                                                          25490017
   Line.1 = 'END 'RC                                                    25500017
/*%INCLUDE AO$EXCE */                                                   25510017
/*%INCLUDE AO$EXCS */                                                   25511017
   Do i = 1 to queued()                                                 25512017
      l = l + 1                                                         25513017
      Parse Pull Line.l                                                 25514017
      End                                                               25515017
   Return                                                               25515117
                                                                        25515217
ExecAOMSyntaxError:                                                     25515317
   pad = 16   /* Pad size */                                            25515417
   pc  = "."  /* Pad character */                                       25515517
   Line.1 = 'END 'RC                                                    25515617
   Line.2 = left("Check method",pad,pc) "Exception condition detected." 25515717
   Line.3 = left("Exception type",pad,pc) condition("c")                25515817
   Line.4 = left("Source line #",pad,pc) SIGL                           25515917
   Line.5 = left("Source",pad,pc) strip(sourceline(SIGL),"t")           25516017
   Line.6 = left("Failed cmd",pad,pc) condition("d")                    25516117
   Line.7 = left("REXX error",pad,pc) RC !! "," errortext(RC)           25516217
   l = 7                                                                25516317
   Return                                                               25516417
                                                                        25516517
                                                                        25516617
ExecRSM:                                                                25516717
                                                                        25516817
   Parse Arg Command, Environment, Timeout, Seconds, Default            25516917
   Parse Upper Var Command . Activity Resource Options                  25517017
                                                                        25518017
   Select                                                               25519017
      When Environment = '*' Then Environment = AOSYSID                 25520017
      When Environment = ''  Then Environment = AOSYSID                 25530017
      When Environment = 'SY1' Then Nop                                 25540017
      When Environment = 'SY2' Then Nop                                 25550017
      When Environment = 'SY3' Then Nop                                 25560017
      When Environment = 'SY4' Then Nop                                 25570017
      When Environment = 'SY5' Then Nop                                 25580017
      Otherwise                                                         25590017
      l = l + 1                                                         25600017
      Line.l = 'ABEND 999  Invalid Environment' Environment             25610017
      Return                                                            25620017
      End                                                               25630017
                                                                        25640017
   RC = SHARVGET("SYSTEM","AOM.WTO.")                                   25650017
   RCF = word(Command,1)                                                25660017
                                                                        25670017
   Select                                                               25680017
      When Activity = 'START' Then Do                                   25690017
         Msg.Success = AOM.Wto.MsgPrefix'403I *RCF' Resource            25700017
         Msg.Failure = AOM.Wto.MsgPrefix'403E *RCF' Resource            25710017
         If Timeout = '' Then Call GetTimeout                           25720017
         End                                                            25730017
      When Activity = 'STOP' Then Do                                    25740017
         Msg.Success = AOM.Wto.MsgPrefix'404I *RCF' Resource            25750017
         Msg.Failure = AOM.Wto.MsgPrefix'404E *RCF' Resource            25760017
         If Timeout = '' Then Call GetTimeout                           25770017
         End                                                            25780017
      Otherwise Do                                                      25790017
         RC = REDIRECT("Resp.", "*")                                    25800017
         "OPER '"Command"' RESP "                                       25810017
         l = 1                                                          25820017
         Line.l = 'END 'RC                                              25830017
         RC = REDIRECT("OFF")                                           25840017
         Do r = 1 To Resp.0                                             25850017
            l = l + 1                                                   25860017
            Line.l = Resp.r                                             25870017
            End                                                         25880017
         Return                                                         25890017
         End                                                            25900017
      End                                                               25910017
/* Msg.Error = 'KAO02017 Resource' Resource */                          25920017
/*                                                                      25930017
KAO02013 Request STOP ignored. Resource T4 is unrecoverable and must be 25940017
reset. (KAORRCFF)                                                       25950017
   KAO02013 Request EVENT ignored. Resource TEST is unrecoverable       25960017
   and must be reset. (KAORREVF)                                        25970017
   KAO09010 Requested resource TEST1 not found.                         25980017
   KAO02017 Resource LLA already in START state. Event cancelled.       25990017
     (KAORRRSF)                                                         26000017
*/                                                                      26010017
/* KAO02017  = 'KAO02017 Resource' Resource */                          26020017
   KAO02017  = 'KAO02017 *' Resource                                    26030017
   Msg.Error = AOM.Wto.MsgPrefix'000E'                                  26040017
/* KAO02013  = 'KAO02013 * Resource' Resource */                        26050017
   KAO02013  = 'KAO02013 *' Resource                                    26060017
/* KAO09010  = 'KAO09010 Requested resource' Resource */                26070017
   KAO09010  = 'KAO09010 *' Resource                                    26080017
                                                                        26090017
/* KAO09048 Resource/Group name(TCICS44) is invalid. */                 26100017
   KAO09048  = 'KAO09048 * name('Resource')'                            26110017
                                                                        26120017
/* KAO09006 Function ..... not found. */                                26130017
                                                                        26140017
   Do Retry = 1 To 2                                                    26150017
      "WAIT WTO('"Msg.Success" *',",                                    26160017
               "'"Msg.Failure" *',",                                    26170017
               "'"KAO02017" *',",                                       26180017
               "'"Msg.Error" *',",                                      26190017
               "'"KAO02013" *',",                                       26200017
               "'"KAO09010" *',",                                       26210017
               "'"KAO09048" *')",                                       26220017
           "AFTER('OPER ''"Command"''')",                               26230017
           "SECONDS("Timeout")"                                         26240017
                                                                        26250017
      RC = GLBVGET('AOCASE')                                            26260017
                                                                        26270017
      Select                                                            26280017
         When AOCASE=1 Then Do                                          26290017
            l = l + 1                                                   26300017
            Line.l = 'END 0  Request completed successfully'            26310017
            End                                                         26320017
         When AOCASE=2 Then Do                                          26330017
            Text = "RSM Command '"RCF Activity Resource"' failed.",     26340017
                   "See AF/Operator log"                                26350017
            If Seconds > 0 Then Call PromptOperator 8, Text             26360017
            Else Do                                                     26370017
               l = l + 1                                                26380017
               Line.l = 'END 8 ' Text                                   26390017
               End                                                      26400017
            End                                                         26410017
         When AOCASE=3 Then Do                                          26420017
            l = l + 1                                                   26430017
            Line.l = 'END 4 ',                                          26440017
                 'Resource already in' Activity 'state.',               26450017
                 'Command cancelled'                                    26460017
            End                                                         26470017
         When AOCASE=4 Then Do                                          26480017
            l = l + 1                                                   26490017
            Line.l = 'END 20 ',                                         26500017
                 'Error in REXX Exec 'Src.Exec                          26510017
            End                                                         26520017
         When AOCASE = 5 Then Do                                        26530017
            Text = "RSM Command '"RCF Activity Resource"' failed.",     26540017
                   "Resource is unrecoverable"                          26550017
            If Retry = 1 Then Do                                        26560017
               RC=GLBVGET('AOWTTEXT')                                   26570017
               Parse Var AOWTTEXT . 'Resource' ResourceName .           26580017
               "WAIT WTO('KAO01104 *')",                                26590017
                    "AFTER('OPER ''"RCF" RESET "ResourceName" YES''')", 26600017
                    "SECONDS(30)"                                       26610017
               RC = GLBVGET('AOCASE')                                   26620017
               If AOCASE = 1 Then Iterate                               26630017
               End                                                      26640017
            If Seconds > 0 Then Call PromptOperator 8, Text             26650017
            Else Do                                                     26660017
               l = l + 1                                                26670017
               Line.l = 'END 8 ' Text                                   26680017
               End                                                      26690017
            End                                                         26700017
         When AOCASE=6 Then Do                                          26710017
            Text = "RSM Command '"RCF Activity Resource"' failed.",     26720017
                   "Resource not found"                                 26730017
            If Seconds > 0 Then Call PromptOperator 8, Text             26740017
            Else Do                                                     26750017
               l = l + 1                                                26760017
               Line.l = 'END 8 ' Text                                   26770017
               End                                                      26780017
            End                                                         26790017
         When AOCASE=7 Then Do                                          26800017
            Text = "RSM Command '"RCF Activity Resource"' failed.",     26810017
                   "Resource name is invalid"                           26820017
            If Seconds > 0 Then Call PromptOperator 8, Text             26830017
            Else Do                                                     26840017
               l = l + 1                                                26850017
               Line.l = 'END 8 ' Text                                   26860017
               End                                                      26870017
            End                                                         26880017
         When AOCASE=11 Then Do   /* time out */                        26890017
            Text = "RSM Command '"RCF Activity Resource,                26900017
                   "' has timed out on" date('E') "at" time()           26910017
            If Seconds > 0 Then Call PromptOperator 12, Text            26920017
            Else Do                                                     26930017
               l = l + 1                                                26940017
               Line.l = 'END 12 ' Text                                  26950017
               End                                                      26960017
            End                                                         26970017
         Otherwise                                                      26980017
         l = l + 1                                                      26990017
         Line.l = 'ABEND 999 ',                                         27000017
              'AOCASE' AOCASE 'not supported in REXX Exec'Src.Exec      27010017
         End                                                            27020017
      Leave                                                             27030017
      End                                                               27040017
                                                                        27041017
   Return                                                               27042017
                                                                        27043017
                                                                        27044017
GetTimeout:                                                             27045017
                                                                        27046017
   /* retrieve timeout value from RSM variables                         27047017
      This is the logic for non sysplex mode !!! */                     27048017
                                                                        27049017
   Qualifier = Options                                                  27050017
   w = wordpos(Qualifier,'PURGE')                                       27060017
   If w > 0 Then delword(Qualifier,w,1)                                 27070017
   w = wordpos(Qualifier,'FORCE')                                       27080017
   If w > 0 Then delword(Qualifier,w,1)                                 27090017
   w = wordpos(Qualifier,'INCLUDE')                                     27100017
   If w > 0 Then delword(Qualifier,w,1)                                 27110017
   w = wordpos(Qualifier,'BELOW')                                       27120017
   If w > 0 Then delword(Qualifier,w,1)                                 27130017
   w = wordpos(Qualifier,'ABOVE')                                       27131017
   If w > 0 Then delword(Qualifier,w,1)                                 27132017
                                                                        27133017
   If words(Qualifier) > 1 Then Qualifier = ''                          27134017
                                                                        27134117
   RC = SHARVGET("SYSTEM","šAFY_AC."AOSMFID"."Resource)                 27134217
   If RC = 0 Then Do                                                    27134317
      vv = value("šAFY_AC."AOSMFID"."Resource)                          27134417
      Parse Var vv dlm 2 Acnt (dlm) vv  /* number of activities */      27134517
      Do a = 1 To Acnt                                                  27134617
         If pos(dlm,vv) = 0 Then Do   /* emergency exit */              27134717
            Timeout=10                                                  27134817
            Leave                                                       27134917
            End                                                         27135017
         Parse Var vv          . (dlm),    /* activity process     */   27135117
                            ACT  (dlm),    /* activity             */   27135217
                            QUAL (dlm),    /* activity qualifier   */   27135317
                               . (dlm),    /* activity failure     */   27135417
                               . (dlm),    /* resource name        */   27135517
                               . (dlm),    /* activity success     */   27135617
                         Timeout (dlm),    /* activity timeout     */   27135717
                               . (dlm),    /* activity retry count */   27135817
                           AMcnt (dlm),    /* action message count */   27135917
                               . (dlm) vv                               27136017
         If space(Activity Qualifier) = space(ACT QUAL) Then Leave      27137017
         Do am = 1 To AMcnt                                             27138017
            Parse Var vv . (dlm) . (dlm) . (dlm) vv                     27138117
            End                                                         27138217
         End                                                            27138317
      End                                                               27138417
   Else Timeout = 10                                                    27138517
   Timeout = Timeout * 60                                               27138617
   Return                                                               27138717
                                                                        27138817
                                                                        27138917
ExecWTO:                                                                27139017
                                                                        27139117
   If Text.0 > 1 Then Do                                                27139217
      Z99W = 'Job' JobName', Jobno('JobId')',                           27139317
             'Connection('ConnId') Match('MatNo')'                      27139417
      RC = GLBVPUT("Z99W")                                              27139517
                                                                        27139617
      Z99W0 = Text.0                                                    27139717
      RC = GLBVPUT("Z99W0")                                             27139817
      Do i = 1 to Text.0                                                27139917
         Parse Var Text Text.i (dlm) Text                               27140017
         Call Value 'Z99W'i, Text.i                                     27141017
         RC = GLBVPUT("Z99W"i)                                          27141117
         Say Text.i                                                     27141217
         End                                                            27141317
                                                                        27141417
      "MLWTO Z99W WTONO(MSGID) ROUT(1) DESC(2,11,12) MSGID(AO/Batch)"   27141517
      End                                                               27141617
   Else Do                                                              27141717
      Parse Var Text Text.1 (dlm) .                                     27141817
      "WTO '"ZQUOTE(Text.1)"' WTONO(MSGID)",                            27141917
            "ROUT(1) DESC(2,11,12) MSGID(AO/Batch)"                     27142017
      End                                                               27143017
                                                                        27144017
   RC = GLBVGET("MSGID")                                                27145017
   If MsgId > 0 Then Do                                                 27146017
      Vname = "AOM.Exec."Src.Exec"."MatNo".WTONR"                       27147017
      RC = value(Vname,'')                                              27148017
      RC = SHARVGET("SYSTEM", Vname)                                    27149017
      Vvalue = space(value(Vname) MsgId)                                27150017
      RC = value(Vname, Vvalue)                                         27160017
      RC = SHARVPUT("SYSTEM", Vname)                                    27170017
      RC = '0 WTO NO('MsgId') issued'                                   27180017
      End                                                               27190017
   Else RC = 8                                                          27200017
   l = l + 1                                                            27210017
   Line.l = 'END 'RC                                                    27220017
   Do i = 1 to queued()                                                 27230017
      l = l + 1                                                         27240017
      Parse Pull Line.l                                                 27250017
      End                                                               27260017
                                                                        27270017
   Return                                                               27280017
                                                                        27290017
                                                                        27300017
ExecWTOR:                                                               27310017
                                                                        27320017
   WTOR.status = '?'                                                    27330017
   Do Until WTOR.status = 'ok'                                          27340017
      "WTOR '"ZQUOTE(Text.1)"'",                                        27350017
            "MSGID(AO/Batch)",                                          27360017
            "ROUT(1)",                                                  27370017
            "DESC(2)",                                                  27380017
            "REPLY(REPLY)",                                             27390017
            "TIMEOUT("Seconds",'TIMEOUT')"                              27400017
                                                                        27410017
      Call GLBVGET 'REPLY'                                              27420017
      Upper REPLY                                                       27430017
                                                                        27440017
      If REPLY = 'TIMEOUT' Then Do                                      27450017
         WRC = 4                                                        27460017
         REPLY = DEFAULT                                                27470017
         WTOR.status = 'ok'                                             27480017
         End                                                            27490017
      Else Do                                                           27500017
         If wordpos(REPLY, VALID) > 0 Then Do                           27510017
            WTOR.status = 'ok'                                          27520017
            WRC = 0                                                     27530017
            End                                                         27540017
         Else Do                                                        27550017
            "WTO 'Invalid Reply, valid is "VALID"'",                    27560017
                 "MSGID(AO/Batch)",                                     27570017
                 "ROUT(1)"                                              27580017
            End                                                         27590017
         End                                                            27600017
      End                                                               27610017
   l = l + 1                                                            27620017
   Line.l = 'END 'WRC 'Reply to WTOR is;'REPLY                          27630017
   Return                                                               27640017
                                                                        27650017
                                                                        27660017
ExecDOM:                                                                27670017
   Parse arg DomDelay                                                   27680017
   Call DOM DomDelay                                                    27690017
   l = l + 1                                                            27700017
   Line.l = 'END 0'                                                     27710017
   Do i = 1 to queued()                                                 27720017
      l = l + 1                                                         27730017
      Parse Pull Line.l                                                 27740017
      End                                                               27750017
                                                                        27760017
   Return                                                               27770017
                                                                        27780017
                                                                        27790017
ExecSMS:                                                                27800017
   Parse Arg Number, MsgText                                            27810017
   If pos('&',MsgText) > 0 Then Do                                      27820017
      Call GetSymbols                                                   27830017
      MsgText = SubSymbols(MsgText)                                     27840017
      End                                                               27850017
   RC = aom$sms(Number MsgText)                                         27860017
   Select                                                               27870017
      When RC = 'Y' Then RC = 0                                         27880017
      When RC = 'N' Then RC = 8                                         27890017
      Otherwise                                                         27900017
      RC = 16                                                           27910017
      End                                                               27920017
   l = l + 1                                                            27930017
   Line.l = 'END 'RC                                                    27940017
   Do i = 1 to queued()                                                 27950017
      l = l + 1                                                         27960017
      Parse Pull Line.l                                                 27970017
      End                                                               27980017
                                                                        27990017
   Return                                                               28000017
                                                                        28010017
                                                                        28020017
ExecMAIL:                                                               28030017
                                                                        28040017
   Call GetSymbols                                                      28041017
   Say 'MAIL'                                                           28042017
   Say 'From:' Mailfrom                                                 28043017
   Say '  To:' Mailto                                                   28044017
   Say '  Cc:' Mailcc                                                   28045017
   Subject = SubSymbols(Subject)                                        28046017
   Say '     ' Subject                                                  28047017
   Do i = 1 to Text.0                                                   28048017
      Parse Var Text Text.i (dlm) Text                                  28049017
      Text.i = SubSymbols(Text.i)                                       28050017
      Queue Text.i                                                      28060017
      Say '      ' Text.i                                               28070017
      End                                                               28080017
                                                                        28090017
   RC = aom$smtp(Mailfrom, Mailto, Mailcc, Subject, 'QUEUE')            28100017
   Say '  RC:' RC                                                       28110017
                                                                        28120017
   l = l + 1                                                            28130017
   Line.l = 'END 'RC                                                    28140017
   Do i = 1 to queued()                                                 28150017
      l = l + 1                                                         28160017
      Parse Pull Line.l                                                 28170017
      End                                                               28180017
                                                                        28190017
   Return                                                               28200017
                                                                        28210017
                                                                        28220017
ExecPLXQUERY:                                                           28230017
                                                                        28240017
   Parm1 = "'"Parm1"'"                                                  28250017
   If Parm2 >< '' Then Parm2 = ",'"Parm2"'"                             28260017
   Interpret 'RC = 'Function'(' Parm1 Parm2 ')'                         28270017
   l = 1                                                                28280017
   Line.l = 'END 'RC                                                    28290017
   Do p = 1 To PLXQUERY.0                                               28300017
      l = l + 1                                                         28310017
      Line.l = PLXQUERY.p                                               28320017
      End                                                               28330017
   Return                                                               28340017
                                                                        28350017
                                                                        28360017
PromptOperator:                                                         28370017
                                                                        28380017
   Parse Arg ReturnCode, Text.2                                         28390017
                                                                        28400017
/* If AOTTYPE = 'COM' Then Do                                           28410017
      COMReply = 'PROMPT' ReturnCode Text.2                             28420017
      Return                                                            28430017
      End */                                                            28440017
                                                                        28450017
   Text.1 = "Automation failed for job" JobName JobId                   28460017
   Text.3 = "Should Job" JobName JobId "fail? "                         28470017
   Text.W = Text.3 "(Yes/No)"                                           28480017
   Text.3 = Text.3 "(Yes/No/Wait);   "Default" after "Seconds" secs"    28490017
                                                                        28500017
   Do i = 1 to 2                                                        28510017
      "WTO '"ZQUOTE(Text.i)"'",                                         28520017
           "MSGID(!AOM001E)",                                           28530017
           "WTONO(WTONO)",                                              28540017
           "ROUT(1)",                                                   28550017
           "DESC(2)"                                                    28560017
      Call GLBVGET 'WTONO'                                              28570017
      WTONO.i = WTONO                                                   28580017
      End                                                               28590017
                                                                        28600017
   WTOR.status = '?'                                                    28610017
   Do Until WTOR.status = 'ok'                                          28620017
      "WTOR '"Text.3"'",                                                28630017
            "MSGID(!AOM001A)",                                          28640017
            "ROUT(1)",                                                  28650017
            "DESC(2)",                                                  28660017
            "REPLY(REPLY)",                                             28670017
            "TIMEOUT("Seconds",'TIMEOUT')"                              28680017
                                                                        28690017
      Call GLBVGET 'REPLY'                                              28700017
      Upper REPLY                                                       28710017
                                                                        28720017
      REPLY = left(REPLY,1)                                             28730017
      If REPLY = 'T' Then Do                                            28740017
         TEXT.4 = 'by Operator Prompt Timeout'                          28750017
         REPLY = Default                                                28760017
         End                                                            28770017
      Else TEXT.4 = 'by Operator request'                               28780017
                                                                        28781017
      Select                                                            28782017
         When REPLY = 'Y' Then Do                                       28783017
            WTOR.status = 'ok'                                          28784017
            l = l + 1                                                   28785017
            Line.l = 'END 8  Failed' Text.4                             28786017
            End                                                         28787017
         When REPLY = 'N' Then Do                                       28788017
            WTOR.status = 'ok'                                          28789017
            l = l + 1                                                   28790017
            Line.l = 'END 4  Completed' Text.4                          28800017
            End                                                         28810017
         When REPLY = 'W' Then Do                                       28820017
            Do Until WTOR.status = 'ok'                                 28830017
               "WTOR '"Text.W"'",                                       28840017
                     "MSGID(!AOM001A)",                                 28850017
                     "ROUT(1)",                                         28860017
                     "DESC(2)",                                         28870017
                     "REPLY(REPLY)"                                     28880017
                                                                        28890017
               Call GLBVGET 'REPLY'                                     28900017
               Upper REPLY                                              28910017
                                                                        28920017
               REPLY = left(REPLY,1)                                    28930017
               Select                                                   28940017
                  When REPLY = 'Y' Then Do                              28950017
                     WTOR.status = 'ok'                                 28960017
                     l = l + 1                                          28970017
                     Line.l = 'END 8  Failed by Operator request'       28980017
                     End                                                28990017
                  When REPLY = 'N' Then Do                              29000017
                     WTOR.status = 'ok'                                 29010017
                     l = l + 1                                          29020017
                     Line.l = 'END 4  Completed by Operator request'    29030017
                     End                                                29040017
                  Otherwise                                             29050017
                  "WTO 'Invalid Reply'",                                29060017
                       "MSGID(!AOM000I)",                               29070017
                       "ROUT(1)"                                        29080017
                  End                                                   29090017
               End                                                      29100017
            End                                                         29110017
         Otherwise                                                      29120017
         "WTO 'Invalid Reply'",                                         29130017
              "MSGID(!AOM000I)",                                        29140017
              "ROUT(1)"                                                 29150017
         End                                                            29160017
      End                                                               29170017
   Do i = 1 to 2                                                        29180017
      "DOM" WTONO.i                                                     29190017
      End                                                               29200017
                                                                        29210017
   Return                                                               29220017
                                                                        29230017
                                                                        29240017
DOM:                                                                    29250017
                                                                        29260017
   Parse Arg DomDelay                                                   29270017
                                                                        29280017
   Vname = "AOM.Exec."Src.Exec"."MatNo".WTONR"                          29290017
   RC = SHARVGET("SYSTEM", Vname)                                       29300017
   If RC = 0 Then Do                                                    29310017
      Do i = 1 To Words(value(Vname))                                   29320017
         MsgId =  word(value(Vname),i)                                  29330017
         If DomDelay > 0 Then Do                                        29340017
            "TRAP ADD(DOM#"MsgId")",                                    29350017
               "TOD("ZSECONDS(DomDelay)")",                             29360017
               "ACTION('DOM" MsgId"')"                                  29370017
            End                                                         29380017
         Else Do                                                        29390017
            "DOM" MsgId                                                 29400017
            Queue 'DOM ('MsgId') done, RC='RC                           29410017
            End                                                         29420017
         End                                                            29430017
      RC = SHARVDEL("SYSTEM", Vname)                                    29440017
      End                                                               29450017
   Return                                                               29460017
                                                                        29470017
                                                                        29480017
GetSymbols: Procedure Expose Symbol.                                    29490017
                                                                        29500017
   SysSym = RxSysSym()                                                  29510017
   Symbol.0 = 0                                                         29520017
   If length(SysSym) > 0 Then Do                                        29530017
      Parse Var SysSym NL 2 SysSym                                      29530117
      Do i = 1 By 1 Until length(SysSym) = 0                            29530217
         Parse Var SysSym dlm 2 '&' Symbol.i.Name '.',                  29530317
                         (dlm)  Symbol.i.Value (NL) SysSym              29530417
         Symbol.0 = Symbol.0 + 1                                        29530517
         End                                                            29530617
      End                                                               29530717
                                                                        29530817
   AoVars = RxAoVars()                                                  29530917
   If length(AoVars) > 0 Then Do                                        29531017
      Parse Var AoVars NL 2 AoVars                                      29531117
      Do i = Symbol.0 +1 By 1 Until length(AoVars) = 0                  29531217
         Parse Var AoVars dlm 2 '&' Symbol.i.Name '.',                  29531317
                         (dlm)  Symbol.i.Value (NL) AoVars              29531417
         Symbol.0 = Symbol.0 + 1                                        29531517
         End                                                            29531617
      End                                                               29531717
   Return                                                               29531817
                                                                        29531917
                                                                        29532017
SubSymbols: Procedure Expose Symbol.                                    29533017
                                                                        29533117
   SrcLine = arg(1)                                                     29533217
                                                                        29533317
   AlphaNum = 'abcdefghijklmnopqrstuvwxyz„”á' !! ,                     29533417
              'ABCDEFGHIJKLMNOPQRSTUVWXYZŽ™š' !! ,                      29533517
              '0123456789'                                              29533617
                                                                        29533717
   NewLine = ''                                                         29533817
   Do until length(SrcLine) = 0                                         29533917
      p = pos('&',SrcLine)                                              29534017
      If p > 0 Then Do                                                  29534117
         NewLine = NewLine !! left(SrcLine,p-1)                         29534217
         SrcLine = substr(SrcLine,p+1)                                  29534317
         If substr(SrcLine,1,1) = '&' Then Do                           29534417
            NewLine = NewLine !! left(SrcLine,1)                        29534517
            SrcLine = substr(SrcLine,2)                                 29534617
            End                                                         29534717
         Else Do                                                        29534817
            dlm = verify(SrcLine,AlphaNum,'N')                          29534917
            If dlm = 0 Then Do                                          29535017
               dlm = length(SrcLine)                                    29535117
               VarName = translate(SrcLine)                             29535217
               End                                                      29535317
            Else VarName = translate(left(SrcLine,dlm-1))               29535417
            If dlm < length(SrcLine),                                   29535517
             & substr(SrcLine,dlm,1) >< '.' Then dlm = dlm - 1          29535617
            subst = 0                                                   29535717
            Do s = 1 to Symbol.0                                        29535817
               If VarName = Symbol.s.Name Then Do                       29535917
                  NewLine = NewLine !! Symbol.s.Value                   29536017
                  SrcLine = substr(SrcLine,dlm+1)                       29536117
                  subst = 1                                             29536217
                  Leave                                                 29536317
                  End                                                   29536417
               End                                                      29536517
            If subst = 0 Then Do                                        29536617
               NewLine = NewLine !! '&'VarName                          29536717
               SrcLine = substr(SrcLine,dlm+1)                          29536817
               End                                                      29536917
            End                                                         29537017
         End                                                            29537117
      Else Do                                                           29537217
         NewLine = NewLine !! SrcLine                                   29537317
         SrcLine = ''                                                   29537417
         End                                                            29537517
      End                                                               29537617
   Return NewLine                                                       29537717
                                                                        29537817
                                                                        29537917
/*%INCLUDE AO$SOCK  */                                                  29538017
                                                                        29539017
/*%INCLUDE AO$ERROR */                                                  29540017
                                                                        29550017
