/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.19  2009.05.14   01:09:21.327537 */             00031018
/*                                                                      00032000
<help>                                                                  00033000
                                                                        00034000
   AO/Batch from System Automation, by Christian Kulovits               00035000
                                                                        00036000
   Automated Operation from Batch                                       00037000
   AOB is the Batch Interface to AF/Operator.                           00038000
   Enables and processes requests from Batch Jobs.                      00039000
                                                                        00040000
   Available activities                                                 00050000
      START                                                             00060000
      ENABLE                                                            00070000
      DISABLE                                                           00080000
      MANAGE CONNECTION                                                 00090000
      STOP                                                              00100000
                                                                        00110000
                                                                        00120000
                                                                        00130000
   Use "AO/Batch from System Automation" to issue automation            00140000
   requests to System Automation from Batch Jobs.                       00150000
   AO/Batch uses the External CICS interface available with             00160000
   CICS/ESA 4.1 to issue CICS CEMT and CEDA commands from Batch         00170000
   jobs.                                                                00180000
                                                                        00190000
   Return codes may be set when a command can not be processed so       00200000
   subsequent job steps can automatically be bypassed.                  00210000
                                                                        00220000
                                                                        00230000
   Valid Parameter                                                      00240000
                                                                        00250000
      LOGO     Display copyright information                            00260000
      NOLOGO   Suppress copyright information                           00260100
      TRACE    Write RXDPL trace information                            00260200
      NOTRACE  Do not write any RXDPL trace information                 00260300
      DEBUG    Write REXX trace information                             00260400
      NODEBUG  Do not write any REXX trace information                  00260500
      SCAN     Syntax check without execution of commands               00260603
      NOSCAN   Normal processing, scan and execute commands             00260703
      ?        Display detailed information and terminate               00260803
                                                                        00260903
                                                                        00261003
   Valid Commands                                                       00261103
                                                                        00261203
      Pass any command for processing to file SYSIN.  You can           00262000
      enter one ore more commands. Data from column 73 to column        00263000
      80 is ignored.                                                    00264000
                                                                        00265000
      When it is necessary to continue to the next line, use a          00266000
      plus (+) or minus sign (-) as the last character of the           00267000
      line you wish to continue.  A plus sign causes leading            00268000
      delimiters to be removed from the continuation line.              00269000
                                                                        00270000
      To include a comment, start a line with *. Blank lines are        00280000
      ignored.                                                          00290000
                                                                        00300000
                                                                        00310000
      + APPLID                                                          00320018
      + CEDA                                                            00330000
      + CEMT                                                            00340000
      + CMD                                                             00350000
      + DO ... END                                                      00360000
      + DOM                                                             00370000
      + EXCI                                                            00380000
      + EXIT                                                            00390000
      + HELP or ?                                                       00400000
      + IF ... THEN ... ELSE                                            00410000
      + MAIL                                                            00420000
      + NOP                                                             00430000
      + RSM                                                             00440000
      + RESETRC                                                         00450000
      + SET                                                             00460000
      + SMS                                                             00470000
      + TSO                                                             00480000
      + WTO                                                             00490000
      + WTOR                                                            00500000
                                                                        00510000
                                                                        00520000
    Return Codes                                                        00530000
                                                                        00540000
       0     Ok                                                         00550000
                                                                        00560000
       4     + One ore more commands were not processed, because the    00561000
               CICS System was not up and running, or EXCI connection   00562000
               was currently not available.                             00563000
             + A WTOR timed out and the default Reply was returned.     00564000
                                                                        00565000
       8     + A command was not successfully executed.                 00566000
             + No response received from the server program.            00567000
             + An invalid option was specified                          00568000
             + A security violation has occured                         00569000
                                                                        00570000
      12     + A CEDA or CEMT command failed in the translation         00580000
               stage and will not continue to execution.                00590000
             + An invalid command was found on input.                   00600000
             + No command to process found on input.                    00610000
             + No CICS applid was specified.                            00620000
             + Command syntax error.                                    00630000
                                                                        00640000
      16     + An error during EXCI processing has occured.             00650000
             + A REXX execution error has occured.                      00660000
                                                                        00670000
      20     + Environment error, TSO/E environment is required         00680000
               to run AO/Batch from System Automation.                  00690000
                                                                        00700000
                                                                        00710000
                                                                        00720000
    APPLID Command                                                      00730000
                                                                        00740000
      Use the APPLID command to preset the CICS Application ID.         00750000
      The specified Id is translated using information read from        00760000
      SYSPARM file if a match is found. Use this function to use        00770000
      short form Application IDs. (See SYSPARM description below)       00780000
      A connection to the specified CICS is done via the EXCI           00790000
      interface and the return code is set to 4 if the CICS is          00800000
      not running or the EXCI connection fails. If the EXCI             00810000
      connection was successful, an internal SET HOSTNAME=sysname       00820000
      command is performed. This will route all following               00830000
      commands to the System Automation Function running on this        00840000
      host.                                                             00850000
                                                                        00860000
      Syntax:                                                           00870000
                                                                        00880000
      >>--- APPLID --- cics-applid ---------------------------><        00890000
                                                                        00900000
                                                                        00910000
                                                                        00920000
    CEDA Command                                                        00930000
                                                                        00940000
      Use the CEDA command to define resources to your CICS             00941000
      system while the system is running. With CEDA, you can            00942000
      update both the CICS system definition (CSD) file and the         00943000
      running CICS system.                                              00944000
                                                                        00945000
      Syntax:                                                           00946000
                                                                        00947000
      >>---+----------+-- CEDA -- parameters -----------------><        00948000
           +- applid -+                                                 00949000
                                                                        00950000
      applid                                                            00960000
        specifies the CICS Application Identifier for the CICS          00970000
        system to execute the specified CEDA command. You can           00980000
        specify different CICS Applids in one step if appropriate.      00990000
                                                                        01000000
      parameter                                                         01010000
        specifies any valid CEDA parameter.                             01020000
        (see Manual: CICS/ESA V4R1 CICS-Supplied Transactions)          01030000
                                                                        01040000
      NOTE: The CEMT and CEDA Commands use an alternate Syntax          01050000
            and are maintained for compatibility reasons only.          01060000
            You are encouraged to use the EXCI Command instead.         01070000
                                                                        01080000
                                                                        01090000
    CEMT Command                                                        01100000
                                                                        01110000
      Use the CEMT command to invoke all the master terminal            01120000
      functions.  By using this function, you can inquire about         01130000
      and change the values of parameters used by CICS, alter the       01140000
      status of the system resources, terminate tasks, and shut         01150000
      down the CICS system.                                             01160000
                                                                        01170000
                                                                        01180000
      Syntax:                                                           01190000
                                                                        01200000
      >>---+----------+-- CEMT -- parameters -----------------><        01210000
           +- applid -+                                                 01220000
                                                                        01230000
                                                                        01240000
      applid                                                            01250000
        specifies the CICS Application Identifier for the CICS          01260000
        system to execute the specified CEMT command. You can           01270000
        specify different CICS Applids in one step if appropriate.      01280000
                                                                        01290000
      parameter                                                         01300000
        specifies any valid CEMT parameter.                             01310000
        (see Manual: CICS/ESA V4R1 CICS-Supplied Transactions)          01320000
                                                                        01330000
      NOTE: The CEMT and CEDA Commands use an alternate Syntax          01340000
            and are maintained for compatibility reasons only.          01350000
            You are encouraged to use the EXCI Command instead.         01360000
                                                                        01370000
                                                                        01380000
                                                                        01390000
    CMD Command                                                         01400000
                                                                        01410000
      Use the CMD command to issue commands to the operating            01420000
      system and to receive the response if available.                  01430000
                                                                        01440000
      Syntax:                                                           01450000
                                                                        01460000
      >--- CMD --- operating system command ------------------><        01470000
                                                                        01480000
                                                                        01490000
                                                                        01500000
    DO Command                                                          01510000
                                                                        01520000
      Use the DO command to group instructions together and process     01530000
      them conditionaly.                                                01540000
                                                                        01550000
      Syntax:                                                           01560000
                                                                        01570000
      >--- DO ---+-----------------------+------------ END ---><        01580000
                 +  +-- instruction -+   +                              01590000
                 +  v                +   +                              01600000
                 +--+-- instruction -+---+                              01610000
                                                                        01620000
                                                                        01630000
                                                                        01640000
    DOM Command                                                         01650000
                                                                        01660000
      Use the DOM command to delete all operator messages               01670000
      previously issued immediately or after a specified delay          01680000
      time.                                                             01690000
                                                                        01700000
      Syntax:                                                           01710000
                                                                        01720000
                  +-- DELAY( 0 ) ------+                                01730000
      >--- DOM ---+--------------------+-----------------------><       01740000
                  +-- DELAY( delay ) --+                                01750000
                                                                        01760000
                                                                        01770000
      delay                                                             01780000
        specifies the amount of seconds to wait in the range from       01790000
        0 to 1800.                                                      01800000
                                                                        01810000
                                                                        01820000
                                                                        01830000
    EXCI Command                                                        01840000
                                                                        01850000
      Use the EXCI command to invoke CICS transactions through          01860000
      the External CICS Interface.                                      01870000
                                                                        01880000
                                                                        01890000
      Syntax:                                                           01900000
                                                                        01910000
      >>-- EXCI --- 'input' -----+-----------------------------+--->    01920000
                                 +            +- applid -+     +        01930000
                                 +            v          +     +        01940000
                                 +-- APPLID( -+- applid -+- )--+        01950000
                                                                        01960000
                                                                        01970000
      >--------------------------+----------------------+---------><    01980000
                                 +                      +               01990000
                                 +-- OPTION( options )--+               02000000
                                                                        02010000
                                                                        02020000
      input                                                             02030000
        specifies a supported CICS transaction and parameters.          02040000
        The following transactions are valid:                           02050000
            + CEMT                                                      02060000
            + CEDA                                                      02070000
            + U7SVC                                                     02071000
                                                                        02080000
      applid                                                            02090000
        specifies one or more the CICS Application Identifiers          02100000
        to execute the EXCI request.                                    02101000
                                                                        02102000
        NOTE: If applid is specified as an *, the command is routed     02102100
              to all active CICS subsystems in the sysplex.             02102200
                                                                        02102300
      OPTIONS                                                           02102400
        specifies the processing options for the EXCI request.          02102500
                                                                        02102600
        LIST ! NOLIST                                                   02102700
          allows you to control the type of information included        02102800
          in the SYSPRINT data.                                         02102900
                                                                        02103000
          LIST specifies messages are to be listed. LIST is the         02104000
               default.                                                 02105000
                                                                        02106000
          NOLIST specifies no messages are to be listed.                02107000
                                                                        02108000
                                                                        02109000
                                                                        02110000
    EXEC Command                                                        02110100
                                                                        02110200
      Use the EXEC command to invoke automation execs designed          02110300
      to run with AO/Batch from System Automation.                      02110400
                                                                        02110500
                                                                        02110600
      Syntax:                                                           02110700
                                                                        02110800
      >>-- EXEC --- execname ----+----------------------+---------><    02110900
                                 +                      +               02111000
                                 +-- 'parameter list' --+               02111100
                                                                        02111200
                                                                        02111300
                                                                        02111400
      execname                                                          02111500
        name of the automation exec to run. These automation exec       02111600
        needs a special design to get a return code and result back     02111700
        to AO/Batch from System Automation.                             02111800
                                                                        02111900
      parameter list                                                    02112000
        parameter list passed to the automation exec.                   02113000
                                                                        02114000
                                                                        02114100
                                                                        02114200
    EXIT Command                                                        02114300
                                                                        02114400
      Use the EXIT command to terminate unconditionally.                02114500
                                                                        02114600
      Syntax:                                                           02114700
                                                                        02114800
      >>-- EXIT ----------------------------------------------><        02114900
                                                                        02115000
                                                                        02115100
                                                                        02115200
    HELP Command                                                        02115300
                                                                        02115400
      Use the HELP command to get detailed information on AO/Batch      02115500
      from System Automation.                                           02115600
                                                                        02115700
      Syntax:                                                           02115800
                                                                        02115900
      >>--+-- HELP --+----------------------------------------><        02116000
          +-- ? -----+                                                  02116100
                                                                        02116200
                                                                        02116300
                                                                        02116400
    IF Command                                                          02116500
                                                                        02116600
      Use the IF command to process instructions conditionally if       02116700
      a certain specified condition occurs.                             02116800
                                                                        02116900
      Syntax:                                                           02117000
                                                                        02117100
      >>- IF --- expression --- THEN --- instruction ------->           02117200
                                                                        02117300
      >---+--------------------------+------------------------><        02117400
          +-- ELSE --- instruction --+                                  02117500
                                                                        02117600
                                                                        02117700
      expression:                                                       02117800
                                                                        02117900
          >>---+-- LASTCC operator integer --+----><                    02118000
               +-- MAXCC  operator integer --+                          02119000
               +-- REPLY  operator value ----+                          02120000
                                                                        02130000
                                                                        02140000
      LASTCC                                                            02150000
        specifies the return code from the previous function is to      02160000
        be tested according to the values specified for operator        02170000
        and integer.                                                    02180000
                                                                        02190000
      MAXCC                                                             02200000
        specifies the highest return code from any previous             02210000
        function is to be tested according to the values                02220000
        specified for operator and integer.                             02230000
                                                                        02240000
      REPLY                                                             02250000
        specifies the operators reply to a WTOR is to be tested         02260000
        according to the specified value.                               02270000
                                                                        02280000
      operator                                                          02290000
        specifies one of the following operators:                       02300000
                                                                        02310000
        EQ or  =   means equal to                                       02320000
        NE or  \=  means not equal to                                   02330000
        GT or  >   means greater than                                   02340000
        LT or  <   means less than                                      02350000
        GE or  >=  means greater than or equal to                       02360000
        NG or  \>  means not greater than                               02370000
        LE or  <=  means less than or equal to                          02380000
        NL or  \<  means not less than                                  02390000
                                                                        02400000
      integer                                                           02410000
        specifies the numeric constant that the return code is          02420000
        compared to                                                     02430000
                                                                        02440000
      value                                                             02450000
        specifies the value that the operators reply is compared        02460000
        to                                                              02470000
                                                                        02480000
                                                                        02490000
                                                                        02500000
    MAIL Command                                                        02510000
                                                                        02520000
      Use the MAIL command to issue a message to one ore more           02530000
      valid SMTP adressee or to defined nick names.                     02540000
      The MAIL command supports different subcommands, which must       02550000
      start in a new line. The last subcommand must be the mail         02560000
      delimiter, a period on a seperate line. Any line not              02570000
      starting with a valid MAIL subcommand is treated as mail          02580000
      text.                                                             02590000
                                                                        02600000
      Syntax:                                                           02610000
                                                                        02620000
      >--- MAIL ----------------------------------------------><        02630000
                                                                        02640000
           >--- FROM: --- from --------------------><                   02650000
           >--- TO: ----- to ----------------------><                   02660000
           >--- CC: ----- cc ----------------------><                   02670000
           >--- BCC: ---- bcc ---------------------><                   02671013
           >--- SUBJECT: --- subject --------------><                   02680000
           >--- message ---------------------------><                   02690000
           >--- . ---------------------------------><                   02700000
                                                                        02710000
      from                                                              02720000
        ....                                                            02730000
                                                                        02740000
      to                                                                02750000
        ....                                                            02760000
                                                                        02770000
      cc                                                                02780000
        ....                                                            02781000
                                                                        02782000
      bcc                                                               02782113
        ....                                                            02782213
                                                                        02782313
      subject                                                           02783000
        ....                                                            02784000
                                                                        02785000
      message                                                           02786000
        ....                                                            02787000
                                                                        02788000
      NOTE: Any occurence of System Symbols, AO System Variables,       02789000
            or AO Global Match Variables in the From:, Subject:, or     02789112
            message body will be substituted by there current value !!  02789212
                                                                        02789400
                                                                        02789500
    NOP Command                                                         02789600
                                                                        02789700
      Use the NOP command as an alternative methods for comments        02789800
      or to seperate WTOs, issue seperate WTOs instead of multiline     02789900
      WTOs.                                                             02790000
                                                                        02790100
      Syntax:                                                           02790200
                                                                        02790300
      >--- NOP -----------------------------------------------><        02790400
                                                                        02790500
                                                                        02790600
                                                                        02790700
    RESETRC Command                                                     02790800
                                                                        02790900
      Use the RESETRC command to reset the LASTCC and MAXCC to 0.       02791000
                                                                        02791100
      Syntax:                                                           02791200
                                                                        02791300
      >--- RESETRC -------------------------------------------><        02791400
                                                                        02791500
                                                                        02791600
                                                                        02791700
    RSM Command                                                         02791800
                                                                        02791900
      Use the RSM command to control RSM managed resources.             02792000
                                                                        02792100
      Syntax:                                                           02792200
                                                                        02792300
      >>-- RSM --- 'command' ---------------------------------->        02792400
                                                                        02792500
                                                                        02792600
      >--+---------------------+------------------------------->        02792700
         +-- TIMEOUT( secs ) --+                                        02792800
                                                                        02792900
                                                                        02793000
      >--+---------------------------------+------------------><        02793100
         +-- PROMPT( wait -+- YES --+- ) --+                            02793200
                           +- NO ---+                                   02793300
                           +- WAIT -+                                   02793400
                                                                        02793500
                                                                        02793600
                                                                        02793700
      command                                                           02793800
        specifies one of the supported RSM commands and parameters.     02793900
        The commands must start with the defined RSM command            02794000
        prefix (e.g.: RCF). Supported RSM commands are:                 02794100
           ACTIVATE                                                     02794200
           CHECK                                                        02794300
           INACTIVATE                                                   02794400
           PREDECESSOR                                                  02794500
           SHOW                                                         02794600
           START                                                        02794700
           STOP                                                         02794800
           STATUS                                                       02794900
           SUCCESSOR                                                    02795000
                                                                        02795100
      secs                                                              02796000
        specifies the amount of time in seconds to wait for             02797000
        completion of the requested command. The default value is       02798000
        the timeout value defined in RSM for the specified              02799000
        resource and the specified activity or 600 secs if no           02800000
        value can be retrieved from RSM.                                02810000
                                                                        02820000
      PROMPT                                                            02830000
        If specified and the requested command has failed, a            02840000
        message is issued to one ore more consoles and an operator      02850000
        reply is requested.                                             02860000
                                                                        02870000
      wait                                                              02880000
        specifies the amount of time in seconds to wait before          02890000
        deleting the operator message. The value can be an              02900000
        integer fromt 5 to 3600. If 0 is specified, no prompting        02910000
        will be done.                                                   02920000
                                                                        02921000
      YES/NO/WAIT                                                       02922000
        Supplies a default reply. This is the reply after the prompt    02923000
        wait time is exceeded.                                          02924000
                                                                        02925000
                                                                        02926000
                                                                        02927000
    SET Command                                                         02928000
                                                                        02929000
      Use the SET command to set a control option to a specified        02930000
      value.                                                            02940000
                                                                        02950000
      Syntax:                                                           02960000
                                                                        02970000
      >--- SET option = newvalue ----------------------------><         02980000
                                                                        02990000
      option                                                            03000000
        supported options and newvalues are:                            03010000
           APPLID         CICSid, or *, the asterisk is replaced        03020000
                          by the CICS identifier of all active          03030000
                          CICS subsystems in the sysplex.               03040000
           HOSTNAME       IP Address for RSM Connection                 03050000
           PORT           Port Number for RSM Connection                03060000
           MAXCC          Highest Condition Code                        03070000
                                                                        03080000
                                                                        03090000
                                                                        03100000
    SMS Command                                                         03110000
                                                                        03120000
      Use the SMS command to issue a message to a mobile device,        03130000
      like a handy or pager.                                            03140000
                                                                        03150000
      Syntax:                                                           03160000
                                                                        03170000
      >--- SMS  number --- 'message' -------------------------><        03180000
                                                                        03190000
      number                                                            03200000
        Specifies the number of mobile device.                          03210000
                                                                        03220000
      message                                                           03230000
        Defines the message text to be send.                            03240000
                                                                        03250000
      NOTE: Any occurence of System Symbols, AO System Variables,       03260000
            or AO Global Match Variables in the message text            03270000
            will be substituted by there current value !!               03280000
                                                                        03290000
                                                                        03300000
    TSO Command                                                         03310000
                                                                        03320000
      Use the TSO command to issue commands and receive the             03330000
      response.                                                         03340000
                                                                        03350000
      Syntax:                                                           03360000
                                                                        03370000
      >--- TSO --- command -----------------------------------><        03380000
                                                                        03390000
                                                                        03400000
                                                                        03410000
    WTO Command                                                         03420000
                                                                        03430000
      Use the WTO command to issue a message to the operator.           03440000
      Multiple continous WTO Statements are issued as one multi         03450000
      line WTO. To issue continous WTOs as single line WTOs use         03460000
      the NOP command between the WTO commands.                         03470000
                                                                        03480000
      Syntax:                                                           03481000
                                                                        03482000
      >--- WTO 'text' ----------------------------------------><        03483000
                                                                        03484000
      text                                                              03485000
        The message text within quotes.                                 03486000
                                                                        03487000
                                                                        03488000
                                                                        03489000
    WTOR Command                                                        03490000
                                                                        03500000
      Use the WTOR command to issue a message to the operator           03510000
      and prompt for response.                                          03520000
                                                                        03530000
      Syntax:                                                           03540000
                                                                        03550000
                              +-- VALID( U ) ------------+              03560000
      >--- WTOR 'text' -------+--------------------------+----><        03570000
                              +                          +              03580000
                              +-- VALID( v1 v2 v3 ... )--+              03590000
                                                                        03600000
                                                                        03610000
         +-- TIMEOUT( 60 U) ------------+                               03620000
      >--+------------------------------+---------------------><        03630000
         +                              +                               03640000
         +-- TIMEOUT( wait response ) --+                               03650000
                                                                        03660000
                                                                        03670000
      text                                                              03680000
        The message text within quotes.                                 03690000
                                                                        03700000
      VALID                                                             03710000
        Defines a list a valid operator replies. Default is U.          03720000
                                                                        03730000
      TIMEOUT                                                           03740000
        Defines a timeout value in seconds and a default reply          03750000
        if the operator does not respond within this limit.             03760000
                                                                        03770000
                                                                        03780000
                                                                        03790000
    comment Line                                                        03800000
      Any line having an asterisk as first nonblank character           03810000
      is treated as comment. You cannot include comments on other       03820000
      command lines.                                                    03830000
                                                                        03840000
                                                                        03850000
                                                                        03860000
    SYSPARM                                                             03870000
                                                                        03880000
      Use input read from file SYSPARM to set short form CICS IDs.      03890000
      Simply enter one line for each short form:                        03900000
        shortform  longform                                             03910000
                                                                        03920000
                                                                        03930000
      Sample:                                                           03940000
                                                                        03950000
        T1    CICST1                                                    03960000
                                                                        03970000
                                                                        03980000
                                                                        03990000
                                                                        04000000
   Sample Job                                                           04010000
                                                                        04020000
      //AOBATCH  JOB ,'Kulovits',...                                    04030000
      //GO       EXEC PGM=IKJEFT1A,PARM='AOM$AOB NOLOGO'                04040000
      //STEPLIB  DD DSN=CICS410.SDFHEXCI,DISP=SHR                       04050000
      //SYSEXEC  DD DSN=AOM.LIB.CEXEC,DISP=SHR                          04060000
      //SYSPARM  DD *                                                   04070000
      T2 CICST2                                                         04080000
      T4 CICST4                                                         04090000
      //SYSTSPRT DD SYSOUT=*                                            04100000
      //SYSIN  DD *,DLM=õõ                                              04110000
                                                                        04120000
         APPLID T4                                                      04130000
         IF LASTCC = 4 THEN DO                                          04140000
            WTOR 'TCICS4 will be started now, +                         04150000
                  Enter YES or NO  (YES after 60 secs)' +               04160000
                  TIMEOUT(60 YES) VALID(YES NO)                         04170000
            IF REPLY = YES THEN DO                                      04180000
               DOM                                                      04190000
               WTO 'Starting now TCICS4 .......'                        04200000
               RSM 'RCF START TCICS4' TIMEOUT(300) PROMPT(120 W)        04210000
               IF LASTCC = 0 THEN DO                                    04220000
                  APPLID T4                                             04230000
                  IF LASTCC = 0 THEN DO                                 04240000
                     DOM                                                04250000
                     WTO 'TCICS4 is now started ........'               04260000
                     EXCI 'CEMT SET FILE ALL OPE ENA'                   04270000
                     END                                                04280000
                  ELSE DO                                               04290000
                     WTO 'TCICS4 failed to start'                       04300000
                     SMS 069908150815 'TCICS4 failed to start'          04310000
                     SET MAXCC = 8                                      04320000
                     EXIT                                               04330000
                     END                                                04340000
                  END                                                   04350000
               END                                                      04360000
            ELSE SET MAXCC = 8                                          04370000
            END                                                         04380000
         ELSE WTO 'TCICS4 is already started, isn''t it?'               04390000
         DOM DELAY(60)                                                  04400000
                                                                        04410000
      õõ                                                                04420000
      //                                                                04430000
                                                                        04440000
                                                                        04450000
</help>                                                                 04460000
*/                                                                      04470000
                                                                        04480000
/*%INCLUDE AO$EXC */                                                    04490000
/*%INCLUDE AO$TRACE */                                                  04500000
/*%INCLUDE AO$ARG */                                                    04510000
                                                                        04520000
LASTCC = 0                                                              04530000
MAXCC = 0                                                               04540000
                                                                        04550000
Socket. = ''                                                            04560000
                                                                        04570000
Glb.HostName = 'LOCALHOST'                                              04580000
Glb.Port = 2087                                                         04590000
Glb.Version = GetExecVersion()                                          04600000
                                                                        04610000
Select                                                                  04620000
   When Src.Hostcmd = 'TSO'    Then Call ProcessBatch                   04630000
   When Src.Hostcmd = 'MVS'    Then Call ProcessBatch                   04640000
   When Src.Hostcmd = 'AFHOST' Then Call ProcessAfHost                  04650000
   Otherwise                                                            04660000
   End                                                                  04670000
                                                                        04680000
Return MAXCC                                                            04690000
                                                                        04700000
StopProcessing:                                                         04710000
MAXCC = max(MAXCC, LASTCC)                                              04720000
Call PrintStop                                                          04730000
Exit MAXCC                                                              04740000
                                                                        04750000
                                                                        04760000
                                                                        04770000
GetExecVersion:                                                         04780000
                                                                        04790000
   v = 'Version n/a'                                                    04800000
   Do i = 1 To min(10,sourceline())                                     04810000
      Line = sourceline(i)                                              04820000
      If wordpos('/*%Copyright Version ', Line) > 0 Then Do             04830000
         Parse Var Line . v1 v2 v3 v4 .                                 04840000
         v = v1 v2 v3 v4                                                04850000
         Leave                                                          04860000
         End                                                            04870000
      End                                                               04871000
   Return v                                                             04872000
                                                                        04873000
                                                                        04874000
ProcessBatch:                                                           04875000
                                                                        04876000
   DEBUG = 'O'                                                          04877000
   LOGO = 'Y'                                                           04878000
   SCAN = 'N'                                                           04878101
   Glb.Cid = ''                                                         04879000
   Glb.cCid = ''                                                        04880000
   n = 0                                                                04890000
   Stmt. =                                                              04900000
   Glb.CmdCnt = 0                                                       04910000
   s = 0                                                                04920000
   RXDPLTRACE = 'OFF' /* COMMON INIT TERM LINK SV GV *  */              04930000
                                                                        04940000
   Numeric digits 10                                                    04950000
   TCB      = c2d(storage(21C,4))                                       04960000
   TIOT     = c2d(storage(d2x(TCB+12),4))                               04970000
                                                                        04980000
   Glb.TIOCNJOB = storage(d2x(TIOT+0),8)                                04990000
   Glb.TIOCPSTN = storage(d2x(TIOT+8),8)                                04991000
   Glb.TIOCJSTN = storage(d2x(TIOT+16),8)                               04992000
                                                                        04993000
   Parse Value RxASCB('?'),                                             04994000
         With 2 dlm 3 . (dlm) . (dlm) . (dlm) . (dlm) Asid (dlm) .      04995000
                                                                        04996000
   Socket.LinkId = Glb.TIOCNJOB                                         04997000
   Socket.ClientId = 'ASID'Asid                                         04998000
                                                                        04999000
   Parse Upper Var arg option                                           05000000
                                                                        05010000
   Do i = 1 to words(option)                                            05020000
      word = word(option,i)                                             05030000
      Select                                                            05040000
         When abbrev('LOGO', word, 1 ) Then LOGO = 'Y'                  05050000
         When abbrev('NOLOGO', word, 3 ) Then LOGO = 'N'                05060000
         When abbrev('TRACE', word, 1 ) Then RXDPLTRACE = '*'           05070000
         When abbrev('NOTRACE', word, 3 ) Then RXDPLTRACE = 'OFF'       05080000
         When abbrev('DEBUG', word, 3 ) Then DEBUG = 'I'                05090000
         When abbrev('NODEBUG', word, 3 ) Then DEBUG = 'O'              05100000
         When abbrev('SCAN', word, 3 ) Then SCAN = 'Y'                  05101001
         When abbrev('NOSCAN', word, 3 ) Then SCAN = 'N'                05102001
         When word = '?' Then Do                                        05110000
            Call PrintHelp                                              05120000
            Return 0                                                    05130000
            End                                                         05140000
         Otherwise                                                      05150000
         Say 'Invalid Option, found' word                               05160000
         Return 8                                                       05170000
         End                                                            05180000
      End                                                               05190000
                                                                        05200000
   If LOGO = 'Y' Then Do                                                05210000
      Say 'AO/Batch from System Automation  ' v                         05220000
      Say 'Copyright (c) Christian Kulovits, 2002'                      05230000
      Say                                                               05240000
      Say 'Enter ? or HELP for detailed Information !!'                 05250000
      Say                                                               05260000
      Say                                                               05270000
      End                                                               05280000
                                                                        05290000
   Call LoadSYSPARM                                                     05300000
                                                                        05310000
   "EXECIO * DISKR SYSIN 1 (STEM SYSIN. FINIS)"                         05320000
                                                                        05330000
   Call PrintHeader SYSIN.0' Line(s) read from file SYSIN:'             05340000
   Say                                                                  05350000
   Do i = 1 to SYSIN.0                                                  05360000
      Say right(i,6,'0')  strip(left(SYSIN.i,80),'T')                   05370000
      End                                                               05380000
                                                                        05390000
   rc = trace(Debug)                                                    05400000
                                                                        05410000
   If Phase1() = 0 Then Do                                              05420000
      Call Phase2 1, Stmt.0                                             05430000
      If Glb.CmdCnt = 0 Then Do                                         05440000
         MAXCC = 12                                                     05450000
         Call PrintNoCMD                                                05460000
         End                                                            05470000
      Call PerformCleanup                                               05480000
      End                                                               05490000
                                                                        05500000
   Call PrintEnd                                                        05510000
   Return MAXCC                                                         05520000
                                                                        05530000
                                                                        05540000
LoadSYSPARM:                                                            05550000
                                                                        05560000
   CICSID.0 = 0                                                         05570000
   CICSID.IDs = ''                                                      05580000
                                                                        05590000
   Signal Off Error                                                     05600000
                                                                        05610000
   "EXECIO * DISKR SYSPARM 1 (STEM SYSPARM. FINIS)"                     05620000
                                                                        05630000
   If RC = 0 Then Do                                                    05640000
      Do i = 1 to SYSPARM.0                                             05650000
         SYSPARM.i = left(SYSPARM.i,72)                                 05660000
         If SYSPARM.i = '' Then Iterate                                 05670000
         If left(space(SYSPARM.i),1) = '*' Then Iterate                 05680000
         parse upper var SYSPARM.i id1 id2 .                            05690000
         CICSID.0 = CICSID.0 + 1                                        05700000
         c = CICSID.0                                                   05710000
         CICSID.IDs = CICSID.IDs id1                                    05720000
         CICSID.c = id2                                                 05730000
         End                                                            05740000
      End                                                               05750000
   Return                                                               05760000
                                                                        05770000
                                                                        05780000
Phase1:                                                                 05790000
                                                                        05800000
   n = 1                                                                05810000
   s = 0                                                                05820000
   Stmt.0.Exit = 0                                                      05830006
   Stmt.0.LVL.0 = n                                                     05831006
   Stmt.0.LVL.n.DO = 0                                                  05840000
   Stmt.0.LVL.n.IF = 0                                                  05850000
   Stmt.0.LVL.n.ELSE = 0                                                05860000
                                                                        05870000
   Do i = 1 to SYSIN.0                                                  05880000
      MAXCC = max(MAXCC, LASTCC)                                        05890000
      Call GetNextLine                                                  05900000
                                                                        05910000
      Select                                                            05920000
         When input = '' Then Iterate                                   05930000
                                                                        05940000
         When left(input,1) = '*' Then Iterate                          05950000
                                                                        05960000
         When word1 = 'IF' Then Do                                      05970000
            s = s + 1                                                   05980000
            Stmt.s.OPCODE = 'IF'                                        05990000
            Stmt.s.LINENO = i                                           06000000
            Stmt.s.CMDLINE = input                                      06010000
            Stmt.s.THEN = s + 1                                         06020000
            Stmt.s.ELSE = 0                                             06030000
            Stmt.s.NEXT = 0                                             06040000
            Call ParseIF(input)                                         06050000
            Stmt.0.LVL.n.IF = s                                         06060000
            Stmt.0.LVL.n.ELSE = 0                                       06070000
            End                                                         06080000
                                                                        06090000
         When word1 = 'ELSE' Then Do                                    06100000
            If Stmt.0.LVL.n.IF = 0,                                     06110000
             ! Stmt.0.LVL.n.ELSE = 1 Then Do                            06120000
               out.MSG = 'Unexpected ELSE found on line' i              06130000
               Call PrintSyntaxError                                    06140000
               LASTCC = 12                                              06150000
               End                                                      06160000
            Stmt.0.LVL.n.ELSE = 1                                       06170000
            d = Stmt.0.LVL.n.IF                                         06180000
            Stmt.d.ELSE = s + 1                                         06190000
                                                                        06200000
            Parse Var input . v2                                        06210000
            If v2 >< '' Then Do                                         06220000
               SYSIN.i = v2                                             06230000
               i = i - 1                                                06240000
               Iterate                                                  06250000
               End                                                      06260000
            End                                                         06270000
                                                                        06280000
         When word1 = 'DO' Then Do                                      06290000
            s = s + 1                                                   06300000
            Stmt.s.OPCODE = 'DO'                                        06310000
            Stmt.s.LINENO = i                                           06320000
            Stmt.s.CMDLINE = input                                      06330000
            Stmt.s.LAST = 0                                             06340000
            n = n + 1                                                   06350000
            Stmt.0.LVL.0 = n            /* Save max index */            06360000
            Stmt.0.LVL.n.DO = s                                         06370000
            End                                                         06380000
                                                                        06390000
         When word1 = 'END' Then Do                                     06400000
            If Stmt.0.LVL.n.DO = 0 Then Do                              06410000
               out.MSG = 'Unexpected END found on line' i               06420000
               Call PrintSyntaxError                                    06430000
               LASTCC = 12                                              06440000
               End                                                      06450000
            d = Stmt.0.LVL.n.DO                                         06460000
            Stmt.d.LAST = s                                             06470000
            Stmt.0.LVL.n.DO = 0                                         06480000
            Call SetIF s                                                06490000
            n = n - 1                                                   06500000
/*          Stmt.0.LVL.0 = n*/                                          06510000
            End                                                         06520000
                                                                        06530000
         Otherwise                                                      06540000
         LASTCC = ParseStmt()                                           06550000
         d = Stmt.0.LVL.n.IF                                            06570000
         If d > 0 Then Do                                               06580000
            If s > Stmt.d.THEN Then Do                                  06590000
               Stmt.d.NEXT = s /*+1*/                                   06600002
               Stmt.0.LVL.n.IF = 0                                      06610000
               Stmt.0.LVL.n.ELSE = 0                                    06620000
               End                                                      06630000
            End                                                         06640000
         End                                                            06650000
      End                                                               06660000
                                                                        06670000
   Stmt.0 = s                                                           06680000
   If trace() = 'I' ! SCAN = 'Y' Then Call PrintStem                    06690001
   If SCAN = 'Y' Then LASTCC = 4                                        06691001
   MAXCC = max(MAXCC, LASTCC)                                           06700000
   Return MAXCC                                                         06710000
                                                                        06720000
                                                                        06730000
SetIF: Procedure Expose Stmt. n                                         06740000
   Parse Arg s                                                          06750000
   d = Stmt.0.LVL.n.IF                                                  06760000
   If d > 0 Then Do                                                     06770000
      Stmt.d.NEXT = s+1                                                 06780000
      Stmt.0.LVL.n.IF = 0                                               06790000
      End                                                               06800000
   Return                                                               06810000
                                                                        06820000
                                                                        06830000
PrintStem: Procedure Expose Stmt.                                       06840000
   ot = trace('O')                                                      06850000
   Do s = 1 To Stmt.0                                                   06860000
      sn = right(s,2,'0')                                               06870000
      op = right(Stmt.s.OPCODE,8,' ')                                   06880000
      Select                                                            06890000
          When Stmt.s.OPCODE = 'IF' Then Do                             06900000
             Say 'Stmt' sn  op'   'Stmt.s.THEN',',                      06910000
                                   Stmt.s.ELSE',',                      06920000
                                   Stmt.s.NEXT'     ',                  06930000
                                   Stmt.s.CMDLINE                       06940000
             End                                                        06950000
          When Stmt.s.OPCODE = 'DO' Then Do                             06960000
             Say 'Stmt' sn  op'   'Stmt.s.LAST                          06970000
             End                                                        06980000
          Otherwise                                                     06990000
          Say 'Stmt' sn  op'              'Stmt.s.CMDLINE               07000000
          End                                                           07010000
       End                                                              07020000
   ct = trace(ot)                                                       07030000
   Return                                                               07040000
                                                                        07050000
                                                                        07060000
ParseStmt:                                                              07070000
                                                                        07080000
   s = s + 1                                                            07090000
   Select                                                               07100000
      When abbrev('HELP', word1, 2) ! word1 = '?' Then Do               07110000
         Stmt.s.OPCODE = 'HELP'                                         07120000
         Stmt.s.LINENO = i                                              07130000
         Stmt.s.CMDLINE = input                                         07140000
         End                                                            07150000
                                                                        07160000
      When abbrev('RESETRC', word1, 5) Then Do                          07170000
         Stmt.s.OPCODE = 'RESETRC'                                      07180000
         Stmt.s.LINENO = i                                              07190000
         Stmt.s.CMDLINE = input                                         07200000
         End                                                            07210000
                                                                        07220000
      When word1 = 'SET' Then Do                                        07230000
         Stmt.s.OPCODE = 'SET'                                          07240000
         Stmt.s.LINENO = i                                              07250000
         Stmt.s.CMDLINE = input                                         07260000
         Call ParseSET(input)                                           07270000
         End                                                            07280000
                                                                        07290000
      When abbrev('APPLID', word1, 4) Then Do                           07300000
         Stmt.s.OPCODE = 'APPLID'                                       07310000
         Stmt.s.LINENO = i                                              07320000
         Stmt.s.CMDLINE = input                                         07330000
         Stmt.s.CID = VerifyCID(word2)                                  07340000
         End                                                            07350000
                                                                        07360000
      When word1 = 'EXIT' Then Do                                       07370000
         Stmt.s.OPCODE = 'EXIT'                                         07380000
         Stmt.s.LINENO = i                                              07390000
         Stmt.s.CMDLINE = input                                         07400000
         End                                                            07410000
                                                                        07420000
      When word1 = 'NOP' Then Do                                        07430000
         Stmt.s.OPCODE = 'NOP'                                          07440000
         Stmt.s.LINENO = i                                              07450000
         Stmt.s.CMDLINE = input                                         07460000
         End                                                            07470000
                                                                        07480000
      When word1 = 'EXCI' Then Do                                       07490000
         Stmt.s.OPCODE = 'EXCI'                                         07500000
         Stmt.s.LINENO = i                                              07510000
         Parse Var input . input                                        07520000
         Stmt.s.CMDLINE = translate(GetQString())                       07530000
         Call ParseEXCI(input)                                          07540000
         End                                                            07550000
                                                                        07560000
      When word1 = 'CEMT' ! word1 = 'CEDA' Then Do                      07570000
         Stmt.s.OPCODE = 'EXCI'                                         07580000
         Stmt.s.LINENO = i                                              07590000
         Stmt.s.CMDLINE = translate(input)                              07600000
         Stmt.s.CID = ''                                                07610000
         Stmt.s.OPTS = 'LIST'                                           07611000
         End                                                            07612000
                                                                        07613000
      When word2 = 'CEMT' ! word2 = 'CEDA' Then Do                      07614000
         Stmt.s.OPCODE = 'EXCI'                                         07615000
         Stmt.s.LINENO = i                                              07616000
         Stmt.s.CMDLINE = translate(subword(input,2))                   07617000
         Parse Var input Stmt.s.CID Command                             07618000
         Stmt.s.CID = VerifyCID(Stmt.s.CID)                             07619000
         Stmt.s.OPTS = 'LIST'                                           07620000
         End                                                            07630000
                                                                        07640000
      When word1 = 'EXEC' Then Do                                       07650000
         Stmt.s.OPCODE = "AOM"                                          07660000
         Stmt.s.LINENO = i                                              07670000
         Stmt.s.CMDLINE = input                                         07680000
         Stmt.s.TEXT.0 = 1                                              07690000
         Parse Var input . Stmt.s.TEXT.1                                07700000
         End                                                            07710000
                                                                        07720000
      When word1 = 'CMD' Then Do                                        07730000
         Stmt.s.OPCODE = "CMD"                                          07740000
         Stmt.s.LINENO = i                                              07750000
         Stmt.s.CMDLINE = input                                         07760000
         Stmt.s.TEXT.0 = 1                                              07770000
         Parse Var input . input                                        07780000
         Stmt.s.Text.1 = GetQString()                                   07790000
         End                                                            07800000
                                                                        07810000
      When word1 = 'RSM' Then Do                                        07820000
         Stmt.s.OPCODE = "RSM"                                          07830000
         Stmt.s.LINENO = i                                              07840000
         Stmt.s.CMDLINE = input                                         07850000
         Parse Var input . input                                        07851000
         Stmt.s.RSMCMD  = translate(GetQString())                       07852000
         Call ParseRSM(input)                                           07853000
         End                                                            07854000
                                                                        07855000
      When word1 = 'TSO' Then Do                                        07856000
         Stmt.s.OPCODE = "TSO"                                          07857000
         Stmt.s.LINENO = i                                              07858000
         Stmt.s.CMDLINE = input                                         07859000
         Stmt.s.TEXT.0 = 1                                              07860000
         Parse Var input . input                                        07870000
         Stmt.s.Text.1 = GetQString()                                   07880000
         End                                                            07890000
                                                                        07900000
      When word1 = 'WTO' Then Do                                        07910000
         p = s - 1                                                      07920000
         If Stmt.p.OPCODE = "WTO" Then Do                               07930000
            t = Stmt.p.TEXT.0 + 1                                       07940000
            s = p                                                       07950000
            End                                                         07960000
         Else Do                                                        07970000
            Stmt.s.OPCODE = "WTO"                                       07980000
            Stmt.s.LINENO = i                                           07990000
            Stmt.s.CMDLINE = input                                      08000000
            t = 1                                                       08010000
            End                                                         08011000
         Stmt.s.TEXT.0 = t                                              08012000
         Parse Var input . input                                        08013000
         Stmt.s.Text.t = GetQString()                                   08014000
         End                                                            08015000
                                                                        08016000
      When word1 = 'WTOR' Then Do                                       08017000
         Stmt.s.OPCODE = "WTOR"                                         08018000
         Stmt.s.LINENO = i                                              08019000
         Stmt.s.CMDLINE = input                                         08020000
         Stmt.s.TEXT.0 = 1                                              08030000
         Parse Var input . input                                        08040000
         Stmt.s.Text.1 = GetQString()                                   08050000
         Call ParseWTOR(input)                                          08060000
         End                                                            08070000
                                                                        08080000
      When word1 = 'DOM' Then Do                                        08090000
         Stmt.s.OPCODE = "DOM"                                          08100000
         Stmt.s.LINENO = i                                              08110000
         Stmt.s.CMDLINE = input                                         08120000
         Call ParseDOM(input)                                           08130000
         End                                                            08140000
                                                                        08150000
      When word1 = 'SMS' Then Do                                        08160000
         Stmt.s.OPCODE = "SMS"                                          08170000
         Stmt.s.LINENO = i                                              08180000
         Stmt.s.CMDLINE = input                                         08190000
         Parse Var input . Stmt.s.SMSNO input                           08200000
         Stmt.s.SMSTEXT = GetQString()                                  08210000
         End                                                            08220000
                                                                        08230000
      When word1 = 'MAIL' Then Do                                       08240000
         Stmt.s.OPCODE = "MAIL"                                         08250000
         Stmt.s.LINENO = i                                              08260000
         Stmt.s.CMDLINE = input                                         08270000
         Stmt.s.TEXT.0 = 0                                              08280000
         Call ParseMAIL                                                 08290000
         End                                                            08300000
                                                                        08310000
      Otherwise Do                                                      08320000
         out.MSG = 'Invalid command found on line' i',' word1           08330000
         Call PrintSyntaxError                                          08340000
         LASTCC = 12                                                    08350000
         End                                                            08360000
      End                                                               08370000
                                                                        08380000
   MAXCC = max(MAXCC, LASTCC)                                           08390000
   Return MAXCC                                                         08400000
                                                                        08410000
                                                                        08420000
VerifyCID: Procedure expose CICSID.                                     08430000
                                                                        08440000
   Parse Arg aCID                                                       08450000
                                                                        08460000
   CID = ''                                                             08470000
   aCID = translate(aCID,' ',',')                                       08480000
   Do i = 1 To words(aCID)                                              08490000
      c = wordpos(word(aCID,i), CICSID.IDs)                             08500000
      If c > 0 Then CID = CID CICSID.c                                  08510000
               Else CID = CID word(aCID,i)                              08520000
      End                                                               08530000
   Return space(CID)                                                    08540000
                                                                        08550000
                                                                        08560000
GetNextLine:                                                            08570000
   input = ''                                                           08580000
   cont = ''                                                            08590000
   Do i = i to SYSIN.0                                                  08600000
      If cont = '-' Then O = 'T'                                        08610000
                    Else O = 'B'                                        08620000
      input = input !! strip(left(SYSIN.i,72),O)                        08630000
      cont = right(input,1)                                             08640000
      If cont = '+' ! cont = '-' Then Do                                08650000
         input = left(input,length(input)-1)                            08660000
         Iterate                                                        08670000
         End                                                            08680000
      Else Leave                                                        08690000
      End                                                               08700000
   Parse Upper Var input word1 word2 .                                  08710000
   Return                                                               08720000
                                                                        08730000
                                                                        08740000
MustBeBlank:                                                            08750000
   Parse Arg String                                                     08760000
   If String >< '' Then Do                                              08770000
      out.MSG = 'Invalid Keyword on line' i', found: ' CmdBuf           08780000
      Call PrintSyntaxError                                             08790000
      LASTCC = 12                                                       08800000
      End                                                               08810000
   Return                                                               08820000
                                                                        08830000
                                                                        08840000
ParseIF:                                                                08850000
                                                                        08860000
   Parse Upper Arg CmdBuf                                               08870000
   Parse Var CmdBuf . v1 v2 v3 v4 v5                                    08880000
                                                                        08890000
   Select                                                               08900000
      When v1 = 'MAXCC' Then Stmt.s.OP1 = 'MAXCC'                       08910000
      When v1 = 'LASTCC' Then Stmt.s.OP1 = 'LASTCC'                     08911000
      When v1 = 'REPLY' Then Do                                         08912000
         Stmt.s.OP1 = 'REPLY'                                           08913000
         p = s - 1                                                      08914000
         If Stmt.p.OPCODE = 'WTOR' Then Do                              08915000
            If wordpos(v3,Stmt.p.VALID) = 0 Then Do                     08916000
               out.MSG = 'Invalid value in IF command on line',         08917000
                      i', expected: 'Stmt.p.VALID',  found:' v3         08918000
               Call PrintSyntaxError                                    08919000
               LASTCC = 12                                              08920000
               End                                                      08930000
            End                                                         08940000
         Else Do                                                        08950000
            out.MSG = 'REPLY in IF command on line' i,                  08960000
                      'is invalid, no preceeding WTOR found'            08970000
            Call PrintSyntaxError                                       08980000
            LASTCC = 12                                                 08990000
            End                                                         09000000
         End                                                            09010000
      Otherwise                                                         09020000
      out.MSG = 'Syntax error in IF command on line' i,                 09030000
                ', expected: LASTCC, MAXCC, REPLY   found:' v1          09040000
      Call PrintSyntaxError                                             09050000
      LASTCC = 12                                                       09060000
      End                                                               09070000
                                                                        09080000
   If Stmt.s.OP1 >< 'REPLY' Then Do                                     09090000
      If verify(v3, '0123456789') > 0 Then Do                           09100000
         out.MSG = 'Syntax error in IF command on line' i,              09110000
                   ', integer not numeric     found:' v3                09120000
         Call PrintSyntaxError                                          09130000
         LASTCC = 12                                                    09140000
         End                                                            09150000
      End                                                               09160000
   Stmt.s.OP2 = v3                                                      09170000
                                                                        09180000
   Select                                                               09190000
      When v2 = 'EQ' ! v2 = '='  Then Stmt.s.OP = '='                   09200000
      When v2 = 'NE' ! v2 = '\=' Then Stmt.s.OP = '\='                  09210000
      When v2 = 'GT' ! v2 = '>'  Then Stmt.s.OP = '>'                   09220000
      When v2 = 'LT' ! v2 = '<'  Then Stmt.s.OP = '<'                   09230000
      When v2 = 'GE' ! v2 = '>=' Then Stmt.s.OP = '>='                  09240000
      When v2 = 'NG' ! v2 = '\>' Then Stmt.s.OP = '\>'                  09250000
      When v2 = 'LE' ! v2 = '<=' Then Stmt.s.OP = '<='                  09260000
      When v2 = 'NL' ! v2 = '\<' Then Stmt.s.OP = '\<'                  09270000
      Otherwise                                                         09280000
      out.MSG = 'Syntax error in IF command on line' i,                 09290000
                ', expected:',                                          09300000
                'EQ or =, NE or \=, GT or >, LT or <,',                 09310000
                'GE or >=, NG or \>, LE or <=,',                        09320000
                'NL or \<   found:' v2                                  09330000
      Call PrintSyntaxError                                             09340000
      LASTCC = 12                                                       09350000
      End                                                               09360000
                                                                        09370000
   If v4 >< 'THEN' Then Do                                              09380000
      out.MSG = 'Syntax error in IF command on line' i,                 09390000
                ', expected: THEN   found:' v4                          09400000
      Call PrintSyntaxError                                             09410000
      LASTCC = 12                                                       09420000
      End                                                               09430000
                                                                        09440000
   If v5 >< '' Then Do                                                  09450000
      SYSIN.i = v5                                                      09460000
      i = i - 1                                                         09470000
      End                                                               09480000
   Return                                                               09490000
                                                                        09500000
                                                                        09510000
ParseSET:                                                               09520000
                                                                        09530000
   Parse Upper Arg CmdBuf                                               09540000
   Parse Var CmdBuf . v1 '=' v3 CmdBuf                                  09550000
                                                                        09560000
   Call MustBeBlank CmdBuf                                              09570000
                                                                        09580000
   Select                                                               09590000
      When v1 = 'APPLID' Then Do                                        09600000
         Stmt.s.OP1 = v1                                                09610000
         Stmt.s.VNAME = 'Glb.Cid'                                       09620000
         End                                                            09630000
      When v1 = 'MAXCC' Then Do                                         09640000
         Stmt.s.OP1 = v1                                                09650000
         Stmt.s.VNAME = 'MAXCC'                                         09660000
         End                                                            09670000
      When v1 = 'HOSTNAME' Then Do                                      09680000
         Stmt.s.OP1 = v1                                                09690000
         Stmt.s.VNAME = 'Glb.HostName'                                  09700000
         End                                                            09710000
      When v1 = 'PORT' Then Do                                          09720000
         Stmt.s.OP1 = v1                                                09730000
         Stmt.s.VNAME = 'Glb.Port'                                      09740000
         End                                                            09750000
      Otherwise                                                         09760000
      out.MSG = 'Syntax error in SET command on line' i,                09770000
                ', expected: APPLID, HOSTNAME, PORT, MAXCC   found:' v1 09780000
      Call PrintSyntaxError                                             09790000
      LASTCC = 12                                                       09800000
      End                                                               09810000
                                                                        09820000
   Stmt.s.OP = '='                                                      09830000
                                                                        09840000
   If v1 = 'MAXCC',                                                     09850000
    ! v1 = 'PORT' Then Do                                               09860000
      If verify(v3, '0123456789') > 0 Then Do                           09870000
         out.MSG = 'Syntax error in SET command on line' i,             09880000
                   ', value not numeric     found:' v3                  09890000
         Call PrintSyntaxError                                          09900000
         LASTCC = 12                                                    09910000
         End                                                            09920000
      End                                                               09930000
   If v1 = 'APPLID' Then Do                                             09940000
      If strip(v3) >< '*' Then v3 = VerifyCID(v3)                       09950000
      End                                                               09960000
   Stmt.s.OP2 = v3                                                      09970000
                                                                        09980000
   Return                                                               09990000
                                                                        10000000
                                                                        10010000
ParseRSM:                                                               10011000
                                                                        10012000
/*                                                                      10013000
     RSM 'RCF START DSNC' ENV(SY1) TIMEOUT(600) PROMPT(60 W)            10013100
*/                                                                      10013200
   Number   = "0123456789"                                              10013300
   RemoteId = ""                                                        10013400
                                                                        10013500
   Parse Upper Arg CmdBuf                                               10013600
                                                                        10013700
   Parse Var CmdBuf c1 "ENV(" Stmt.s.ENV ")" c2                         10013800
   CmdBuf = c1 c2                                                       10013900
   Parse Var CmdBuf c1 "TIMEOUT(" Stmt.s.TIMEOUT ")" c2                 10014000
   CmdBuf = c1 c2                                                       10015000
   Parse Var CmdBuf c1 "PROMPT(" c ")" c2                               10016000
   c = translate(c,' ',',')                                             10017000
   Parse Var c Stmt.s.SECONDS Stmt.s.DEFAULT                            10018000
   CmdBuf = c1 c2                                                       10019000
                                                                        10020000
   Call MustBeBlank CmdBuf                                              10030000
                                                                        10040000
   If Stmt.s.RSMCMD = '' Then Do                                        10050000
      out.MSG = 'Missing Command in RSM command on line' i              10060000
      Call PrintSyntaxError                                             10070000
      LASTCC = 12                                                       10080000
      End                                                               10090000
   Parse Var Stmt.s.RSMCMD RCF activity resource .                      10100000
   Select                                                               10110000
      When activity = 'ACTIVATE' Then Nop                               10120000
      When activity = 'CHECK' Then Nop                                  10130000
      When activity = 'INACTIVATE' Then Nop                             10140000
      When activity = 'PREDECESSOR' Then Nop                            10150000
      When activity = 'SHOW' Then Nop                                   10160000
      When activity = 'START' Then Do                                   10170000
         If Resource = '*' Then Do                                      10180000
            out.MSG = 'START * is not supported'                        10190007
            Call PrintSyntaxError                                       10200000
            LASTCC = 12                                                 10210000
            End                                                         10220000
         End                                                            10230000
      When activity = 'STATUS' Then Nop                                 10240000
      When activity = 'STOP' Then Do                                    10250000
         If Resource = '*' Then Do                                      10260000
            out.MSG = 'STOP * is not supported'                         10270000
            Call PrintSyntaxError                                       10280000
            LASTCC = 12                                                 10290000
            End                                                         10300000
         End                                                            10310000
      When activity = 'SUCCESSOR' Then Nop                              10320000
      When activity = 'DISABLE',                                        10330000
         ! activity = 'INITIATE',                                       10340000
         ! activity = 'LIST',                                           10350000
         ! activity = 'MONITOR',                                        10360000
         ! activity = 'NOMONITOR',                                      10370000
         ! activity = 'PURGE',                                          10380000
         ! activity = 'RECOVERY',                                       10390000
         ! activity = 'REFRESH',                                        10400000
         ! activity = 'SCHEDULE',                                       10410000
         ! activity = 'SET',                                            10420000
         ! activity = 'TERMINATE',                                      10430000
         ! activity = 'TRAPGROUP' Then Do                               10440000
         out.MSG = 'Invalid or unsupported RSM command on line' i,      10450000
                   ', found:' activity                                  10460000
         Call PrintSyntaxError                                          10470000
         LASTCC = 12                                                    10480000
         End                                                            10490000
      Otherwise                                                         10500000
      out.MSG = 'Invalid or unsupported RSM command on line' i,         10510000
                ', found:' activity                                     10520000
      Call PrintSyntaxError                                             10530000
      LASTCC = 12                                                       10540000
      End                                                               10550000
                                                                        10560000
   If Stmt.s.TIMEOUT >< '' Then Do                                      10570000
      If verify( Stmt.s.TIMEOUT, Number) > 0 Then Do                    10580000
         out.MSG = 'Invalid TIMEOUT value in RSM command on line' i,    10590000
                   ', expected: numeric value   found:' Stmt.s.TIMEOUT  10600000
         Call PrintSyntaxError                                          10610000
         LASTCC = 12                                                    10620000
         End                                                            10630000
      If Stmt.s.TIMEOUT > 1800 Then Do                                  10640000
         out.MSG = 'Invalid TIMEOUT value in RSM command on line' i,    10650000
                   ', expected: 0 <= Timeout < 1800   found:',          10660000
                   Stmt.s.TIMEOUT                                       10670000
         Call PrintSyntaxError                                          10680000
         LASTCC = 12                                                    10690000
         End                                                            10700000
      End                                                               10710000
   /* Else Stmt.s.TIMEOUT = 600    this is the default if no timeout    10720000
                                   value can be retrieved from RSM      10730000
                                   variables !! */                      10740000
                                                                        10750000
   If Stmt.s.SECONDS = '' Then Stmt.s.SECONDS = 0                       10760000
   Else Do                                                              10770000
      If verify( Stmt.s.SECONDS, Number) > 0 Then Do                    10780000
         out.MSG = 'Invalid PROMPT value in RSM command on line' i,     10790000
                   ', expected: numeric value   found:' Stmt.s.SECONDS  10800000
         Call PrintSyntaxError                                          10810000
         LASTCC = 12                                                    10820000
         End                                                            10830000
      If Stmt.s.SECONDS < 0,                                            10840000
       & (Stmt.s.SECONDS < 5 ! Stmt.s.SECONDS > 3600),                  10850000
      Then Do                                                           10860000
         out.MSG = 'Invalid PROMPT value in RSM command on line' i,     10870000
                   ', expected: 0, or 5 < seconds < 3600   found:',     10880000
                   Stmt.s.SECONDS                                       10890000
         Call PrintSyntaxError                                          10900000
         LASTCC = 12                                                    10910000
         End                                                            10920000
      End                                                               10930000
                                                                        10940000
   Select                                                               10950000
      When abbrev('YES', Stmt.s.DEFAULT, 1 ) Then Stmt.s.DEFAULT = 'Y'  10960000
      When abbrev('NO', Stmt.s.DEFAULT, 1 ) Then Stmt.s.DEFAULT = 'N'   10970000
      When abbrev('WAIT', Stmt.s.DEFAULT, 1 ) Then Stmt.s.DEFAULT = 'W' 10980000
      When Stmt.s.DEFAULT = '' Then Stmt.s.DEFAULT = 'Y'                10990000
      Otherwise                                                         11000000
      out.MSG = 'Invalid PROMPT value in RSM command on line' i,        11010000
                ', expected: YES, NO, or WAIT   found:' Stmt.s.DEFAULT  11020000
      Call PrintSyntaxError                                             11030000
      LASTCC = 12                                                       11040000
      End                                                               11050000
                                                                        11060000
   Return 0                                                             11070000
                                                                        11080000
                                                                        11090000
ParseEXCI:                                                              11100000
                                                                        11110000
/*                                                                      11120000
     EXCI 'text' APPLID(cicsid)                                         11130000
*/                                                                      11140000
                                                                        11150000
   Parse Upper Arg CmdBuf                                               11160000
                                                                        11170000
   Parse Var CmdBuf c1 "APPLID(" Stmt.s.CID ")" c2                      11180000
   CmdBuf = c1 c2                                                       11181000
   Parse Var CmdBuf c1 "OPTIONS(" Stmt.s.OPTS ")" c2                    11182000
   CmdBuf = c1 c2                                                       11183000
                                                                        11184000
   Call MustBeBlank CmdBuf                                              11185000
                                                                        11186000
   If strip(Stmt.s.CID) = '*' Then Do                                   11187000
   /* Stmt.s.CID = ''                                                   11188000
      Do c = 1 to CICSID.0                                              11189000
         Stmt.s.CID = Stmt.s.CID CICSID.c                               11190000
         End*/                                                          11191000
      End                                                               11192000
   Else Stmt.s.CID = VerifyCID(Stmt.s.CID)                              11193000
                                                                        11194000
   Stmt.s.OPT.LIST = 1                                                  11195000
   Do w = 1 to words(Stmt.s.OPTS)                                       11196000
      word = word(Stmt.s.OPTS,w)                                        11197000
      Select                                                            11198000
         When abbrev('LIST', word, 1 ) Then Stmt.s.OPT.LIST = 1         11199000
         When abbrev('NOLIST', word, 3 ) Then Stmt.s.OPT.LIST = 2       11200000
         Otherwise                                                      11210000
         out.MSG = 'Invalid option found in EXCI command on line' i,    11220000
                   ', expected: LIST, NOLIST   found:' word             11230000
         Call PrintSyntaxError                                          11240000
         LASTCC = 12                                                    11250000
         End                                                            11260000
      End                                                               11270000
   Stmt.s.OPTS = ''                                                     11280000
   Stmt.s.OPTS = Stmt.s.OPTS word('LIST NOLIST',Stmt.s.OPT.LIST)        11290000
                                                                        11300000
   Parse Var Stmt.s.CMDLINE Trx .                                       11310000
   Select                                                               11320000
      When Trx = 'CEMT' Then Nop                                        11330000
      When Trx = 'CEDA' Then Nop                                        11340000
      When Trx = 'U7SVC' Then Nop                                       11341000
      Otherwise                                                         11350000
      out.MSG = 'Invalid transaction found in EXCI command on line' i,  11351000
                ', expected: CEMT, CEDA, U7SVC   found:' Trx            11352000
      Call PrintSyntaxError                                             11353000
      LASTCC = 12                                                       11354000
      End                                                               11355000
                                                                        11356000
   Return 0                                                             11357000
                                                                        11358000
                                                                        11359000
ParseWTOR:                                                              11359100
                                                                        11359200
/*                                                                      11359300
     WTOR 'text' TIMEOUT(60 reply) VALID(aaa bbb ccc)                   11359400
*/                                                                      11359500
   Number   = "0123456789"                                              11359600
                                                                        11359700
   Parse Upper Arg CmdBuf                                               11359800
                                                                        11359900
   Parse Var CmdBuf c1 "TIMEOUT(" Stmt.s.SECONDS Stmt.s.DEFAULT ")" c2  11360000
   CmdBuf = c1 c2                                                       11370000
   Parse Var CmdBuf c1 "VALID(" Stmt.s.VALID ")" c2                     11380000
   CmdBuf = c1 c2                                                       11390000
                                                                        11400000
   Call MustBeBlank CmdBuf                                              11410000
                                                                        11420000
   If Stmt.s.SECONDS = '' Then Stmt.s.SECONDS = 600                     11430000
   If verify( Stmt.s.SECONDS, Number) > 0 Then Do                       11440000
      out.MSG = 'Invalid TIMEOUT value in WTOR command on line' i,      11450000
                ', expected: numeric value   found:' Stmt.s.SECONDS     11460000
      Call PrintSyntaxError                                             11470000
      LASTCC = 12                                                       11470100
      End                                                               11470200
   If Stmt.s.SECONDS < 5,                                               11470300
    ! Stmt.s.SECONDS > 1800 Then Do                                     11470400
      out.MSG = 'Invalid TIMEOUT value in WTOR command on line' i,      11470500
                ', expected: 5 <= Timeout < 1800   found:',             11470600
                Stmt.s.SECONDS                                          11470700
      Call PrintSyntaxError                                             11470800
      LASTCC = 12                                                       11470900
      End                                                               11471000
                                                                        11472000
   If Stmt.s.VALID = '' Then Stmt.s.VALID = Stmt.s.DEFAULT              11473000
   If Stmt.s.VALID = '' Then Stmt.s.VALID = 'U'                         11474000
   Else If wordpos(Stmt.s.DEFAULT, Stmt.s.VALID) = 0 Then Do            11475000
      out.MSG = 'Invalid default reply in WTOR command on line' i,      11476000
                ', expected: 'Stmt.s.VALID'   found:' Stmt.s.DEFAULT    11477000
      Call PrintSyntaxError                                             11478000
      LASTCC = 12                                                       11479000
      End                                                               11480000
                                                                        11490000
   If Stmt.s.DEFAULT = '' Then Stmt.s.DEFAULT = word(Stmt.s.VALID, 1)   11500000
                                                                        11510000
   Return 0                                                             11520000
                                                                        11530000
                                                                        11540000
ParseDOM:                                                               11550000
                                                                        11560000
/*                                                                      11570000
     DOM DELAY(seconds)                                                 11580000
*/                                                                      11590000
   Number   = "0123456789"                                              11600000
                                                                        11610000
   Parse Upper Arg CmdBuf                                               11620004
                                                                        11630000
   Parse Var CmdBuf . c1 "DELAY(" Stmt.s.DELAY ")" c2                   11640000
   CmdBuf = c1 c2                                                       11650000
                                                                        11660000
   Call MustBeBlank CmdBuf                                              11670000
                                                                        11680000
   Stmt.s.DELAY = strip(Stmt.s.DELAY)                                   11690000
   If Stmt.s.DELAY = '' Then Stmt.s.DELAY = 0                           11700000
   If verify( Stmt.s.DELAY, Number) > 0 Then Do                         11710000
      out.MSG = 'Invalid DELAY value in DOM command on line' i,         11720000
                ', expected: numeric value   found:' Stmt.s.DELAY       11730000
      Call PrintSyntaxError                                             11740000
      LASTCC = 12                                                       11750000
      End                                                               11760000
   If Stmt.s.DELAY > 1800 Then Do                                       11770000
      out.MSG = 'Invalid DELAY value in DOM command on line' i,         11780000
                ', expected: 0 <= DELAY < 1800   found:',               11790000
                Stmt.s.DELAY                                            11800000
      Call PrintSyntaxError                                             11801000
      LASTCC = 12                                                       11801100
      End                                                               11801200
                                                                        11801300
   Return 0                                                             11801400
                                                                        11801500
                                                                        11801600
ParseMAIL:                                                              11801700
                                                                        11801800
/*                                                                      11801900
     MAIL                                                               11802000
     FROM:                                                              11803000
     TO:                                                                11804000
     CC:                                                                11805000
     BCC:                                                               11805113
     SUBJECT:                                                           11806000
     text line                                                          11807000
     text line                                                          11808000
     .                                                                  11809000
*/                                                                      11810000
   Do i = i+1 to SYSIN.0                                                11820000
      MAXCC = max(MAXCC, LASTCC)                                        11830000
      Call GetNextLine                                                  11840000
                                                                        11850000
      Select                                                            11860000
         When input = '' & i > SYSIN.0 Then Iterate                     11870000
         When left(input,1) = '*' Then Iterate                          11880000
                                                                        11890000
         When word1 = 'FROM:' Then Do                                   11900000
            Parse Var input . Stmt.s.MAILFROM                           11910000
            End                                                         11920000
                                                                        11930000
         When word1 = 'TO:' Then Do                                     11940000
            Parse Var input . Stmt.s.MAILTO                             11950000
            End                                                         11960000
                                                                        11970000
         When word1 = 'CC:' Then Do                                     11980000
            Parse Var input . Stmt.s.MAILCC                             11990000
            End                                                         12000000
                                                                        12010000
         When word1 = 'BCC:' Then Do                                    12011013
            Parse Var input . Stmt.s.MAILBCC                            12012013
            End                                                         12013013
                                                                        12014013
         When word1 = 'SUBJECT:' Then Do                                12020000
            Parse Var input . Stmt.s.SUBJECT                            12030000
            End                                                         12040000
                                                                        12050000
         When word1 = '.' Then Do                                       12060000
            If Stmt.s.MAILFROM = '' Then,                               12070000
               Stmt.s.MAILFROM = space('AOBATCH.'Glb.TIOCNJOB'.',       12080000
                                        Glb.TIOCPSTN'.'Glb.TIOCJSTN,    12090000
                                       '@AUA.COM',0)                    12100000
            Leave                                                       12110000
            End                                                         12120000
                                                                        12130000
         Otherwise                                                      12140000
         t = Stmt.s.TEXT.0 + 1                                          12150000
         Stmt.s.TEXT.t = input                                          12160000
         Stmt.s.TEXT.0 = t                                              12170000
         End                                                            12180000
      End                                                               12190000
   Return 0                                                             12200000
                                                                        12210000
                                                                        12220000
GetQString:                                                             12230000
                                                                        12240000
   /* extracts a QSTRING from Variable "input" */                       12250000
                                                                        12260000
   String = ''                                                          12270000
   input = strip(input)                                                 12280000
   dlm = left(input,1)                                                  12290000
   If dlm = "'" ! dlm = '"' Then Do                                     12300000
      dlm1 = 0                                                          12310000
      Do p = 2 to length(input)                                         12320000
         If substr(input,p,1) = dlm Then Do                             12330000
            If dlm1 = 0 Then Do                                         12340000
               dlm1 = 1                                                 12350000
               Iterate                                                  12360000
               End                                                      12370000
            End                                                         12380000
         Else Do                                                        12390000
            If dlm1 = 1 Then Leave                                      12400000
            End                                                         12410000
         String = String !! substr(input,p,1)                           12420000
         dlm1 = 0                                                       12430000
         End                                                            12440000
      If dlm1 = 0 Then Do                                               12450000
         out.MSG = 'Mis-matched delimiter in',                          12460000
                    Stmt.s.OPCODE,                                      12470000
                   'command on line' Stmt.s.LINENO                      12480000
         Call PrintSyntaxError                                          12490000
         LASTCC = 12                                                    12500000
         End                                                            12510000
      input = substr(input,p)                                           12520000
      End                                                               12530000
   Else Do                                                              12540000
      out.MSG = 'Invalid delimiter in',                                 12550000
                 Stmt.s.OPCODE,                                         12560000
                'command on line' Stmt.s.LINENO,                        12570000
                ', expected: '' or "   found:' dlm                      12580000
      Call PrintSyntaxError                                             12590000
      LASTCC = 12                                                       12600000
      End                                                               12610000
                                                                        12620000
   Return String                                                        12630000
                                                                        12640000
                                                                        12650000
VerifyCC: Procedure expose LASTCC MAXCC REPLY                           12660000
                                                                        12670000
   Parse arg op1 op op2                                                 12680000
   Interpret "If" op1 op "value('op2') Then c = 1; Else c = 0"          12690000
   Return c                                                             12700000
                                                                        12710000
                                                                        12720000
SetValue: Procedure expose Glb. MAXCC                                   12730000
                                                                        12740000
   Parse arg op1 op op2                                                 12750000
   old = value(op1, op2)                                                12760000
   Return old                                                           12770000
                                                                        12780000
                                                                        12790000
SortXCFGroup: Procedure expose PLXQUERY.                                12800000
                                                                        12810000
   If PLXQUERY.0 < 2 Then Return                                        12820000
   Do c = 1 to PLXQUERY.0                                               12830000
                                                                        12840000
      min.0 = c                                                         12850000
      min.1 = subword(PLXQUERY.c,1,1)                                   12860000
      min.2 = PLXQUERY.c                                                12870000
                                                                        12880000
      Do i = c+1 to PLXQUERY.0 Until c+1 = PLXQUERY.0                   12890000
         If subword(PLXQUERY.i,1,1) < min.1 Then Do                     12900000
            min.0 = i                                                   12910000
            min.1 = subword(PLXQUERY.i,1,1)                             12920000
            min.2 = PLXQUERY.i                                          12930000
            End                                                         12940000
         End                                                            12950000
                                                                        12960000
      /* swap current With lowest */                                    12970000
      If min.0 > c Then Do                                              12980000
         a = PLXQUERY.c                                                 12990000
         PLXQUERY.c = min.2                                             13000000
         i = min.0                                                      13010000
         PLXQUERY.i = a                                                 13020000
         End                                                            13030000
      End                                                               13040000
                                                                        13050000
   Return                                                               13060000
                                                                        13070000
                                                                        13080000
GetActiveCicsIds:                                                       13090000
                                                                        13100000
   Call PerformPLXQUERY                                                 13110000
   Call SortXCFGroup                                                    13120000
   CIDs = ''                                                            13130000
   Do p = 1 To PLXQUERY.0                                               13140000
      Parse Var PLXQUERY.p xcfmbr status system .                       13150000
      If status = 'ACTIVE' Then CIDs = CIDs xcfmbr                      13160000
      End                                                               13170000
   Return space(CIDs)                                                   13180000
                                                                        13190000
                                                                        13191000
Phase2: Procedure expose Glb. Src. Stmt. MAXCC LASTCC SOCKET. n         13192000
                                                                        13192100
   Parse arg lbound, hbound .                                           13192200
   If arg(2,'O') Then hbound = lbound                                   13192300
                                                                        13192400
   If trace() = 'I' Then Say 'Phase2' lbound'-'hbound                   13192500
                                                                        13192600
   Do s = lbound to hbound                                              13192700
      Select                                                            13192800
         When Stmt.s.OPCODE = 'IF' Then Do                              13192900
            c = VerifyCC(Stmt.s.OP1 Stmt.s.OP Stmt.s.OP2)               13193000
            Call PrintIf                                                13193100
            If c = 1 Then Do                                            13193200
               Call Phase2 s+1                                          13193300
               If Stmt.0.Exit = 1 Then Leave                            13193406
               If Stmt.s.ELSE > 0 Then Call PrintElse                   13193500
               End                                                      13193600
            Else Do                                                     13193700
               If Stmt.s.ELSE > 0 Then Do                               13193800
                  Call PrintElse                                        13193900
                  Call Phase2 Stmt.s.ELSE                               13194000
                  If Stmt.0.Exit = 1 Then Leave                         13194106
                  End                                                   13194200
               End                                                      13195000
            If Stmt.s.NEXT > 0 Then s = Stmt.s.NEXT - 1                 13196000
                               Else s = hbound                          13197000
            End                                                         13198000
                                                                        13199000
         When Stmt.s.OPCODE = 'DO' Then Do                              13200000
            Call PrintDo                                                13201000
            n = n + 1                                                   13202000
            Call Phase2 s+1, Stmt.s.LAST                                13202100
            If Stmt.0.Exit = 1 Then Leave                               13202206
            Call PrintEndDo                                             13202300
            s = Stmt.s.LAST + 1                                         13202400
            n = n - 1                                                   13202500
            End                                                         13202600
                                                                        13202700
         When Stmt.s.OPCODE = 'EXIT' Then Do                            13202800
            Stmt.0.Exit = 1                                             13202906
            Call PrintExit                                              13203000
            Leave                                                       13203100
            End                                                         13203200
                                                                        13203300
         Otherwise                                                      13203400
         Call ExecuteStmt s                                             13203500
         End                                                            13203600
                                                                        13203700
      MAXCC = max(MAXCC, LASTCC)                                        13203800
      End                                                               13203900
                                                                        13204000
   MAXCC = max(MAXCC, LASTCC)                                           13204100
   If trace() = 'I' Then Say 'Phase2' lbound'-'hbound 'Exit'            13204200
   Return                                                               13205000
                                                                        13206000
                                                                        13207000
ExecuteStmt:                                                            13208000
                                                                        13209000
   Parse Arg s                                                          13210000
                                                                        13220000
   If trace() = 'I' Then,                                               13230000
   Say left('Exec',15) s subword(Stmt.s.CMDLINE,1,8)                    13240000
                                                                        13250000
   Glb.CmdCnt = Glb.CmdCnt + 1                                          13260000
                                                                        13270000
   Select                                                               13280000
      When Stmt.s.OPCODE = 'HELP' Then Do                               13290000
         Call PrintHeader Stmt.s.CMDLINE                                13300000
         Call PrintHelp                                                 13310000
         LASTCC = 0                                                     13320000
         End                                                            13320100
                                                                        13320200
      When Stmt.s.OPCODE = 'RESETRC' Then Do                            13320300
         Call PrintHeader Stmt.s.CMDLINE                                13320400
         Call PrintReset                                                13320500
         LASTCC = 0                                                     13320600
         MAXCC = 0                                                      13320700
         End                                                            13320800
                                                                        13320900
      When Stmt.s.OPCODE = 'SET' Then Do                                13321000
         Call PrintHeader Stmt.s.CMDLINE                                13322000
                                                                        13323000
         If Stmt.s.OP1 = 'HOSTNAME',                                    13324000
          ! Stmt.s.OP1 = 'PORT' Then Call PerformCleanup                13325000
                                                                        13326000
         If Stmt.s.OP1 = 'APPLID',                                      13327000
          & Stmt.s.OP2 = '*' Then Stmt.s.OP2 = GetActiveCicsIds()       13328000
                                                                        13329000
         OldValue = SetValue(Stmt.s.VNAME Stmt.s.OP Stmt.s.OP2)         13330000
         Call PrintSet                                                  13340000
         End                                                            13350000
                                                                        13360000
      When Stmt.s.OPCODE = 'NOP' Then Do                                13370000
         Call PrintNop                                                  13380000
         End                                                            13390000
                                                                        13400000
      When Stmt.s.OPCODE = 'APPLID' Then Do                             13410000
         Glb.Cid = Stmt.s.CID                                           13420000
         Glb.cCid = Glb.Cid                                             13430000
         Call PrintHeader Stmt.s.CMDLINE, Glb.Cid                       13440000
         If SecurityCheck(s) = 0 Then,                                  13450000
            LASTCC = PerformEXCI(Stmt.s.CID, Stmt.s.CMDLINE, '')        13460000
         End                                                            13470000
                                                                        13480000
      When Stmt.s.OPCODE = 'EXCI' Then Do                               13490000
         If Stmt.s.CID = '' Then Do                                     13500000
            If Glb.Cid >< '' Then Stmt.s.CID = Glb.CID                  13510000
            Else Do                                                     13520000
               Call PrintHeader Stmt.s.CMDLINE, ''                      13530000
               out.MSG = 'No CICS Applid available for ',               13540000
                          word(Stmt.s.CMDLINE,1) 'Command'              13550000
               Call PrintSyntaxError                                    13560000
               LASTCC = 12                                              13570000
               End                                                      13580000
            End                                                         13590000
         If Stmt.s.CID = '*' Then Do                                    13600000
            Stmt.s.CID = GetActiveCicsIds()                             13610000
            If Stmt.s.CID = '' Then Do                                  13620000
               Call PrintHeader Stmt.s.CMDLINE, ''                      13630000
               out.MSG = 'No CICS is currently active '                 13640000
               LASTCC = 0                                               13650000
               End                                                      13660000
            End                                                         13670000
         Do c = 1 To words(Stmt.s.CID)                                  13680000
            Glb.cCID = word(Stmt.s.CID,c)                               13690000
            Call PrintHeader Stmt.s.CMDLINE, Glb.cCid                   13700000
            If SecurityCheck(s) = 0 Then,                               13710000
               LASTCC = PerformEXCI(Glb.cCID,,                          13720000
                                    Stmt.s.CMDLINE,,                    13730000
                                    Stmt.s.OPTS)                        13740000
            MAXCC = max(MAXCC, LASTCC)                                  13750000
            Call PrintTrailer                                           13760000
            End                                                         13770000
         End                                                            13780000
                                                                        13790000
      When Stmt.s.OPCODE = 'AOM' Then Do                                13800000
         Call PrintHeader Stmt.s.CMDLINE                                13810000
         If SecurityCheck(s) = 0 Then,                                  13820000
            LASTCC = PerformAOM()                                       13830000
         Call PrintTrailer                                              13840000
         End                                                            13841000
                                                                        13842000
      When Stmt.s.OPCODE = 'CMD' Then Do                                13843000
         Call PrintHeader Stmt.s.CMDLINE                                13844000
         If SecurityCheck(s) = 0 Then,                                  13845000
            LASTCC = PerformCMD()                                       13846000
         Call PrintTrailer                                              13847000
         End                                                            13848000
                                                                        13849000
      When Stmt.s.OPCODE = 'RSM' Then Do                                13850000
         Call PrintHeader Stmt.s.CMDLINE                                13860000
         If SecurityCheck(s) = 0 Then,                                  13870000
            LASTCC = PerformRSM()                                       13880000
         Call PrintTrailer                                              13890000
         End                                                            13900000
                                                                        13901000
      When Stmt.s.OPCODE = 'TSO' Then Do                                13902000
         Call PrintHeader Stmt.s.CMDLINE                                13903000
         LASTCC = PerformTSO()                                          13904000
         Call PrintTrailer                                              13905000
         End                                                            13906000
                                                                        13907000
      When Stmt.s.OPCODE = 'U7SVC' Then Do                              13907100
         Glb.Cid = Stmt.s.CID                                           13907200
         Glb.cCid = Glb.Cid                                             13907300
         Call PrintHeader Stmt.s.CMDLINE, Glb.Cid                       13907400
         If SecurityCheck(s) = 0 Then,                                  13907500
            LASTCC = PerformEXCI(Stmt.s.CID, Stmt.s.CMDLINE, '')        13907600
         End                                                            13907700
                                                                        13907800
      When Stmt.s.OPCODE = 'WTO' Then Do                                13908000
         Call PrintHeader Stmt.s.CMDLINE                                13909000
         If SecurityCheck(s) = 0 Then,                                  13910000
            LASTCC = PerformWTO()                                       13920000
         Call PrintTrailer                                              13930000
         End                                                            13940000
                                                                        13950000
      When Stmt.s.OPCODE = 'WTOR' Then Do                               13960000
         Call PrintHeader Stmt.s.CMDLINE                                13970000
         If SecurityCheck(s) = 0 Then,                                  13980000
            LASTCC = PerformWTOR()                                      13990000
         Call PrintTrailer                                              14000000
         End                                                            14010000
                                                                        14020000
      When Stmt.s.OPCODE = 'DOM' Then Do                                14030000
         Call PrintHeader Stmt.s.CMDLINE                                14040000
         If SecurityCheck(s) = 0 Then,                                  14050000
            LASTCC = PerformDOM()                                       14060000
         Call PrintTrailer                                              14070000
         End                                                            14080000
                                                                        14081000
      When Stmt.s.OPCODE = 'SMS' Then Do                                14082000
         Call PrintHeader Stmt.s.CMDLINE                                14083000
         If SecurityCheck(s) = 0 Then,                                  14084000
            LASTCC = PerformSMS()                                       14085000
         Call PrintTrailer                                              14086000
         End                                                            14087000
                                                                        14088000
      When Stmt.s.OPCODE = 'MAIL' Then Do                               14089000
         Call PrintHeader Stmt.s.CMDLINE                                14090000
         If SecurityCheck(s) = 0 Then,                                  14100000
            LASTCC = PerformMAIL()                                      14110000
         Call PrintTrailer                                              14120000
         End                                                            14130000
                                                                        14140000
      Otherwise Do                                                      14150000
         Call PrintHeader input                                         14160000
         out.MSG = 'Error in Phase 2,',                                 14170000
                   'Command not recognized:' Stmt.s.OPCODE              14180000
         Call PrintSyntaxError                                          14190000
         LASTCC = 12                                                    14200000
         End                                                            14210000
      End                                                               14220000
                                                                        14230000
   MAXCC = max(MAXCC, LASTCC)                                           14240000
   Return                                                               14250000
                                                                        14260000
                                                                        14270000
SecurityCheck:                                                          14280000
                                                                        14290000
   Parse Arg s                                                          14300000
   LASTCC = 0                                                           14310000
   Entity = 'AOBATCH.'Stmt.s.OPCODE                                     14320000
   Select                                                               14330000
      When Stmt.s.OPCODE = 'APPLID' Then Do                             14340000
         Entity = 'AOBATCH.EXCI.'Stmt.s.CID'.APPLID'                    14350000
         End                                                            14360000
      When Stmt.s.OPCODE = 'CMD' Then Do                                14370000
         Entity = Entity'.'word(Stmt.s.CMDLINE,1)                       14380000
         End                                                            14390000
      When Stmt.s.OPCODE = 'EXCI' Then Do                               14400000
         Entity = Entity'.'Glb.cCID'.'word(Stmt.s.CMDLINE,1)            14410000
         End                                                            14420000
      When Stmt.s.OPCODE = 'AOM' Then Do                                14430000
         Entity = 'AOBATCH.EXEC.'word(Stmt.s.CMDLINE,2)                 14440000
         End                                                            14450000
      When Stmt.s.OPCODE = 'MAIL' Then Nop                              14460000
      When Stmt.s.OPCODE = 'RSM' Then Do                                14470000
         /* AOBATCH.RSM.STOP.resource */                                14480000
         Entity = Entity'.'word(Stmt.s.RSMCMD,2)'.'word(Stmt.s.RSMCMD,3)14490000
         End                                                            14500000
      When Stmt.s.OPCODE = 'SMS' Then Nop                               14510000
      When Stmt.s.OPCODE = 'WTO' Then Nop                               14520000
      When Stmt.s.OPCODE = 'WTOR' Then Do                               14530000
         End                                                            14540000
      Otherwise                                                         14550000
      Entity = ''                                                       14560000
      End                                                               14570000
                                                                        14580000
   If Entity = '' Then LASTCC = 0                                       14590000
   Else Do                                                              14600000
      Signal Off Error                                                  14610000
      "RACHECK NOMSG CLASS(FACILITY) ENTITY("Entity") ACCESS(READ)"     14620000
      LASTCC = RC                                                       14630000
/*%INCLUDE AO$EXCE */                                                   14640000
      Select                                                            14650000
         When LASTCC = -3 Then Do                                       14660000
            Say                                                         14670000
            Say 'AO/Batch is not running in TSO/E Environment!'         14680000
            LASTCC = 20                                                 14690000
            Signal StopProcessing                                       14700000
            End                                                         14710000
         When LASTCC = 4 Then Do                                        14720000
            Say                                                         14730000
            Say 'AO/Batch Security warning'                             14740000
            Say 'CLASS(FACILITY) PROFILE('Entity') is not protected'    14750000
            LASTCC = 0                                                  14760000
            End                                                         14770000
         When LASTCC >= 8 Then Do                                       14780000
            Say                                                         14790000
            Say 'AO/Batch Security violation'                           14800000
            Say '         User' USERID() 'has insufficient authority',  14810000
                'to CLASS(FACILITY) PROFILE('Entity')'                  14820000
            Say 'AO/Batch Request failed,  ',                           14830000
                'RC('LASTCC', 'SYSRACFRC', 'SYSRACFRS')'                14840000
            End                                                         14850000
         Otherwise                                                      14860000
         End                                                            14870000
      End                                                               14880000
   Return LASTCC                                                        14890000
                                                                        14900000
                                                                        14910000
PrintHeader:                                                            14920000
   Parse arg Command, .                                                 14930000
   If arg(2,'E') Then Glb.cCID = arg(2)                                 14940000
   Say copies('_',131)                                                  14950000
   line = 'AO/Batch from System Automation, by Christian Kulovits'      14960000
   line = right(line, 131)                                              14970000
   line = overlay(date() time(), line, 1)                               14980000
   If Stmt.s.OPCODE = 'EXCI',                                           14990000
    ! Stmt.s.OPCODE = 'APPLID' Then Do                                  15000000
      If Glb.cCID >< '' Then,                                           15010000
      line = overlay('Applid( 'left(Glb.cCID,8)' )', line, 25)          15020000
      End                                                               15030000
   If n > 0 Then indent = right(n,2,'0') copies(' ',n * 3)              15040000
            Else indent = copies(' ',8)                                 15050000
   Say line                                                             15060000
   Say                                                                  15070000
   If s > 0 Then indent = right(Stmt.s.LINENO,6,'0') indent             15080000
   bindent = copies(' ',length(indent))                                 15090000
   Say indent !! Command                                                15100000
   Return                                                               15110000
                                                                        15120000
PrintTrailer:                                                           15130000
   Say                                                                  15140000
   Say 'AO/Batch Request completed, RC('LASTCC')'                       15150000
   Return                                                               15160000
                                                                        15170000
PrintEnd:                                                               15180000
   Say                                                                  15190000
   Say 'AO/Batch from System Automation ended with',                    15200000
       'RC('MAXCC')'                                                    15210000
   Return                                                               15220000
                                                                        15230000
PrintStop:                                                              15240000
   Say                                                                  15250000
   Say 'AO/Batch from System Automation ended abnormally with',         15260000
       'RC('MAXCC')'                                                    15270000
   Return                                                               15280000
                                                                        15290000
PrintNoCMD:                                                             15300000
   Say                                                                  15310000
   Say 'No command processed, RC('MAXCC')'                              15320000
   Return                                                               15330000
                                                                        15340000
PrintAppl:                                                              15350000
   Parse Var out.1 l +2 v1 +8 v2 +4 v3 +6 v4 +8 v5 +8 v6 +4 v7 +6 .     15360000
   Say                                                                  15370000
   Say 'CICS Application ID is now set to' Glb.cCid                     15380000
   Say                                                                  15390000
   Say '     Running on System:' v1 '  Level' v3 '   SMF Id:' v2        15400000
   Say                                                                  15410000
   Say '               JobName:' v4                                     15420000
   Say '           Cics Applid:' v5 '  Level' v7 '    Sysid:' V6        15430000
   Say                                                                  15440000
   If Glb.HostName >< v1 Then Do                                        15450000
      OldValue = SetValue('Glb.HostName' '=' v1)                        15460000
      Say '     HOSTNAME changed from' OldValue 'to' v1                 15470000
      End                                                               15480000
   Return                                                               15490000
                                                                        15500000
                                                                        15510000
PrintU7svc:                                                             15511000
   Return                                                               15519600
                                                                        15519700
                                                                        15519800
PrintCemt:                                                              15520000
   If left(out.1,length(in.1)) = in.1 Then Do                           15530000
      Say 'No response received'                                        15540000
      MAXCC = 8                                                         15550000
      Return                                                            15560000
      End                                                               15570000
                                                                        15580000
   NL = '15'x                                                           15590000
   Parse Var out.1 sf1 3 sf2 5 sf3 7 .                                  15600000
   TR.Length = c2d(sf1)                                                 15610000
   TR.MsgCount = c2d(sf2)                                               15620000
   TR.Severity = c2d(sf3)                                               15630000
   Say                                                                  15640000
   Say Trx 'Translate Stage:' right(TR.MsgCount,5),                     15650000
       'Message(s),  Severity('Tr.Severity')'                           15660000
   If TR.MsgCount > 0 Then Do                                           15670000
      TR.Msgs = substr(substr(out.1,7,TR.Length-6),2)                   15680000
      Do Until TR.Msgs = ''                                             15690000
         Parse Var TR.Msgs line (NL) TR.Msgs                            15700000
         Say line                                                       15710000
         End                                                            15720000
      End                                                               15730000
                                                                        15740000
   If TR.Severity < 8 ! (Trx = 'CEMT' & TR.Severity < 12) Then Do       15750000
      out.1 = substr(out.1,TR.Length+1)                                 15760000
      Parse Var out.1 sf1 3 sf2 5 sf3 7 .                               15770000
      EX.Length = c2d(sf1)                                              15780000
      EX.ResourceCount = c2d(sf2)                                       15790000
      EX.ErrorCode = c2d(sf3)                                           15800000
      Say Trx ' Execute Stage:' right(EX.ResourceCount,5),              15810000
          'Resource(s), Last Error('EX.ErrorCode')  ',                  15820000
           DFHEIMDS(EX.ErrorCode)                                       15830000
      Say                                                               15840000
      If EX.Length > 6 Then Do                                          15850000
         EX.Msgs = substr(substr(out.1,7,EX.Length-6),2)                15860000
         If wordpos('LIST',Option) > 0 Then Do Until EX.Msgs = ''       15870000
            Parse Var EX.Msgs line (NL) EX.Msgs                         15880000
            Say line                                                    15890000
            End                                                         15900000
         End                                                            15910000
      If EX.ErrorCode > 0 Then EX.Severity = 8                          15920000
                          Else EX.Severity = 0                          15930000
      MAXCC = max(TR.Severity, EX.Severity)                             15940000
      End                                                               15950000
   Else MAXCC = TR.Severity                                             15960000
   Return                                                               15970000
                                                                        15980000
PrintReset:                                                             15990000
   Say                                                                  16000000
   Say 'RESETRC done, highest Return Code was RC('MAXCC')'              16010000
   Return                                                               16020000
                                                                        16030000
PrintSet:                                                               16040000
   Say                                                                  16050000
   Say 'SET done,' Stmt.s.OP1 "changed from '"OldValue"'",              16060000
                                        "to '"Stmt.s.OP2"'"             16070000
   Return                                                               16080000
                                                                        16090000
PrintExit:                                                              16100000
   s = s + 1                                                            16110000
   Say                                                                  16120000
   Say indent !! 'EXIT'                                                 16121006
   Say                                                                  16122006
   Say 'AO/Batch processing stopping, MAXCC('MAXCC')'                   16130006
   Return                                                               16140000
                                                                        16150000
PrintIf:                                                                16160000
   indent = right(Stmt.s.LINENO,6,'0'),                                 16170000
            right(n,2,'0') copies(' ',n * 3)                            16180000
   Say                                                                  16190000
   Say indent !! 'IF 'Stmt.s.OP1'('value(stmt.s.OP1)')' Stmt.s.OP,      16200000
                      Stmt.s.OP2 'THEN'                                 16210000
   Return                                                               16220000
                                                                        16230000
PrintElse:                                                              16240000
   indent = right(Stmt.s.ELSE,6,'0'),                                   16250000
            right(n,2,'0') copies(' ',n * 3)                            16260000
   Say                                                                  16270000
   Say indent !! 'ELSE'                                                 16280000
   Return                                                               16290000
                                                                        16300000
PrintNop:                                                               16310000
   indent = right(Stmt.s.LINENO,6,'0'),                                 16320000
            right(n,2,'0') copies(' ',n * 3)                            16330000
   Say indent !! Stmt.s.CMDLINE                                         16340000
   Return                                                               16350000
                                                                        16360000
PrintDo:                                                                16370000
   indent = right(Stmt.s.LINENO,6,'0'),                                 16380000
            right(n,2,'0') copies(' ',n * 3)                            16390000
   Say indent !! 'DO'                                                   16400000
   Return                                                               16410000
                                                                        16420000
PrintEndDo:                                                             16430000
   indent = right(Stmt.s.LAST,6,'0'),                                   16440000
            right(n,2,'0') copies(' ',n * 3)                            16450000
   Say indent !! 'END'                                                  16460000
   Return                                                               16470000
                                                                        16480000
PrintHelp:                                                              16490000
   HelpLine = 0                                                         16500000
   Do i = 1 To sourceline()                                             16510000
      Line = sourceline(i)                                              16520000
      If HelpLine = 1 Then Do                                           16530000
         If wordpos('</help>', Line) > 0 Then Leave                     16540000
         Say strip(Line, 'Trailing')                                    16550000
         End                                                            16560000
      Else Do                                                           16570000
         If wordpos('<help>', Line) > 0 Then Do                         16580000
            HelpLine = 1                                                16590000
            Iterate                                                     16600000
            End                                                         16610000
         End                                                            16620000
      End                                                               16630000
   If HelpLine = 0 Then Do                                              16640000
      Say 'Sorry, no help is currently available !'                     16650000
      Say                                                               16660000
      End                                                               16670000
   Return                                                               16680000
                                                                        16690000
PrintSyntaxError:                                                       16700000
                                                                        16710000
   Say                                                                  16720000
   Say strip(out.MSG)                                                   16730000
   Return                                                               16740000
                                                                        16750000
PrintEXCIError:                                                         16760000
                                                                        16770000
   Say                                                                  16780000
   Say 'External CICS Interface request failed,  ' strip(out.MSG)       16790000
   Say                                                                  16800000
   Say 'Application:' cs.applid                                         16810000
   Say '    Program:' cs.prog                                           16820000
   Say 'Transaction:' cs.tran                                           16830000
   Say '     Userid:' cs.userid                                         16840000
   Say                                                                  16850000
   Say '     Diagnose Data:' space(rcc)                                 16860000
   Say '  EXCI Flow Status:' out.DIDFLOW                                16870000
   v = strip(out.AC,,'0')                                               16880000
   If symbol('RXDPL.RCMAP.'v) = 'VAR' Then Do                           16890000
      v = substr(RXDPL.RCMAP.v,7)                                       16900000
      v = translate(v,' ','_')                                          16910000
      End                                                               16920000
   Else v = ''                                                          16930000
   Say '  EXCI Reason Code:' out.AC '    ' v                            16940000
   v = strip(out.RESP,,'0')                                             16950000
   If symbol('RXDPL.RCMAP.'v) = 'VAR' Then Do                           16960000
      v = substr(RXDPL.RCMAP.v,7)                                       16970000
      v = translate(v,' ','_')                                          16980000
      End                                                               16990000
   Else v = ''                                                          17000000
   Say '  EXEC Return Code:' out.RESP '    ' v                          17010000
   Say '  EXEC Reason Code:' out.RESP2                                  17020000
   Say '  EXEC  Abend Code:' out.ABEND                                  17030000
   Return                                                               17040000
                                                                        17050000
DFHEIMDS: Procedure                                                     17060000
   Parse Arg RC                                                         17070000
   MSG.0   = ''                                                         17080000
   MSG.1   = 'NOT FOUND'                                                17090000
   MSG.2   = 'CLASS NOT FOUND'                                          17100000
   MSG.3   = 'Error'                                                    17110000
   MSG.4   = 'BEGINS With DFH'                                          17120000
   MSG.5   = 'CHANGE INVALID'                                           17130000
   MSG.6   = 'CANNOT NEWCOPY'                                           17140000
   MSG.7   = 'NOT AUTHORIZED'                                           17150000
   MSG.8   = 'OPTION CONFLICT'                                          17160000
   MSG.9   = 'PRIORITY > 255'                                           17170000
   MSG.10  = 'NOT FOR CONSOLE'                                          17180000
   MSG.11  = 'PROGRAM NOT FOUND'                                        17190000
   MSG.12  = 'BROWSE Error'                                             17200000
   MSG.13  = 'INVALID ATI / TTI'                                        17210000
   MSG.14  = 'IS NOT INTRA'                                             17220000
   MSG.15  = 'OPEN/SWITCH FAIL'                                         17230000
   MSG.16  = 'SDUMP BUSY'                                               17240000
   MSG.17  = 'NOT SUCCESSFUL'                                           17250000
   MSG.18  = '0 > TRIGGER > 32767'                                      17260000
   MSG.19  = 'NOT FOR INDIRECT'                                         17270000
   MSG.20  = '0 > MAXIMUM > 999'                                        17280000
   MSG.21  = 'IS NOT EXTRA'                                             17290000
   MSG.22  = 'OPEN/CLOSE FAILED'                                        17300000
   MSG.23  = 'SDUMP SUPPRESSED'                                         17310000
   MSG.24  = 'BEGINS With C'                                            17320000
   MSG.25  = 'JACD I/O Error'                                           17330000
   MSG.26  = 'JACD LOGIC Error'                                         17340000
   MSG.27  = 'NOT FOR SMF'                                              17350000
   MSG.28  = 'ALREADY EXISTS'                                           17360000
   MSG.29  = 'CATALOG I/O Error'                                        17370000
   MSG.30  = '32 > MAXTASKS > 999'                                      17380000
   MSG.31  = 'NOT FOR REMOTE'                                           17390000
   MSG.32  = 'NOSTG DSALIMIT'                                           17400000
   MSG.33  = '0 > AGING > 65535'                                        17410000
   MSG.34  = 'AKP NOT IN SYSTEM'                                        17420000
   MSG.35  = 'MAXTASK < AMAXTASK'                                       17430000
   MSG.36  = 'NOT IN SYSTEM'                                            17440000
   MSG.37  = 'ENA/DISA FAILED'                                          17450000
   MSG.38  = '200 > AKP > 65535'                                        17460000
   MSG.39  = 'CATALOG FULL'                                             17470000
   MSG.40  = '2M > DSALIMIT > 16MB'                                     17480000
   MSG.41  = '1 > MAXACTIVE > 999'                                      17490000
   MSG.42  = 'INVALID DUMPCODE'                                         17500000
   MSG.43  = 'FAILING'                                                  17510000
   MSG.44  = '500 > RUN. > 2700000'                                     17520000
   MSG.45  = '100 > TIME > 3600000'                                     17530000
   MSG.46  = 'BAD TRANSACTION CLASS'                                    17540000
   MSG.47  = 'TIME < SCANDELAY'                                         17550000
   MSG.48  = 'CEILING REACHED'                                          17560000
   MSG.49  = '1 > MROBATCH > 255'                                       17570000
   MSG.50  = '10M > EDSALIMIT > 1G'                                     17580000
   MSG.51  = 'CLOSE FAILED'                                             17590000
   MSG.52  = 'NOT FOR BDAM'                                             17600000
   MSG.53  = 'CLOCK INOPERATIVE'                                        17610000
   MSG.54  = 'NOT VALID VTAM'                                           17620000
   MSG.55  = 'NOT FOR PATH'                                             17630000
   MSG.56  = 'OPEN FILE'                                                17640000
   MSG.57  = 'BEING CLOSED'                                             17650000
   MSG.58  = 'BEING IMMCLOSED'                                          17660000
   MSG.59  = '0 > SCANDELAY > 5000'                                     17670000
   MSG.60  = 'NOT FOR SNASVCMG'                                         17680000
   MSG.61  = 'NOT FOR THIS TASK'                                        17690000
   MSG.62  = 'NOT FOR YOUR TERM'                                        17700000
   MSG.63  = 'NOT FOR YOUR CU'                                          17710000
   MSG.64  = 'NOT FOR YOUR LINE'                                        17720000
   MSG.65  = 'Queue IS DISABLED'                                        17730000
   MSG.66  = 'NOSTG EDSALIMIT'                                          17740000
   MSG.67  = 'PARTIAL DUMP'                                             17750000
   MSG.68  = 'DDNAME NOT FOUND'                                         17760000
   MSG.69  = 'BEING ACQUIRED'                                           17770000
   MSG.70  = 'BEING FORCECLOSED'                                        17780000
   MSG.71  = 'NOT FOR HOLD PROG'                                        17790000
   MSG.72  = 'LOAD FAILED'                                              17800000
   MSG.73  = 'SDUMP FAILED'                                             17810000
   MSG.74  = 'NOT CLOSED'                                               17820000
   MSG.75  = 'NOT DISABLED'                                             17830000
   MSG.76  = 'CLOSE REQUESTED'                                          17840000
   MSG.77  = 'BEING OPENED'                                             17850000
   MSG.78  = 'BEING UNENABLED'                                          17860000
   MSG.79  = 'BEING DISABLED'                                           17870000
   MSG.80  = 'READY FOR RECOVER'                                        17880000
   MSG.81  = 'READY FOR DUMP'                                           17890000
   MSG.82  = 'START/SWITCH FAIL'                                        17900000
   MSG.83  = 'DLI NOT ACTIVE'                                           17910000
   MSG.84  = 'INVALID INTERVAL'                                         17920000
   MSG.85  = 'OUT & ACQ INVALID'                                        17930000
   MSG.86  = 'SEE MSG DFH3768'                                          17940000
   MSG.87  = 'SEE MSG DFH3786'                                          17950000
   MSG.88  = 'NOT FOR MAPSET'                                           17960000
   MSG.89  = 'SEE MSG DFH3771'                                          17970000
   MSG.90  = 'NOT FOR PARTITION'                                        17980000
   MSG.91  = 'SEE MSG DFH3773'                                          17990000
   MSG.92  = 'SEE MSG DFH3787'                                          18000000
   MSG.93  = 'SEE MSG DFH3775'                                          18010000
   MSG.94  = 'SEE MSG DFH3776'                                          18020000
   MSG.95  = 'SEE MSG DFH3777'                                          18030000
   MSG.96  = 'SEE MSG DFH3778'                                          18040000
   MSG.97  = 'SEE MSG DFH3779'                                          18050000
   MSG.98  = 'SEE MSG DFH3780'                                          18060000
   MSG.99  = 'SEE MSG DFH3781'                                          18070000
   MSG.100 = 'SEE MSG DFH3791'                                          18080000
   MSG.101 = 'ONLY FOR VTAM'                                            18090000
   MSG.102 = 'GOING OUT'                                                18100000
   MSG.103 = 'SPECIFY NUMBER'                                           18110000
   MSG.104 = 'NUMBER Error'                                             18120000
   MSG.105 = 'NEGPOLL INVALID'                                          18130000
   MSG.106 = '> 20000'                                                  18140000
   MSG.107 = 'INVALID ENDOFDAY'                                         18150000
   MSG.108 = 'MAX ! SHUTDOWN'                                           18160000
   MSG.109 = 'LINE DCB NOT OPEN'                                        18170000
   MSG.110 = 'JOURNAL NOT FOUND'                                        18180000
   MSG.111 = 'SET FAILED'                                               18190000
   MSG.112 = 'REMOVE FAILED'                                            18200000
   MSG.113 = 'REQUEST FAILED'                                           18210000
   MSG.114 = 'FILECOUNT > 0'                                            18220000
   MSG.115 = 'NOT OPEN'                                                 18230000
   MSG.116 = 'BACKOUT FAILED'                                           18240000
   MSG.117 = 'DAT X NOT READY'                                          18250000
   MSG.118 = '> MAXIMUM'                                                18260000
   MSG.119 = 'NOT LUC'                                                  18270000
   MSG.120 = 'PREV IRLM CLEANUP'                                        18280000
   MSG.121 = 'NO LOCAL DLI'                                             18290000
   MSG.122 = 'CONNECTION NOT ACQD'                                      18300000
   MSG.123 = 'IRLM REQUEST FAIL'                                        18310000
   MSG.124 = 'IN PROGRESS'                                              18320000
   MSG.125 = 'IRLM NOT UP YET'                                          18330000
   MSG.126 = 'NO IRLM SUPPORT'                                          18340000
   MSG.127 = 'ALREADY CONNECTED'                                        18350000
   MSG.128 = 'RESOURCE MISSING'                                         18360000
   MSG.129 = 'STATS MISSING'                                            18370000
   MSG.130 = 'IS SIT PARAMETER'                                         18380000
   MSG.131 = 'CANNOT LOAD PLT'                                          18390000
   MSG.132 = 'ALREADY EXISTS'                                           18400000
   MSG.133 = 'NO DATASET'                                               18410000
   MSG.134 = 'DLI I/F Error'                                            18420000
   MSG.135 = 'PURGE FAILED'                                             18430000
   MSG.136 = 'FILE IN USE'                                              18440000
   MSG.137 = 'ONLY FOR BDAM'                                            18450000
   MSG.138 = 'STOPPED'                                                  18460000
   MSG.139 = 'SEE MSG DFH3798'                                          18470000
   MSG.140 = 'PROGRAM IS URM'                                           18480000
   MSG.141 = 'IN USE'                                                   18490000
   MSG.142 = 'IN USE BY ICE'                                            18500000
   MSG.143 = 'IN USE BY PCT'                                            18510000
   MSG.144 = 'NOT RELEASED'                                             18520000
   MSG.145 = 'DELETE FAILED'                                            18530000
   MSG.146 = 'WORK PENDING'                                             18540000
   MSG.147 = 'NOT OUTSERVICE'                                           18550000
   MSG.148 = 'IN USE BY TCT'                                            18560000
   MSG.149 = 'AUTOINSTALLED'                                            18570000
   MSG.150 = 'IS ENABLED Exit'                                          18580000
   MSG.151 = 'INV DTRPROGRAM'                                           18590000
   MSG.152 = 'IN USE BY AID'                                            18600000
   MSG.153 = 'NOT FOR SESSION'                                          18610000
   MSG.154 = 'NOT FOR PIPELINE'                                         18620000
   MSG.155 = 'NOT DISCARDABLE'                                          18630000
   MSG.156 = 'NOT LOCAL SYSTEM'                                         18640000
   MSG.157 = 'NOT FOR SYSTEM'                                           18650000
   MSG.158 = 'NOT FOR MODEL'                                            18660000
   MSG.159 = 'NO ACTION'                                                18670000
   MSG.160 = 'CANNOT LOAD XLT'                                          18680000
   MSG.161 = 'ISC NOT DEFINED'                                          18690000
   MSG.162 = 'ALREADY ACTIVE'                                           18700000
   MSG.163 = 'JOURNAL NOT TAPE'                                         18710000
   MSG.164 = 'JOURNAL NOT SL'                                           18720000
   MSG.165 = 'NO BWO SUPPORT'                                           18730000
   MSG.166 = 'DSNB IS INVALID'                                          18740000
   MSG.167 = 'DSNB BDAM OR PATH'                                        18750000
   MSG.168 = 'UPDATE COUNT > 0'                                         18760000
   MSG.169 = 'DSN NOT SMS MGD'                                          18770000
   MSG.170 = 'BWO Error'                                                18780000
   MSG.171 = 'DFHTMP Error'                                             18790000
   MSG.172 = 'PRESET SIGNON ERR'                                        18800000
   MSG.173 = 'NOT FOR CPSVCMG'                                          18810000
   MSG.174 = 'PRM UNAVAILABLE'                                          18820000
   MSG.175 = 'NOT When XLN DONE'                                        18830000
   MSG.176 = 'INV PROGAUTOINST'                                         18840000
   MSG.177 = 'INV PROGAUTOCTLG'                                         18850000
   MSG.178 = 'INV PROGAUTOEXIT'                                         18860000
   MSG.179 = 'FREE NOT COMPLETE'                                        18870000
   MSG.180 = 'BEING RELEASED'                                           18880000
   MSG.181 = 'REUSE DEFINED'                                            18890000
   MSG.182 = 'UNBLOCKED DEFINED'                                        18900000
   MSG.183 = '16 < MAX. < 16777215'                                     18910000
   MSG.184 = 'FORMAT NOT VARBLE'                                        18920000
   MSG.185 = 'NO LSRPOOL'                                               18930000
   MSG.186 = 'NEVER OPENED'                                             18940000
   MSG.187 = 'INVALID FREQUENCY'                                        18950000
   MSG.188 = '1 > PURGET. > 1000000'                                    18960000
   MSG.189 = 'INVALID PSDINT'                                           18970000
   MSG.190 = 'NOT With XRF'                                             18980000
   MSG.191 = 'SETLOGON FAILURE'                                         18990000
   MSG.192 = 'BACK LEVEL VTAM'                                          19000000
   MSG.193 = 'ACB CLOSED'                                               19010000
   MSG.194 = 'RECOVERY Error'                                           19020000
   MSG.195 = 'DEFERRED'                                                 19030000
   MSG.196 = 'NOT FOR LOCAL SYS'                                        19040000
   MSG.197 = 'SEE MSG DFH3799'                                          19050000
   MSG.198 = 'ONLY FOR APPC'                                            19060000
   MSG.199 = 'ESM INACTIVE'                                             19070000
   MSG.200 = 'REGISTER Error'                                           19080000
   MSG.201 = 'DEREGISTER Error'                                         19090000
   MSG.202 = 'AIDS CANCELED'                                            19100000
   MSG.203 = 'ALREADY IN USE'                                           19110000
   MSG.204 = 'SUFFIX NOT FOUND'                                         19120000
   MSG.205 = 'INVALID SUFFIX'                                           19130000
   MSG.206 = 'NOT REQUIRED'                                             19140000
   MSG.207 = 'STILL CLOSING'                                            19150000
   MSG.208 = 'NO AIDS CANCELED'                                         19160000
   MSG.209 = 'INVALID IDLE'                                             19170000
   MSG.210 = 'NOT If IN RESYNC'                                         19180000
                                                                        19190000
   If RC > 210 Then Do                                                  19200000
      RC = 'unknown'                                                    19210000
      MSG.RC = 'unknown'                                                19220000
      End                                                               19230000
   Return MSG.RC                                                        19240000
                                                                        19250000
                                                                        19260000
PerformEXCI:                                                            19270000
                                                                        19280000
   MAXCC = 0                                                            19290000
   Parse Upper Arg CICSid, Command, Option                              19300000
   Trx = word(Command,1)                                                19310000
                                                                        19320000
   rcc = RXDPL('INIT')                                                  19330000
                                                                        19340000
   Drop cs.                                                             19350000
   cs.applid = CICSid                                                   19360000
   cs.prog = 'AOMEXCI'                                                  19370000
   cs.tran = 'CSMI'                                                     19380000
   cs.userid = userid()                                                 19390000
/*                                                                      19400000
    If a DPL request has been issued specifying a USERID parameter, the 19410000
    userid specified is subject to a surrogate user security if         19420000
    SURROGCHK=YES is specified in the EXCI options table, DFHXCOPT.  The19430000
    surrogate security check verifies whether the EXCI batch region's   19440000
    userid is authorized as a surrogate of the userid specified on the  19450000
    DPL call.                                                           19460000
                                                                        19470000
    If you want surrogate user checking, ensure that the EXCI batch     19480000
    region's userid has READ access to the profile userid.DFHEXCI in the19490000
    SURROGAT general resource class, where userid is the userid         19500000
    specified on the DPL call.                                          19510000
                                                                        19520000
    If you don't want surrogate user security checking, specify         19530000
    SURROGCHK=NO in the DFHXCOPT options table.                         19540000
*/                                                                      19550000
/* If cs.userid = 'CA7' Then cs.userid = 'AOM'*/                        19560000
                                                                        19570000
                                                                        19580000
   Drop in.                                                             19590000
   in.1 = ''                                                            19600000
   in.1 = overlay(Glb.TIOCNJOB, in.1, 1)                                19610000
   in.1 = overlay(Glb.TIOCPSTN, in.1, 9)                                19620000
   in.1 = overlay(Glb.TIOCJSTN, in.1, 17)                               19630000
   in.1 = overlay(copies('00'x,16), in.1, 25)                           19640000
   in.1 = overlay(Command, in.1, 43)                                    19650000
   in.1 = overlay(d2c(length(Command),2), in.1, 41)                     19660000
   in.0 = length(in.1)                                                  19670000
                                                                        19680000
   Drop out.                                                            19690000
   out.0 = 32500                                                        19700000
                                                                        19710000
   rcc = RXDPL('LINK', 'cs.', 'in.', 'out.')                            19720000
                                                                        19730000
   If symbol('out.DIDFLOW') = 'LIT' Then Do                             19740000
      out.DIDFLOW = 'N'                                                 19750000
      Parse Var rcc out.AC .                                            19760000
      out.RESP = 'n/a'                                                  19770000
      out.RESP2 = 'n/a'                                                 19780000
      out.ABEND = 'n/a'                                                 19790000
      out.MSG = ''                                                      19800000
      End                                                               19810000
                                                                        19820000
   If out.DIDFLOW = 'Y' Then Do                                         19830000
      Select                                                            19831000
         When Trx = "APPLID" Then Call PrintAppl                        19832018
         When Trx = "U7SVC" Then Call PrintU7svc                        19833000
         Otherwise                                                      19850000
         Call PrintCemt                                                 19851000
         End                                                            19860000
      End                                                               19861000
   Else Do /* out.DIDFLOW = 'N' */                                      19870000
      Call PrintEXCIError                                               19880000
      If out.AC = RXDPL.NO_CICS,                                        19890000
       ! out.AC = RXDPL.NO_CICS_IRC_STARTED,                            19900000
      Then MAXCC = 4                                                    19900100
      Else MAXCC = 16                                                   19900200
      End                                                               19900300
                                                                        19900400
   rcc = RXDPL('TERM')                                                  19900500
   Return MAXCC                                                         19900600
                                                                        19900700
                                                                        19900800
PerformAOM:                                                             19900900
                                                                        19901000
   Call PerformProlog                                                   19902000
   c = dlm !! Glb.TIOCNJOB                                              19903000
   c = c !! dlm !! 'n/a'                                                19904000
   c = c !! dlm !! Stmt.s.TEXT.0                                        19905000
   c = c !! dlm !! Stmt.s.TEXT.1                                        19906000
   c = c !! dlm                                                         19907000
   Call SockSendRequest "AOM ." c                                       19908000
   Call PerformEpilog                                                   19909000
   Return LASTCC                                                        19910000
                                                                        19920000
                                                                        19930000
PerformCMD:                                                             19940000
                                                                        19950000
   Call PerformProlog                                                   19960000
   c = dlm !! Glb.TIOCNJOB                                              19970000
   c = c !! dlm !! 'n/a'                                                19980000
   c = c !! dlm !! Stmt.s.TEXT.0                                        19990000
   c = c !! dlm !! Stmt.s.TEXT.1                                        20000000
   c = c !! dlm                                                         20010000
   Call SockSendRequest "CMD ." c                                       20020000
   Call PerformEpilog                                                   20030000
   Return LASTCC                                                        20040000
                                                                        20050000
                                                                        20060000
PerformRSM:                                                             20070000
                                                                        20080000
   Call PerformProlog                                                   20090000
   c = dlm !! Glb.TIOCNJOB                                              20100000
   c = c !! dlm !! 'n/a'                                                20110000
   c = c !! dlm !! Stmt.s.RSMCMD                                        20120000
   c = c !! dlm !! Stmt.s.ENV                                           20130000
   c = c !! dlm !! Stmt.s.TIMEOUT                                       20131000
   c = c !! dlm !! Stmt.s.SECONDS                                       20132000
   c = c !! dlm !! Stmt.s.DEFAULT !! dlm                                20133000
   Call SockSendRequest "RSM ." c                                       20134000
   Call PerformEpilog                                                   20135000
   Return LASTCC                                                        20136000
                                                                        20137000
                                                                        20138000
PerformTSO:                                                             20139000
                                                                        20140000
   x = outtrap('line.','*','CONCAT')                                    20150000
   Signal Off Error                                                     20160000
   Interpret 'Address TSO "'Stmt.s.TEXT.1'"'                            20170000
   LASTCC = RC                                                          20180000
/*%INCLUDE AO$EXCE */                                                   20190000
   x = outtrap('OFF')                                                   20200000
   Say                                                                  20210000
   Do l = 1 To Line.0                                                   20220000
      Say Line.l                                                        20230000
      End                                                               20240000
   Return LASTCC                                                        20250000
                                                                        20260000
                                                                        20270000
PerformWTO:                                                             20280000
                                                                        20290000
   Call PerformProlog                                                   20300000
   c = dlm !! Glb.TIOCNJOB                                              20310000
   c = c !! dlm !! 'n/a'                                                20320000
   c = c !! dlm !! Stmt.s.TEXT.0                                        20330000
   do t = 1 to Stmt.s.TEXT.0                                            20340000
      c = c !! dlm !! Stmt.s.TEXT.t                                     20350000
      If t > 1 Then Say bindent '   'Stmt.s.TEXT.t                      20360000
      End                                                               20370000
   c = c !! dlm                                                         20380000
   Call SockSendRequest "WTO ." c                                       20390000
   Call PerformEpilog                                                   20400000
   Return LASTCC                                                        20410000
                                                                        20420000
                                                                        20421000
PerformWTOR:                                                            20422000
                                                                        20423000
   Call PerformProlog                                                   20423100
   c = dlm !! Glb.TIOCNJOB                                              20423200
   c = c !! dlm !! 'n/a'                                                20423300
   c = c !! dlm !! Stmt.s.TEXT.0                                        20423400
   c = c !! dlm !! Stmt.s.TEXT.1                                        20423500
   c = c !! dlm !! Stmt.s.SECONDS                                       20423600
   c = c !! dlm !! Stmt.s.DEFAULT                                       20423700
   c = c !! dlm !! Stmt.s.VALID                                         20423800
   c = c !! dlm                                                         20423900
   Call SockSendRequest "WTOR ." c                                      20424000
   Call PerformEpilog                                                   20425000
   Parse Var Line . 'Reply to WTOR is;' REPLY .                         20426000
   Return LASTCC                                                        20427000
                                                                        20428000
                                                                        20429000
PerformDOM:                                                             20430000
                                                                        20440000
   Call PerformProlog                                                   20450000
   c = dlm !! Glb.TIOCNJOB                                              20460000
   c = c !! dlm !! 'n/a'                                                20470000
   c = c !! dlm !! Stmt.s.DELAY                                         20480000
   c = c !! dlm                                                         20490000
   Call SockSendRequest "DOM ." c                                       20500000
   Call PerformEpilog                                                   20510000
   Return LASTCC                                                        20520000
                                                                        20530000
                                                                        20540000
PerformSMS:                                                             20550000
                                                                        20560000
   Call PerformProlog                                                   20570000
   c = dlm !! Glb.TIOCNJOB                                              20580000
   c = c !! dlm !! 'n/a'                                                20590000
   c = c !! dlm !! Stmt.s.SMSNO                                         20600000
   c = c !! dlm !! Stmt.s.SMSTEXT !! dlm                                20610000
   Call SockSendRequest "SMS ." c                                       20620000
   Call PerformEpilog                                                   20630000
   Return LASTCC                                                        20640000
                                                                        20650000
                                                                        20660000
PerformMAIL:                                                            20670000
                                                                        20680000
   Say bindent'   From:' Stmt.s.MAILFROM                                20690000
   Say bindent'     To:' Stmt.s.MAILTO                                  20700000
   Say bindent'     Cc:' Stmt.s.MAILCC                                  20710000
   Say bindent'    BCc:' Stmt.s.MAILBCC                                 20711013
   Say bindent'Subject:' Stmt.s.SUBJECT                                 20720000
   Call PerformProlog                                                   20730000
   c = dlm !! Glb.TIOCNJOB                                              20740000
   c = c !! dlm !! 'n/a'                                                20750000
   c = c !! dlm !! Stmt.s.MAILFROM                                      20760000
   c = c !! dlm !! Stmt.s.MAILTO                                        20770000
   c = c !! dlm !! Stmt.s.MAILCC                                        20780000
   c = c !! dlm !! Stmt.s.MAILBCC                                       20781013
   c = c !! dlm !! Stmt.s.SUBJECT                                       20790000
   c = c !! dlm !! Stmt.s.TEXT.0                                        20800000
   do t = 1 to Stmt.s.TEXT.0                                            20810000
      c = c !! dlm !! Stmt.s.TEXT.t                                     20820000
      Say bindent'        ' Stmt.s.TEXT.t                               20830000
      End                                                               20840000
   c = c !! dlm                                                         20850000
   Call SockSendRequest "MAIL ." c                                      20860000
   Call PerformEpilog                                                   20870000
   Return LASTCC                                                        20880000
                                                                        20890000
                                                                        20900000
PerformPLXQUERY:                                                        20910000
                                                                        20920000
   Call PerformProlog                                                   20930000
   c = dlm !! Glb.TIOCNJOB                                              20940000
   c = c !! dlm !! 'n/a'                                                20950000
   c = c !! dlm !! 'PLXQUERY'                                           20960000
   c = c !! dlm !! 'GROUP'                                              20970000
   c = c !! dlm !! 'DFHIR000'                                           20980000
   c = c !! dlm                                                         20990000
   Call SockSendRequest "PLXQUERY ." c                                  21000000
   Call SockReceiveData                                                 21010000
   Parse Var RESULT LASTCC Packet                                       21020000
   If LASTCC = 0 Then Do                                                21030000
      Parse Var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data   21040000
      Parse Var Data dlm 2 Lines (dlm) Data                             21050000
                                                                        21060000
      Parse Var Data lLine (dlm) CC LASTCC (dlm) Data                   21070000
      Do i = 1 by 1 While length(Data) > 0                              21080000
         Parse Var Data lLine (dlm) Data                                21090000
         Parse Var Data PLXQUERY.i +(lLine) (dlm) Data                  21100000
         End                                                            21110000
      PLXQUERY.0 = i-1                                                  21120000
      End                                                               21130000
   Else Signal StopProcessing                                           21140000
   Return                                                               21150000
                                                                        21160000
                                                                        21170000
PerformProlog:                                                          21180000
                                                                        21190000
   ppMaxRetry = 3                                                       21191011
   If Socket.SocketId = '' Then Do ppRetry = 1 to ppMaxRetry            21200011
      LASTCC = SockInit()                                               21210000
      If LASTCC = 0 Then Do                                             21220000
         LASTCC = SockConnect(Glb.HostName, Glb.Port, 3 20)             21230000
         If LASTCC = 0 Then Do                                          21240000
            LASTCC = SockSendId()                                       21250000
            If LASTCC = 0 Then Do                                       21260011
               LASTCC = SockReceiveId()                                 21261011
               If LASTCC > 0 Then Do                                    21262011
                  If ppRetry < ppMaxRetry Then Do                       21263211
                     Say "++ "Src.Exec !!,                              21263311
                         "TCP/IP Connection Setup failed, rc="LASTCC    21263411
                     Call PerformCleanup                                21263611
                     Say "++ "Src.Exec !!,                              21263711
                         "TCP/IP Connection Cleanup completed,",        21263811
                         "starting retry" ppRetry+1                     21263911
                     "WAIT SECONDS(5)"                                  21264111
                     End                                                21264211
                  Iterate                                               21264311
                  End                                                   21264411
               Leave                                                    21265011
               End                                                      21270011
            End                                                         21271011
         End                                                            21280000
      If LASTCC > 0 Then Signal StopProcessing                          21290011
      End                                                               21301011
                                                                        21310000
   dlm = '00'x                                                          21320000
   Return                                                               21330000
                                                                        21340000
                                                                        21350000
PerformEpilog:                                                          21360000
   Call SockReceiveData                                                 21370000
   Parse Var RESULT LASTCC Packet                                       21380000
   If LASTCC = 0 Then Do                                                21390000
      Parse Var Packet 1 LinkId 9 DataType 17 lReply 19 lSend 21 Data   21400000
      Parse Var Data dlm 2 Lines (dlm) Data                             21410000
                                                                        21420000
      i = 0                                                             21430000
      Say                                                               21440000
      If length(Data) > 0 Then Do                                       21450000
         Do While length(Data) > 0                                      21460000
            Parse Var Data lLine (dlm) Line (dlm) Data                  21470000
            If i = 0 Then Do                                            21480000
               i = 1                                                    21490000
               Parse Var Line CC LASTCC Line                            21500000
               If datatype(LASTCC) = 'CHAR' Then LASTCC = 12            21510000
               End                                                      21520000
            Say Line                                                    21530000
            End                                                         21540000
         End                                                            21550000
      Else Do                                                           21560000
         LASTCC = 16                                                    21570000
         Say 'No Response received from TCPIP server program'           21580011
         End                                                            21590000
      End                                                               21600000
   Else Do                                                              21610011
      Signal StopProcessing                                             21611011
      End                                                               21612011
                                                                        21620000
/* Call SockSendRequest "DISCONNECT"                                    21630000
   Call SockDisconnect                                                  21640000
   Call SockTerminate */                                                21650000
   Return LASTCC                                                        21660000
                                                                        21670000
                                                                        21680000
PerformCleanup:                                                         21690000
                                                                        21700000
/* Teminate all existing EXCI connections */                            21710000
                                                                        21720000
/* Teminate Socket connection */                                        21730000
   If Socket.SocketId >< '' Then Do                                     21740000
      Call SockSendRequest "DISCONNECT"                                 21750000
      Call SockDisconnect                                               21760000
      Call SockTerminate                                                21770000
      End                                                               21780000
   Return                                                               21790000
                                                                        21800000
                                                                        21810000
                                                                        21820000
ProcessAfHost:                                                          21830000
   Call SYSVGET 'AOSYSID', 'AOTASK', 'AOSUBSYS', 'AOSMFID'              21840000
   Call GLBVGET 'AOTTYPE', 'AOTEXT', 'AOCONNM'                          21850000
                                                                        21860000
   If AOTTYPE = 'WTO' Then Do                                           21870000
      Return                                                            21880000
      End                                                               21890000
                                                                        21900000
   If AOTTYPE = 'CMD' ! AOTTYPE = 'TOD' Then Do                         21910000
      Parse Upper Var Arg arg1 arg2 arg3 arg4 arg5 arg6 .               21920000
                                                                        21930000
      If arg2 = '.' Then arg2 = ''                                      21940000
      activity = space(arg1 arg2)                                       21950000
                                                                        21960000
      Select                                                            21970000
/*%INCLUDE AO$HELP */                                                   21980000
                                                                        21990000
         When activity = 'START' Then Do                                22000000
            "TRAP DEL("Src.TrapId"*)"                                   22010000
            If arg3 = '' Then SrvPort = Glb.Port                        22020000
                         Else SrvPort = arg3                            22030000
            Signal Off Error                                            22040000
            "COMM STOP TYPE(TCPIP)",                                    22050000
                       "PORTNUMBER("SrvPort")"                          22060000
            "COMM START TYPE(TCPIP)",                                   22070000
                       "PORTNUMBER("SrvPort")",                         22080000
                       "AFPACKET(OFF)",                                 22090000
                       "CONNECT_EXEC("Src.Exec")"                       22100000
/*%INCLUDE AO$EXCE */                                                   22110000
            End                                                         22120000
                                                                        22130000
         When activity = 'ENABLE' Then Do                               22140000
            "TRAP CHANGE("Src.TrapId"*) ENABLE"                         22150000
            End                                                         22160000
                                                                        22170000
         When activity = 'DISABLE' Then Do                              22180000
            "TRAP CHANGE("Src.TrapId"*) DISABLE"                        22190000
            End                                                         22200000
                                                                        22210000
         When activity = 'MANAGE CONNECTION' Then Do                    22220000
            rc = COMADMIN('TAKE', arg4)                                 22230000
                                                                        22240000
            If RC = 0 Then Do                                           22250000
               Call ConnectionManager arg3, arg4, arg6                  22260000
               If RESULT > 0 Then Do                                    22270000
                  Data = 'Disconnected ...'                             22271000
                  Out.LinkId = ""                                       22272000
                  Out.dType = "DATARERR"                                22273000
                  Out.lReply = 0                                        22274000
                  Out.lData = length(Data)                              22275000
                                                                        22276000
                  Buffer = ''                                           22277000
                  Buffer = overlay(Out.LinkId,        Buffer, 1, 8)     22278000
                  Buffer = overlay(Out.dType,         Buffer, 9, 8)     22279000
                  Buffer = overlay(d2c(Out.lReply,2), Buffer, 17, 2)    22280000
                  Buffer = overlay(d2c(Out.lData,2),  Buffer, 19, 2)    22290000
                  Buffer = overlay(Data,              Buffer, 21)       22300000
                                                                        22310000
                  RC = COMSDRCV(arg4, Buffer, 'SEND')                   22320000
                  End                                                   22330000
               End                                                      22340000
            End                                                         22350000
                                                                        22360000
         When activity = 'STOP' Then Do                                 22370000
            "TRAP DEL("Src.TrapId"*)"                                   22380000
            If arg3 = '' Then SrvPort = Glb.Port                        22390000
                         Else SrvPort = arg3                            22400000
            Signal Off Error                                            22410000
            "COMM STOP TYPE(TCPIP)",                                    22420000
                       "PORTNUMBER("SrvPort")"                          22430000
/*%INCLUDE AO$EXCE */                                                   22440000
            End                                                         22450000
                                                                        22460000
         Otherwise                                                      22470000
         Queue "Exec" Src.Exec "does not support activity" activity     22480000
         End                                                            22490000
      End                                                               22500000
                                                                        22510000
   If AOTTYPE = 'COM' Then Do                                           22520000
                                                                        22530000
      Call GLBVGET 'AOMATNUM'                                           22540000
                                                                        22550000
      AOMATNUM = AOMATNUM                                               22560000
                                                                        22570000
      RC = COMSDRCV(,, 'RECEIVE',4096)                                  22580000
                                                                        22590000
      Packet = COMDATA.1                                                22600000
      Void = c2x(Packet)                                                22610000
      Parse Var Packet 1 In.LinkId,                                     22620000
                       9 In.dType,                                      22630000
                      17 In.lReply,                                     22640000
                      19 In.lSend,                                      22650000
                      21 Data                                           22660000
                                                                        22670000
      If a2e(In.dType) = 'ID' Then Do                                   22670100
         In.LinkId = a2e(In.LinkId)                                     22670200
         In.dType  = a2e(In.dType)                                      22670300
         In.lReply = reverse(In.lReply)                                 22670400
         In.lSend  = reverse(In.lSend)                                  22670500
         Data = a2e(Data)                                               22670600
         End                                                            22670700
                                                                        22670800
      In.lReply = c2d(In.lReply)                                        22670900
      In.lSend  = c2d(In.lSend)                                         22671000
                                                                        22672000
      If In.dType = 'ID' Then Do                                        22673000
         Parse Var Data . 'NAME=' Conn.Name ';' .                       22674000
         Parse Var Data . 'VERSION=' Conn.Version ';' .                 22675000
         Parse Var Data . 'MAINTENANCE=' Conn.Maint ';' .               22676000
         Parse Var Data . 'DATA=' Conn.DType ';' .                      22677000
         Parse Var Data . 'CLIENTID=' Conn.ConnId ';' .                 22678000
         Parse Var Data . 'REPLY=' Conn.Reply ';' .                     22679000
                                                                        22680000
         Select                                                         22690000
            When Conn.DType = 'EBCDIC' Then Nop                         22700000
            When Conn.DType = 'ASCII' Then Nop                          22710000
            When Conn.DType = '' Then Conn.DType = 'EBCDIC'             22720000
            Otherwise                                                   22730000
            Say "++ "Src.Exec": Invalid ID record, found DATA=" !!,     22740000
                                Conn.DType                              22750000
            Return 12                                                   22760000
            End                                                         22770000
                                                                        22780000
         Select                                                         22781000
            When Conn.Reply = 'YES' Then Nop                            22782000
            When Conn.Reply = 'NO' Then Nop                             22783000
            When Conn.Reply = '' Then Conn.Reply = 'NO'                 22784000
            Otherwise                                                   22785000
            Say "++ "Src.Exec": Invalid ID record, found REPLY=" !!,    22786000
                                Conn.Reply                              22787000
            Return 12                                                   22788000
            End                                                         22789000
                                                                        22789100
         If Conn.Reply = "YES" Then Do                                  22789200
            Data = "NAME="Src.Exec";" !!,                               22789300
                   "VERSION=1;" !!,                                     22789400
                   "MAINTENANCE=INITIAL," !!,                           22789500
                   " (c) Copyright Christian Kulovits 2003;" !!,        22789600
                   "DATA="Conn.DType";" !!,                             22789700
                   "REPLY=NO;"                                          22789800
                                                                        22789900
            Out.LinkId = In.LinkId                                      22790000
            Out.dType = "ID"                                            22800000
            Out.lReply = 0                                              22810000
            Out.lData = length(Data)                                    22820000
                                                                        22830000
            Buffer = ''                                                 22840000
            Buffer = overlay(Out.LinkId,        Buffer, 1, 8)           22850000
            Buffer = overlay(Out.dType,         Buffer, 9, 8)           22860000
            Buffer = overlay(d2c(Out.lReply,2), Buffer, 17, 2)          22870000
            Buffer = overlay(d2c(Out.lData,2),  Buffer, 19, 2)          22880000
            Buffer = overlay(Data,              Buffer, 21)             22890000
                                                                        22900000
            RC = COMSDRCV(, Buffer, 'SEND')                             22910000
            End                                                         22920000
                                                                        22930000
         Do i = 1 To 10                                                 22940010
            RC = COMADMIN('ASSIGN', Conn.ConnId)                        22950000
            If RC = 0 Then Leave                                        22960000
            If i < 10 Then "WAIT SECONDS(1)"                            22970010
            Else Do                                                     22971010
               Say "++ "Src.Exec": COMADMIN ASSIGN failed, RC="RC       22971110
               Return 12                                                22971210
               End                                                      22972010
            End                                                         22980000
                                                                        22990000
        "TRAP ADD("Src.TrapId"CONN"AOMATNUM")",                         23000000
             "TOD(*)",                                                  23010000
             "ENABLE LOG",                                              23020000
             "ACTION('EX "Src.Exec" ''MANAGE CONNECTION "AOMATNUM,      23030000
                         Conn.ConnId In.Linkid Conn.DType"''')"         23040000
                                                                        23050000
         RC = COMADMIN('GIVE', Conn.ConnId, 120)                        23060010
         If RC > 0 Then Do                                              23061011
            Say "++ "Src.Exec": COMADMIN GIVE failed, RC="RC            23064011
            Return 12                                                   23065011
            End                                                         23066011
         End                                                            23080000
      End                                                               23090000
                                                                        23100000
/*%INCLUDE AO$INFO */                                                   23110000
   Return                                                               23120000
                                                                        23130000
                                                                        23140000
                                                                        23150000
ConnectionManager:                                                      23160000
                                                                        23170000
   Parse Arg MatNo, Conn.ConnId, Conn.DType                             23180014
                                                                        23190000
   Do Forever                                                           23200000
                                                                        23210000
      Packet = ''                                                       23220000
      In.lSend = 0                                                      23230000
      Do While length(Packet) < In.lSend + 20                           23240000
         RC = COMSDRCV(Conn.Connid,, 'RECEIVE',4096)                    23250000
         If RC = 0 Then Do                                              23260000
            Void = c2x(COMDATA.1)                                       23270000
            If Packet = '' Then Do                                      23280000
               Parse Var COMDATA.1 1 In.LinkId,                         23290000
                                   9 In.dType,                          23300000
                                  17 In.lReply,                         23310000
                                  19 In.lSend,                          23320000
                                  21 In.cData                           23330015
               If Conn.DType = "ASCII" Then Do                          23340000
                  In.LinkId = a2e(In.LinkId)                            23350000
                  In.dType  = a2e(In.dType)                             23360000
                  In.lReply = reverse(In.lReply)                        23370000
                  In.lSend  = reverse(In.lSend)                         23380000
                  In.cData   = a2e(In.cData)                            23390015
                  End                                                   23391000
               Packet = In.LinkId !!,                                   23392000
                        In.dType !!,                                    23393000
                        In.lReply !!,                                   23394000
                        In.lSend !!,                                    23395000
                        In.cData                                        23396015
               In.lSend  = c2d(In.lSend)                                23397000
               End                                                      23398000
            Else Do                                                     23399000
               If Conn.DType = "ASCII" Then COMDATA.1 = a2e(COMDATA.1)  23400009
               Packet = Packet !! COMDATA.1                             23410000
               End                                                      23420000
            End                                                         23430000
         Else Do                                                        23440000
            Say "++ COMSDRCV RECEIVE failed, RC="RC                     23450000
            Return 16                                                   23460000
            End                                                         23470000
         End                                                            23480000
                                                                        23490000
/*%INCLUDE AO$TRACE */                                                  23500000
                                                                        23510000
      Parse Var Packet 1 In.LinkId,                                     23520000
                       9 In.dType,                                      23530000
                      17 In.lReply,                                     23540000
                      19 In.lSend,                                      23550000
                      21 Data                                           23560000
      In.lReply = c2d(In.lReply)                                        23570000
      In.lSend  = c2d(In.lSend)                                         23580000
                                                                        23590000
      Parse Var Data arg1 arg2 .                                        23600000
                                                                        23610000
      If arg2 = '.' Then arg2 = ''                                      23620000
      activity = space(arg1 arg2)                                       23630000
                                                                        23640000
      Select                                                            23650000
                                                                        23660000
         When activity = 'CMD' Then Do                                  23670000
            Parse Var Data . . CBUF                                     23680000
            Parse Var CBUF dlm +1,                                      23690000
                           JobName (dlm),                               23700000
                           JobId (dlm),                                 23710000
                           Text.0 (dlm),                                23720000
                           Command (dlm),                               23730000
                           .                                            23740000
            l = 0                                                       23750000
            Call ExecCMD                                                23760000
            Line.0 = l                                                  23770000
            End                                                         23780000
                                                                        23790000
         When activity = 'AOM' Then Do                                  23800000
            Parse Var Data . . CBUF                                     23810000
            Parse Var CBUF dlm +1,                                      23820000
                           JobName (dlm),                               23830000
                           JobId (dlm),                                 23840000
                           Text.0 (dlm),                                23850000
                           Command (dlm),                               23860000
                           .                                            23870000
            l = 0                                                       23880000
            Call ExecAOM                                                23890000
            Line.0 = l                                                  23900000
            End                                                         23910000
                                                                        23920000
         When activity = 'RSM' Then Do                                  23930000
            Parse Var Data . . CBUF                                     23940000
            Parse Var CBUF dlm +1,                                      23941000
                           JobName (dlm),                               23942000
                           JobId (dlm),                                 23943000
                           Command (dlm),                               23944000
                           Environment (dlm),                           23945000
                           Timeout (dlm),                               23946000
                           Seconds (dlm),                               23947000
                           Default (dlm),                               23948000
                           .                                            23949000
            l = 0                                                       23950000
            Call ExecRSM Command,,                                      23960000
                         Environment,,                                  23970000
                         Timeout,,                                      23980000
                         Seconds,,                                      23990000
                         Default                                        24000000
            Line.0 = l                                                  24010000
            End                                                         24020000
                                                                        24030000
         When activity = 'WTO' Then Do                                  24040000
            Parse Var Data . . CBUF                                     24050000
            Parse Var CBUF dlm +1,                                      24060000
                           JobName (dlm),                               24070000
                           JobId (dlm),                                 24080000
                           Text.0 (dlm),                                24090000
                           Text                                         24100000
            l = 0                                                       24110000
            Call ExecWTO                                                24120000
            Line.0 = l                                                  24130000
            End                                                         24140000
                                                                        24150000
         When activity = 'WTOR' Then Do                                 24160000
            Parse Var Data . . CBUF                                     24170000
            Parse Var CBUF dlm +1,                                      24180000
                           JobName (dlm),                               24190000
                           JobId (dlm),                                 24200000
                           Text.0 (dlm),                                24210000
                           Text.1 (dlm),                                24220000
                           Seconds (dlm),                               24230000
                           Default (dlm),                               24240000
                           Valid (dlm),                                 24250000
                           .                                            24260000
            l = 0                                                       24270000
            Call ExecWTOR                                               24280000
            Line.0 = l                                                  24290000
            End                                                         24300000
                                                                        24310000
         When activity = 'DOM' Then Do                                  24320000
            Parse Var Data . . CBUF                                     24330000
            Parse Var CBUF dlm +1,                                      24340000
                           JobName (dlm),                               24350000
                           JobId (dlm),                                 24360000
                           DomDelay (dlm),                              24370000
                           .                                            24380000
            l = 0                                                       24390000
            Call ExecDOM DomDelay                                       24400000
            Line.0 = l                                                  24410000
            End                                                         24420000
                                                                        24430000
         When activity = 'SMS' Then Do                                  24440000
            Parse Var Data . . CBUF                                     24450000
            Parse Var CBUF dlm +1,                                      24460000
                           JobName (dlm),                               24470000
                           JobId (dlm),                                 24480000
                           Number (dlm),                                24490000
                           MsgText (dlm),                               24500000
                           .                                            24510000
            l = 0                                                       24520000
            Call ExecSMS Number, MsgText                                24530000
            Line.0 = l                                                  24540000
            End                                                         24550000
                                                                        24560000
         When activity = 'MAIL' Then Do                                 24570000
            Parse Var Data . . CBUF                                     24580000
            Parse Var CBUF dlm +1,                                      24590000
                           JobName (dlm),                               24600000
                           JobId (dlm),                                 24610000
                           Mailfrom (dlm),                              24620000
                           Mailto (dlm),                                24630000
                           Mailcc (dlm),                                24640000
                           Mailbcc (dlm),                               24641013
                           Subject (dlm),                               24650000
                           Text.0 (dlm),                                24660000
                           Text                                         24670000
            l = 0                                                       24680000
            Call ExecMAIL                                               24690000
            Line.0 = l                                                  24700000
            End                                                         24710000
                                                                        24720000
         When activity = 'PLXQUERY' Then Do                             24730000
            Parse Var Data . . CBUF                                     24740000
            Parse Var CBUF dlm +1,                                      24750000
                           JobName (dlm),                               24760000
                           JobId (dlm),                                 24770000
                           Function (dlm),                              24780000
                           Parm1 (dlm),                                 24790000
                           Parm2 (dlm) .                                24800000
            l = 0                                                       24810000
            Call ExecPLXQUERY                                           24820000
            Line.0 = l                                                  24830000
            End                                                         24840000
                                                                        24850000
         When activity = 'DISCONNECT' Then Do                           24860000
            Call DOM 120                                                24870000
            Leave                                                       24880000
            End                                                         24890000
                                                                        24900000
         Otherwise                                                      24910000
         Line.0 = 1                                                     24920000
         Line.1 = "Exec" Src.Exec "does not support activity" activity  24930000
         End                                                            24940000
                                                                        24950000
      dlm = '00'x                                                       24960000
      COMReply = dlm !! Line.0 !! dlm                                   24970000
      Do l = 1 To Line.0                                                24980000
         Line.l = strip(Line.l,'T')                                     24990000
         COMReply = COMReply !! length(Line.l) !! dlm !! Line.l !! dlm  25000000
         End                                                            25010000
                                                                        25020000
      Out.LinkId = In.LinkId                                            25030000
      Out.dType = "DATARESP"                                            25040000
      Out.lReply = 0                                                    25050000
      Out.lData = length(COMReply)                                      25060000
                                                                        25070000
      Out.lReply = d2c(Out.lReply,2)                                    25080000
      Out.lData = d2c(Out.lData,2)                                      25090000
                                                                        25090100
      If Conn.DType = "ASCII" Then Do                                   25090200
         Out.LinkId = e2a(Out.LinkId)                                   25090300
         Out.dType = e2a(Out.dType)                                     25090400
         Out.lData = reverse(Out.lData)                                 25090500
         COMReply = e2a(COMReply)                                       25090600
         End                                                            25090700
                                                                        25090800
      Buffer = ''                                                       25090900
      Buffer = overlay(Out.LinkId, Buffer, 1, 8)                        25091000
      Buffer = overlay(Out.dType,  Buffer, 9, 8)                        25092000
      Buffer = overlay(Out.lReply, Buffer, 17, 2)                       25093000
      Buffer = overlay(Out.lData,  Buffer, 19, 2)                       25094000
      Buffer = overlay(COMReply,   Buffer, 21)                          25095000
                                                                        25096000
      Do While length(Buffer) > In.lReply                               25097000
         RC = COMSDRCV(Conn.Connid, left(Buffer,In.lReply), 'SEND')     25098000
         Buffer = substr(Buffer,In.lReply+1)                            25099000
         If RC > 0 Then Return 16                                       25100000
         End                                                            25110000
      RC = COMSDRCV(Conn.Connid, Buffer, 'SEND')                        25120000
      If RC > 0 Then Return 16                                          25130000
      End                                                               25140000
                                                                        25150000
   Return 0                                                             25160000
                                                                        25170000
                                                                        25180000
ExecCMD:                                                                25190000
                                                                        25200000
   l = 1                                                                25210000
   Resp.0 = 0                                                           25220000
   RC = REDIRECT("Resp.", "*")                                          25230000
   Call On Error Name ExecError                                         25240000
   "OPER '"Command"' RESP "                                             25250000
/*%INCLUDE AO$EXCE */                                                   25260000
   Line.1 = 'END 'RC                                                    25270000
   RC = REDIRECT("OFF")                                                 25280000
   Do r = 1 To Resp.0                                                   25290000
      l = l + 1                                                         25300000
      Line.l = Resp.r                                                   25310000
      End                                                               25320000
   Return                                                               25330000
                                                                        25340000
ExecError:                                                              25350000
   pad = 16   /* Pad size */                                            25360000
   pc  = "."  /* Pad character */                                       25370000
   Line.2 = left("Check method",pad,pc) "Exception condition detected." 25380000
   Line.3 = left("Exception type",pad,pc) condition("c")                25390000
   Line.4 = left("Source line #",pad,pc) SIGL                           25400000
   Line.5 = left("Source",pad,pc) strip(sourceline(SIGL),"t")           25410000
   Line.6 = left("Failed cmd",pad,pc) condition("d")                    25420000
   l = 6                                                                25430000
   Return                                                               25440000
                                                                        25450000
                                                                        25460000
ExecAOM:                                                                25461000
                                                                        25462000
   l = 1                                                                25463000
   Call On Error  Name ExecError                                        25464000
   Signal On Syntax Name ExecAOMSyntaxError                             25465000
   Interpret "Call" Command                                             25466000
   If symbol('RESULT') = 'VAR' Then Do                                  25467000
      RC = word(RESULT,1)                                               25468000
      If datatype(RC) = 'CHAR' Then RC = 4                              25469000
      End                                                               25470000
   Else RC = 4                                                          25480000
   Line.1 = 'END 'RC                                                    25490000
/*%INCLUDE AO$EXCE */                                                   25500000
/*%INCLUDE AO$EXCS */                                                   25510000
   Do i = 1 to queued()                                                 25511000
      l = l + 1                                                         25512000
      Parse Pull Line.l                                                 25513000
      End                                                               25514000
   Return                                                               25515000
                                                                        25515100
ExecAOMSyntaxError:                                                     25515200
   pad = 16   /* Pad size */                                            25515300
   pc  = "."  /* Pad character */                                       25515400
   Line.1 = 'END 'RC                                                    25515500
   Line.2 = left("Check method",pad,pc) "Exception condition detected." 25515600
   Line.3 = left("Exception type",pad,pc) condition("c")                25515700
   Line.4 = left("Source line #",pad,pc) SIGL                           25515800
   Line.5 = left("Source",pad,pc) strip(sourceline(SIGL),"t")           25515900
   Line.6 = left("Failed cmd",pad,pc) condition("d")                    25516000
   Line.7 = left("REXX error",pad,pc) RC !! "," errortext(RC)           25516100
   l = 7                                                                25516200
   Return                                                               25516300
                                                                        25516400
                                                                        25516500
ExecRSM:                                                                25516600
                                                                        25516700
   Parse Arg Command, Environment, Timeout, Seconds, Default            25516800
   Parse Upper Var Command . Activity Resource Options                  25516900
                                                                        25517000
   Select                                                               25518000
      When Environment = '*' Then Environment = AOSYSID                 25519000
      When Environment = ''  Then Environment = AOSYSID                 25520000
      When Environment = 'SY1' Then Nop                                 25530000
      When Environment = 'SY2' Then Nop                                 25540000
      When Environment = 'SY3' Then Nop                                 25550000
      When Environment = 'SY4' Then Nop                                 25560000
      When Environment = 'SY5' Then Nop                                 25570000
      Otherwise                                                         25580000
      l = l + 1                                                         25590000
      Line.l = 'ABEND 999  Invalid Environment' Environment             25600000
      Return                                                            25610000
      End                                                               25620000
                                                                        25630000
   RC = SHARVGET("SYSTEM","AOM.WTO.")                                   25640000
   RCF = word(Command,1)                                                25650000
                                                                        25660000
   Select                                                               25670000
      When Activity = 'START' Then Do                                   25680000
         Msg.Success = AOM.Wto.MsgPrefix'403I *RCF' Resource            25690000
         Msg.Failure = AOM.Wto.MsgPrefix'403E *RCF' Resource            25700000
         If Timeout = '' Then Call GetTimeout                           25710000
         End                                                            25720000
      When Activity = 'STOP' Then Do                                    25730000
         Msg.Success = AOM.Wto.MsgPrefix'404I *RCF' Resource            25740000
         Msg.Failure = AOM.Wto.MsgPrefix'404E *RCF' Resource            25750000
         If Timeout = '' Then Call GetTimeout                           25760000
         End                                                            25770000
      Otherwise Do                                                      25780000
         RC = REDIRECT("Resp.", "*")                                    25790000
         "OPER '"Command"' RESP "                                       25800000
         l = 1                                                          25810000
         Line.l = 'END 'RC                                              25820000
         RC = REDIRECT("OFF")                                           25830000
         Do r = 1 To Resp.0                                             25840000
            l = l + 1                                                   25850000
            Line.l = Resp.r                                             25860000
            End                                                         25870000
         Return                                                         25880000
         End                                                            25890000
      End                                                               25900000
/* Msg.Error = 'KAO02017 Resource' Resource */                          25910000
/*                                                                      25920000
KAO02013 Request STOP ignored. Resource T4 is unrecoverable and must be 25930000
reset. (KAORRCFF)                                                       25940000
   KAO02013 Request EVENT ignored. Resource TEST is unrecoverable       25950000
   and must be reset. (KAORREVF)                                        25960000
   KAO09010 Requested resource TEST1 not found.                         25970000
   KAO02017 Resource LLA already in START state. Event cancelled.       25980000
     (KAORRRSF)                                                         25990000
*/                                                                      26000000
/* KAO02017  = 'KAO02017 Resource' Resource */                          26010000
   KAO02017  = 'KAO02017 *' Resource                                    26020000
   Msg.Error = AOM.Wto.MsgPrefix'000E'                                  26030000
/* KAO02013  = 'KAO02013 * Resource' Resource */                        26040000
   KAO02013  = 'KAO02013 *' Resource                                    26050000
/* KAO09010  = 'KAO09010 Requested resource' Resource */                26060000
   KAO09010  = 'KAO09010 *' Resource                                    26070000
                                                                        26080000
/* KAO09048 Resource/Group name(TCICS44) is invalid. */                 26090000
   KAO09048  = 'KAO09048 * name('Resource')'                            26100000
                                                                        26110000
/* KAO09006 Function ..... not found. */                                26120000
                                                                        26130000
/*                                                                      26130116
   šAOP0405 '0' IS NOT A VALID SECONDS LIMIT   KUL 20090128             26130216
*/                                                                      26130316
   If Timeout > 0 Then SECONDS = "SECONDS("Timeout")"                   26131016
                  Else SECONDS = ''                                     26132016
                                                                        26133016
   Do Retry = 1 To 2                                                    26140000
      "WAIT WTO('"Msg.Success" *',",                                    26150000
               "'"Msg.Failure" *',",                                    26160000
               "'"KAO02017" *',",                                       26170000
               "'"Msg.Error" *',",                                      26180000
               "'"KAO02013" *',",                                       26190000
               "'"KAO09010" *',",                                       26200000
               "'"KAO09048" *')",                                       26210000
           "AFTER('OPER ''"Command"''')" SECONDS                        26220016
/*         "SECONDS("Timeout")"*/                                       26230016
                                                                        26240000
      RC = GLBVGET('AOCASE')                                            26250000
                                                                        26260000
      Select                                                            26270000
         When AOCASE=1 Then Do                                          26280000
            l = l + 1                                                   26290000
            Line.l = 'END 0  Request completed successfully'            26300000
            End                                                         26310000
         When AOCASE=2 Then Do                                          26320000
            Text = "RSM Command '"RCF Activity Resource"' failed.",     26330000
                   "See AF/Operator log"                                26340000
            If Seconds > 0 Then Call PromptOperator 8, Text             26350000
            Else Do                                                     26360000
               l = l + 1                                                26370000
               Line.l = 'END 8 ' Text                                   26380000
               End                                                      26390000
            End                                                         26400000
         When AOCASE=3 Then Do                                          26410000
            l = l + 1                                                   26420000
            Line.l = 'END 4 ',                                          26430000
                 'Resource already in' Activity 'state.',               26440000
                 'Command cancelled'                                    26450000
            End                                                         26460000
         When AOCASE=4 Then Do                                          26470000
            l = l + 1                                                   26480000
            Line.l = 'END 20 ',                                         26490000
                 'Error in REXX Exec 'Src.Exec                          26500000
            End                                                         26510000
         When AOCASE = 5 Then Do                                        26520000
            Text = "RSM Command '"RCF Activity Resource"' failed.",     26530000
                   "Resource is unrecoverable"                          26540000
            If Retry = 1 Then Do                                        26550000
               RC=GLBVGET('AOWTTEXT')                                   26560000
               Parse Var AOWTTEXT . 'Resource' ResourceName .           26570000
               "WAIT WTO('KAO01104 *')",                                26580000
                    "AFTER('OPER ''"RCF" RESET "ResourceName" YES''')", 26590000
                    "SECONDS(30)"                                       26600000
               RC = GLBVGET('AOCASE')                                   26610000
               If AOCASE = 1 Then Iterate                               26620000
               End                                                      26630000
            If Seconds > 0 Then Call PromptOperator 8, Text             26640000
            Else Do                                                     26650000
               l = l + 1                                                26660000
               Line.l = 'END 8 ' Text                                   26670000
               End                                                      26680000
            End                                                         26690000
         When AOCASE=6 Then Do                                          26700000
            Text = "RSM Command '"RCF Activity Resource"' failed.",     26710000
                   "Resource not found"                                 26720000
            If Seconds > 0 Then Call PromptOperator 8, Text             26730000
            Else Do                                                     26740000
               l = l + 1                                                26750000
               Line.l = 'END 8 ' Text                                   26760000
               End                                                      26770000
            End                                                         26780000
         When AOCASE=7 Then Do                                          26790000
            Text = "RSM Command '"RCF Activity Resource"' failed.",     26800000
                   "Resource name is invalid"                           26810000
            If Seconds > 0 Then Call PromptOperator 8, Text             26820000
            Else Do                                                     26830000
               l = l + 1                                                26840000
               Line.l = 'END 8 ' Text                                   26850000
               End                                                      26860000
            End                                                         26870000
         When AOCASE=11 Then Do   /* time out */                        26880000
            Text = "RSM Command '"RCF Activity Resource,                26890000
                   "' has timed out on" date('E') "at" time()           26900000
            If Seconds > 0 Then Call PromptOperator 12, Text            26910000
            Else Do                                                     26920000
               l = l + 1                                                26930000
               Line.l = 'END 12 ' Text                                  26940000
               End                                                      26950000
            End                                                         26960000
         Otherwise                                                      26970000
         l = l + 1                                                      26980000
         Line.l = 'ABEND 999 ',                                         26990000
              'AOCASE' AOCASE 'not supported in REXX Exec'Src.Exec      27000000
         End                                                            27010000
      Leave                                                             27020000
      End                                                               27030000
                                                                        27040000
   Return                                                               27041000
                                                                        27042000
                                                                        27043000
GetTimeout:                                                             27044000
                                                                        27045000
   /* retrieve timeout value from RSM variables                         27046000
      This is the logic for non sysplex mode !!! */                     27047000
                                                                        27048000
   Qualifier = Options                                                  27049000
   w = wordpos(Qualifier,'PURGE')                                       27050000
   If w > 0 Then delword(Qualifier,w,1)                                 27060000
   w = wordpos(Qualifier,'FORCE')                                       27070000
   If w > 0 Then delword(Qualifier,w,1)                                 27080000
   w = wordpos(Qualifier,'INCLUDE')                                     27090000
   If w > 0 Then delword(Qualifier,w,1)                                 27100000
   w = wordpos(Qualifier,'BELOW')                                       27110000
   If w > 0 Then delword(Qualifier,w,1)                                 27120000
   w = wordpos(Qualifier,'ABOVE')                                       27130000
   If w > 0 Then delword(Qualifier,w,1)                                 27131000
                                                                        27132000
   If words(Qualifier) > 1 Then Qualifier = ''                          27133000
                                                                        27134000
   RC = SHARVGET("SYSTEM","šAFY_AC."AOSMFID"."Resource)                 27134100
   If RC = 0 Then Do                                                    27134200
      vv = value("šAFY_AC."AOSMFID"."Resource)                          27134300
      Parse Var vv dlm 2 Acnt (dlm) vv  /* number of activities */      27134400
      Do a = 1 To Acnt                                                  27134500
         If pos(dlm,vv) = 0 Then Do   /* emergency exit */              27134600
            Timeout=10                                                  27134700
            Leave                                                       27134800
            End                                                         27134900
         Parse Var vv          . (dlm),    /* activity process     */   27135000
                            ACT  (dlm),    /* activity             */   27135100
                            QUAL (dlm),    /* activity qualifier   */   27135200
                               . (dlm),    /* activity failure     */   27135300
                               . (dlm),    /* resource name        */   27135400
                               . (dlm),    /* activity success     */   27135500
                         Timeout (dlm),    /* activity timeout     */   27135600
                               . (dlm),    /* activity retry count */   27135700
                           AMcnt (dlm),    /* action message count */   27135800
                               . (dlm) vv                               27135900
         If space(Activity Qualifier) = space(ACT QUAL) Then Leave      27136000
         Do am = 1 To AMcnt                                             27137000
            Parse Var vv . (dlm) . (dlm) . (dlm) vv                     27138000
            End                                                         27138100
         End                                                            27138200
      End                                                               27138300
   Else Timeout = 10                                                    27138400
   Timeout = Timeout * 60                                               27138500
   Return                                                               27138600
                                                                        27138700
                                                                        27138800
ExecWTO:                                                                27138900
                                                                        27139000
   If Text.0 > 1 Then Do                                                27139100
      Z99W = 'Job' JobName', Jobno('JobId')',                           27139200
             'Connection('ConnId') Match('MatNo')'                      27139300
      RC = GLBVPUT("Z99W")                                              27139400
                                                                        27139500
      Z99W0 = Text.0                                                    27139600
      RC = GLBVPUT("Z99W0")                                             27139700
      Do i = 1 to Text.0                                                27139800
         Parse Var Text Text.i (dlm) Text                               27139900
         Call Value 'Z99W'i, Text.i                                     27140000
         RC = GLBVPUT("Z99W"i)                                          27141000
         Say Text.i                                                     27141100
         End                                                            27141200
                                                                        27141300
      "MLWTO Z99W WTONO(MSGID) ROUT(1) DESC(2,11,12) MSGID(AO/Batch)"   27141400
      End                                                               27141500
   Else Do                                                              27141600
      Parse Var Text Text.1 (dlm) .                                     27141700
      "WTO '"ZQUOTE(Text.1)"' WTONO(MSGID)",                            27141800
            "ROUT(1) DESC(2,11,12) MSGID(AO/Batch)"                     27141900
      End                                                               27142000
                                                                        27143000
   RC = GLBVGET("MSGID")                                                27144000
   If MsgId > 0 Then Do                                                 27145000
      Vname = "AOM.Exec."Src.Exec"."MatNo".WTONR"                       27146000
      RC = value(Vname,'')                                              27147000
      RC = SHARVGET("SYSTEM", Vname)                                    27148000
      Vvalue = space(value(Vname) MsgId)                                27149000
      RC = value(Vname, Vvalue)                                         27150000
      RC = SHARVPUT("SYSTEM", Vname)                                    27160000
      RC = '0 WTO NO('MsgId') issued'                                   27170000
      End                                                               27180000
   Else RC = 8                                                          27190000
   l = l + 1                                                            27200000
   Line.l = 'END 'RC                                                    27210000
   Do i = 1 to queued()                                                 27220000
      l = l + 1                                                         27230000
      Parse Pull Line.l                                                 27240000
      End                                                               27250000
                                                                        27260000
   Return                                                               27270000
                                                                        27280000
                                                                        27290000
ExecWTOR:                                                               27300000
                                                                        27310000
   WTOR.status = '?'                                                    27320000
   Do Until WTOR.status = 'ok'                                          27330000
      "WTOR '"ZQUOTE(Text.1)"'",                                        27340000
            "MSGID(AO/Batch)",                                          27350000
            "ROUT(1)",                                                  27360000
            "DESC(2)",                                                  27370000
            "REPLY(REPLY)",                                             27380000
            "TIMEOUT("Seconds",'TIMEOUT')"                              27390000
                                                                        27400000
      Call GLBVGET 'REPLY'                                              27410000
      Upper REPLY                                                       27420000
                                                                        27430000
      If REPLY = 'TIMEOUT' Then Do                                      27440000
         WRC = 4                                                        27450000
         REPLY = DEFAULT                                                27460000
         WTOR.status = 'ok'                                             27470000
         End                                                            27480000
      Else Do                                                           27490000
         If wordpos(REPLY, VALID) > 0 Then Do                           27500000
            WTOR.status = 'ok'                                          27510000
            WRC = 0                                                     27520000
            End                                                         27530000
         Else Do                                                        27540000
            "WTO 'Invalid Reply, valid is "VALID"'",                    27550000
                 "MSGID(AO/Batch)",                                     27560000
                 "ROUT(1)"                                              27570000
            End                                                         27580000
         End                                                            27590000
      End                                                               27600000
   l = l + 1                                                            27610000
   Line.l = 'END 'WRC 'Reply to WTOR is;'REPLY                          27620000
   Return                                                               27630000
                                                                        27640000
                                                                        27650000
ExecDOM:                                                                27660000
   Parse arg DomDelay                                                   27670000
   Call DOM DomDelay                                                    27680000
   l = l + 1                                                            27690000
   Line.l = 'END 0'                                                     27700000
   Do i = 1 to queued()                                                 27710000
      l = l + 1                                                         27720000
      Parse Pull Line.l                                                 27730000
      End                                                               27740000
                                                                        27750000
   Return                                                               27760000
                                                                        27770000
                                                                        27780000
ExecSMS:                                                                27790000
   Parse Arg Number, MsgText                                            27800000
   If pos('&',MsgText) > 0 Then Do                                      27810000
      Call GetSymbols                                                   27820000
      MsgText = SubSymbols(MsgText)                                     27830000
      End                                                               27840000
   RC = aom$sms(Number MsgText)                                         27850000
   Select                                                               27860000
      When RC = 'Y' Then RC = 0                                         27870000
      When RC = 'N' Then RC = 8                                         27880000
      Otherwise                                                         27890000
      RC = 16                                                           27900000
      End                                                               27910000
   l = l + 1                                                            27920000
   Line.l = 'END 'RC                                                    27930000
   Do i = 1 to queued()                                                 27940000
      l = l + 1                                                         27950000
      Parse Pull Line.l                                                 27960000
      End                                                               27970000
                                                                        27980000
   Return                                                               27990000
                                                                        28000000
                                                                        28010000
ExecMAIL:                                                               28020000
                                                                        28030000
   Call GetSymbols                                                      28040000
   Say 'MAIL'                                                           28041000
   Mailfrom = SubSymbols(Mailfrom)                                      28041112
   Say 'From:' Mailfrom                                                 28042000
   Say '  To:' Mailto                                                   28043000
   Say '  Cc:' Mailcc                                                   28044000
   Say ' BCc:' Mailbcc                                                  28044113
   Subject = SubSymbols(Subject)                                        28045000
   Say '     ' Subject                                                  28046000
   Do i = 1 to Text.0                                                   28047000
      Parse Var Text Text.i (dlm) Text                                  28048000
      Text.i = SubSymbols(Text.i)                                       28049000
      Queue Text.i                                                      28050000
      Say '      ' Text.i                                               28060000
      End                                                               28070000
                                                                        28080000
   RC = aom$smtp(Mailfrom, Mailto, Mailcc, Mailbcc, Subject, 'QUEUE')   28090013
   Say '  RC:' RC                                                       28100000
                                                                        28110000
   l = l + 1                                                            28120000
   Line.l = 'END 'RC                                                    28130000
   Do i = 1 to queued()                                                 28140000
      l = l + 1                                                         28150000
      Parse Pull Line.l                                                 28160000
      End                                                               28170000
                                                                        28180000
   Return                                                               28190000
                                                                        28200000
                                                                        28210000
ExecPLXQUERY:                                                           28220000
                                                                        28230000
   Parm1 = "'"Parm1"'"                                                  28240000
   If Parm2 >< '' Then Parm2 = ",'"Parm2"'"                             28250000
   Interpret 'RC = 'Function'(' Parm1 Parm2 ')'                         28260000
   l = 1                                                                28270000
   Line.l = 'END 'RC                                                    28280000
   Do p = 1 To PLXQUERY.0                                               28290000
      l = l + 1                                                         28300000
      Line.l = PLXQUERY.p                                               28310000
      End                                                               28320000
   Return                                                               28330000
                                                                        28340000
                                                                        28350000
PromptOperator:                                                         28360000
                                                                        28370000
   Parse Arg ReturnCode, Text.2                                         28380000
                                                                        28390000
/* If AOTTYPE = 'COM' Then Do                                           28400000
      COMReply = 'PROMPT' ReturnCode Text.2                             28410000
      Return                                                            28420000
      End */                                                            28430000
                                                                        28440000
   Text.1 = "Automation failed for job" JobName JobId                   28450000
   Text.3 = "Should Job" JobName JobId "fail? "                         28460000
   Text.W = Text.3 "(Yes/No)"                                           28470000
   Text.3 = Text.3 "(Yes/No/Wait);   "Default" after "Seconds" secs"    28480000
                                                                        28490000
   Do i = 1 to 2                                                        28500000
      "WTO '"ZQUOTE(Text.i)"'",                                         28510000
           "MSGID(!AOM001E)",                                           28520000
           "WTONO(WTONO)",                                              28530000
           "ROUT(1)",                                                   28540000
           "DESC(2)"                                                    28550000
      Call GLBVGET 'WTONO'                                              28560000
      WTONO.i = WTONO                                                   28570000
      End                                                               28580000
                                                                        28590000
   WTOR.status = '?'                                                    28600000
   Do Until WTOR.status = 'ok'                                          28610000
      "WTOR '"Text.3"'",                                                28620000
            "MSGID(!AOM001A)",                                          28630000
            "ROUT(1)",                                                  28640000
            "DESC(2)",                                                  28650000
            "REPLY(REPLY)",                                             28660000
            "TIMEOUT("Seconds",'TIMEOUT')"                              28670000
                                                                        28680000
      Call GLBVGET 'REPLY'                                              28690000
      Upper REPLY                                                       28700000
                                                                        28710000
      REPLY = left(REPLY,1)                                             28720000
      If REPLY = 'T' Then Do                                            28730000
         TEXT.4 = 'by Operator Prompt Timeout'                          28740000
         REPLY = Default                                                28750000
         End                                                            28760000
      Else TEXT.4 = 'by Operator request'                               28770000
                                                                        28780000
      Select                                                            28781000
         When REPLY = 'Y' Then Do                                       28782000
            WTOR.status = 'ok'                                          28783000
            l = l + 1                                                   28784000
            Line.l = 'END 8  Failed' Text.4                             28785000
            End                                                         28786000
         When REPLY = 'N' Then Do                                       28787000
            WTOR.status = 'ok'                                          28788000
            l = l + 1                                                   28789000
            Line.l = 'END 4  Completed' Text.4                          28790000
            End                                                         28800000
         When REPLY = 'W' Then Do                                       28810000
            Do Until WTOR.status = 'ok'                                 28820000
               "WTOR '"Text.W"'",                                       28830000
                     "MSGID(!AOM001A)",                                 28840000
                     "ROUT(1)",                                         28850000
                     "DESC(2)",                                         28860000
                     "REPLY(REPLY)"                                     28870000
                                                                        28880000
               Call GLBVGET 'REPLY'                                     28890000
               Upper REPLY                                              28900000
                                                                        28910000
               REPLY = left(REPLY,1)                                    28920000
               Select                                                   28930000
                  When REPLY = 'Y' Then Do                              28940000
                     WTOR.status = 'ok'                                 28950000
                     l = l + 1                                          28960000
                     Line.l = 'END 8  Failed by Operator request'       28970000
                     End                                                28980000
                  When REPLY = 'N' Then Do                              28990000
                     WTOR.status = 'ok'                                 29000000
                     l = l + 1                                          29010000
                     Line.l = 'END 4  Completed by Operator request'    29020000
                     End                                                29030000
                  Otherwise                                             29040000
                  "WTO 'Invalid Reply'",                                29050000
                       "MSGID(!AOM000I)",                               29060000
                       "ROUT(1)"                                        29070000
                  End                                                   29080000
               End                                                      29090000
            End                                                         29100000
         Otherwise                                                      29110000
         "WTO 'Invalid Reply'",                                         29120000
              "MSGID(!AOM000I)",                                        29130000
              "ROUT(1)"                                                 29140000
         End                                                            29150000
      End                                                               29160000
   Do i = 1 to 2                                                        29170000
      "DOM" WTONO.i                                                     29180000
      End                                                               29190000
                                                                        29200000
   Return                                                               29210000
                                                                        29220000
                                                                        29230000
DOM:                                                                    29240000
                                                                        29250000
   Parse Arg DomDelay                                                   29260000
                                                                        29270000
   Vname = "AOM.Exec."Src.Exec"."MatNo".WTONR"                          29280000
   RC = SHARVGET("SYSTEM", Vname)                                       29290000
   If RC = 0 Then Do                                                    29300000
      Do i = 1 To Words(value(Vname))                                   29310000
         MsgId =  word(value(Vname),i)                                  29320000
         If DomDelay > 0 Then Do                                        29330000
            tod = ZSECONDS(DomDelay)                                    29331005
            "TRAP ADD(DOM#"MsgId")",                                    29340000
               "TOD("tod")",                                            29350005
               "ACTION('DOM" MsgId"')"                                  29360000
            Queue 'DOM ('MsgId') TOD('tod') issued, RC='RC              29361005
            End                                                         29370000
         Else Do                                                        29380000
            "DOM" MsgId                                                 29390000
            Queue 'DOM ('MsgId') done, RC='RC                           29400000
            End                                                         29410000
         End                                                            29420000
      RC = SHARVDEL("SYSTEM", Vname)                                    29430000
      End                                                               29440000
   Return                                                               29450000
                                                                        29460000
                                                                        29470000
GetSymbols: Procedure Expose Symbol.                                    29480000
                                                                        29490000
   SysSym = RxSysSym()                                                  29500000
   Symbol.0 = 0                                                         29510000
   If length(SysSym) > 0 Then Do                                        29520000
      Parse Var SysSym NL 2 SysSym                                      29530000
      Do i = 1 By 1 Until length(SysSym) = 0                            29530100
         Parse Var SysSym dlm 2 '&' Symbol.i.Name '.',                  29530200
                         (dlm)  Symbol.i.Value (NL) SysSym              29530300
         Symbol.0 = Symbol.0 + 1                                        29530400
         End                                                            29530500
      End                                                               29530600
                                                                        29530700
   AoVars = RxAoVars()                                                  29530800
   If length(AoVars) > 0 Then Do                                        29530900
      Parse Var AoVars NL 2 AoVars                                      29531000
      Do i = Symbol.0 +1 By 1 Until length(AoVars) = 0                  29531100
         Parse Var AoVars dlm 2 '&' Symbol.i.Name '.',                  29531200
                         (dlm)  Symbol.i.Value (NL) AoVars              29531300
         Symbol.0 = Symbol.0 + 1                                        29531400
         End                                                            29531500
      End                                                               29531600
   Return                                                               29531700
                                                                        29531800
                                                                        29531900
SubSymbols: Procedure Expose Symbol.                                    29532000
                                                                        29533000
   SrcLine = arg(1)                                                     29533100
                                                                        29533200
   AlphaNum = 'abcdefghijklmnopqrstuvwxyz„”á' !! ,                     29533300
              'ABCDEFGHIJKLMNOPQRSTUVWXYZŽ™š' !! ,                      29533400
              '0123456789'                                              29533500
                                                                        29533600
   NewLine = ''                                                         29533700
   Do until length(SrcLine) = 0                                         29533800
      p = pos('&',SrcLine)                                              29533900
      If p > 0 Then Do                                                  29534000
         NewLine = NewLine !! left(SrcLine,p-1)                         29534100
         SrcLine = substr(SrcLine,p+1)                                  29534200
         If substr(SrcLine,1,1) = '&' Then Do                           29534300
            NewLine = NewLine !! left(SrcLine,1)                        29534400
            SrcLine = substr(SrcLine,2)                                 29534500
            End                                                         29534600
         Else Do                                                        29534700
            dlm = verify(SrcLine,AlphaNum,'N')                          29534800
            If dlm = 0 Then Do                                          29534900
               dlm = length(SrcLine)                                    29535000
               VarName = translate(SrcLine)                             29535100
               End                                                      29535200
            Else VarName = translate(left(SrcLine,dlm-1))               29535300
            If dlm < length(SrcLine),                                   29535400
             & substr(SrcLine,dlm,1) >< '.' Then dlm = dlm - 1          29535500
            subst = 0                                                   29535600
            Do s = 1 to Symbol.0                                        29535700
               If VarName = Symbol.s.Name Then Do                       29535800
                  NewLine = NewLine !! Symbol.s.Value                   29535900
                  SrcLine = substr(SrcLine,dlm+1)                       29536000
                  subst = 1                                             29536100
                  Leave                                                 29536200
                  End                                                   29536300
               End                                                      29536400
            If subst = 0 Then Do                                        29536500
               NewLine = NewLine !! '&'VarName                          29536600
               SrcLine = substr(SrcLine,dlm+1)                          29536700
               End                                                      29536800
            End                                                         29536900
         End                                                            29537000
      Else Do                                                           29537100
         NewLine = NewLine !! SrcLine                                   29537200
         SrcLine = ''                                                   29537300
         End                                                            29537400
      End                                                               29537500
   Return NewLine                                                       29537600
                                                                        29537700
                                                                        29537800
/*%INCLUDE AO$SOCK  */                                                  29537900
                                                                        29538000
/*%INCLUDE AO$ERROR */                                                  29539000
                                                                        29540000
