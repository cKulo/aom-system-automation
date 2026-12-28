/* Rexx */                                                              00010007
/*%Copyright Copyright (c) 2002.  Christian Kulovits  */                00020007
/*%Copyright All Rights Reserved.  */                                   00030007
/*                                                                      00040007
<help>                                                                  00050007
                                                                        00060007
   EXCI/Batch from System Automation, by Christian Kulovits             00070018
                                                                        00080007
                                                                        00090007
   Use "EXCI/Batch from System Automation" to issue CICS CEMT and       00100018
   CEDA commands from Batch jobs. EXCI/Batch uses the External CICS     00110018
   interface available with CICS/ESA 4.1.  Return codes may be set when 00120018
   a command can not be processed by CICS so subsequent job steps can   00130018
   automatically be bypassed.                                           00140018
                                                                        00150007
                                                                        00160007
   Valid Parameter                                                      00170007
                                                                        00180007
      LOGO     Display copyright information                            00190015
      NOLOGO   Suppress copyright information                           00200015
      TRACE    Write RXDPL trace information                            00210015
      NOTRACE  Do not write any RXDPL trace information                 00220015
      ?        Display detailed information and terminate               00230015
                                                                        00240015
                                                                        00250015
   Valid Commands                                                       00260015
                                                                        00270015
      Pass any command for processing to file SYSTSIN.                  00280015
      You can enter one ore more commands line by line. Data from       00290015
      column 73 to column 80 is ignored.                                00300015
                                                                        00310015
      + APPLID                                                          00320015
      + CEDA                                                            00330018
      + CEMT                                                            00340018
      + HELP or ?                                                       00350018
      + RESETRC                                                         00360018
      + WHEN                                                            00370018
                                                                        00380018
      + * starts a Comment line                                         00390018
      + blank lines are skipped                                         00400018
                                                                        00410018
                                                                        00420018
    Return Codes                                                        00430018
                                                                        00440018
       0     Ok                                                         00450018
                                                                        00460018
       4     One ore more commands were not processed, because the      00470018
             CICS System was not up and running, or EXCI connection     00480018
             was currently not available.                               00490018
                                                                        00500018
       8     + A CEDA or CEMT command was not successfully executed.    00510018
             + No response received from AOMEXCI server program.        00520018
             + An invalid option was specified                          00530018
                                                                        00540018
      12     + A CEDA or CEMT command failed in the translation         00550018
               stage and will not continue to execution.                00560018
             + An invalid command was found on input.                   00570018
             + No CEDA or CEMT command found on input.                  00580018
             + No CICS applid was specified.                            00590018
             + Command syntax error.                                    00600018
                                                                        00610018
      16     + An error during EXCI processing has occured.             00620018
             + A REXX execution error has occured.                      00630018
                                                                        00640018
                                                                        00650018
                                                                        00660018
    APPLID Command                                                      00670018
                                                                        00680018
      Use the APPLID command to preset the CICS Application ID.         00690018
      The specified Id is translated using information read             00700018
      from SYSPARM file if a match is found. Use this function to       00710018
      use short form Application IDs. (See SYSPARM description below)   00720018
                                                                        00730018
      Syntax:                                                           00740018
                                                                        00750018
      >--- APPLID --- cics-applid ----><                                00760018
                                                                        00770018
                                                                        00780018
                                                                        00790018
    CEDA Command                                                        00800018
                                                                        00810018
      Use the CEDA command to define resources to your CICS             00820018
      system while the system is running. With CEDA, you can            00830018
      update both the CICS system definition (CSD) file and the         00840018
      running CICS system.                                              00850018
                                                                        00860018
      Syntax:                                                           00870018
                                                                        00880018
      >-- applid ---CEDA -- parameters -----><                          00890018
                                                                        00900018
                                                                        00910018
      applid                                                            00920018
        specifies the CICS Application Identifier for the CICS          00930018
        system to execute the specified CEDA command. You can           00940018
        specify different CICS Applids in one step if appropriate.      00950018
                                                                        00960018
      parameter                                                         00970018
        specifies any valid CEDA parameter.                             00980018
        (see Manual: CICS/ESA V4R1 CICS-Supplied Transactions)          00990018
                                                                        01000018
                                                                        01010018
                                                                        01020018
    CEMT Command                                                        01030018
                                                                        01040018
      Use the CEMT command to invoke all the master terminal            01050018
      functions.  By using this function, you can inquire about         01060018
      and change the values of parameters used by CICS, alter the       01070018
      status of the system resources, terminate tasks, and shut         01080018
      down the CICS system.                                             01090018
                                                                        01100018
                                                                        01110018
      Syntax:                                                           01120018
                                                                        01130018
      >-- applid ---CEMT -- parameters -----><                          01140018
                                                                        01150018
                                                                        01160018
      applid                                                            01170018
        specifies the CICS Application Identifier for the CICS          01180018
        system to execute the specified CEMT command. You can           01190018
        specify different CICS Applids in one step if appropriate.      01200018
                                                                        01210018
      parameter                                                         01220018
        specifies any valid CEMT parameter.                             01230018
        (see Manual: CICS/ESA V4R1 CICS-Supplied Transactions)          01240018
                                                                        01250018
                                                                        01260018
                                                                        01270018
    HELP Command                                                        01280018
                                                                        01290018
      Use the HELP command to get detailed information on EXCI/Batch    01300018
      from System Automation.                                           01310018
                                                                        01320018
      Syntax:                                                           01330018
                                                                        01340018
      >--+-- HELP --+-----><                                            01350018
         +-- ? -----+                                                   01360018
                                                                        01370018
                                                                        01380018
                                                                        01390018
    RESETRC Command                                                     01400018
                                                                        01410018
      Use the RESETRC command to reset the LASTCC and MAXCC to 0.       01420018
                                                                        01430018
      Syntax:                                                           01440018
                                                                        01450018
      >-- RESETRC -----><                                               01460018
                                                                        01470018
                                                                        01480018
                                                                        01490018
    IF Command                                                          01500019
                                                                        01510018
      Use the IF command to test return codes and to terminate          01520019
      if the return code meets a certain specified condition.           01530018
                                                                        01540018
      Syntax:                                                           01550018
                                                                        01560018
      >-- IF -+-- LASTCC operator integer --+--THEN -+-- DO ----+--><   01570019
              +-- MAXCC operator integer ---+        +-- EXIT --+       01580019
                                                                        01590018
                                                                        01600018
      LASTCC                                                            01610018
        specifies the return code from the previous function is to      01620018
        be tested according to the values specified for operator        01630018
        and integer.                                                    01640018
                                                                        01650018
      MAXCC                                                             01660018
        specifies the highest return code from any previous             01670018
        function is to be tested according to the values                01680018
        specified for operator and integer.                             01690018
                                                                        01700018
      operator                                                          01710018
        specifies one of the following operators:                       01720018
                                                                        01730018
        EQ or  =   means equal to                                       01740018
        NE or  \=  means not equal to                                   01750018
        GT or  >   means greater than                                   01760018
        LT or  <   means less than                                      01770018
        GE or  >=  means greater than or equal to                       01780018
        NG or  \>  means not greater than                               01790018
        LE or  <=  means less than or equal to                          01800018
        NL or  \<  means not less than                                  01810018
                                                                        01820018
      integer                                                           01830018
        specifies the numeric constant that the return code is to       01840018
        be compared                                                     01850018
                                                                        01860018
                                                                        01870018
    ELSE DO Command                                                     01871019
                                                                        01872019
      Use the ELSE DO command to terminate a IF THEN DO or a ELSE DO    01873019
      group.                                                            01874019
                                                                        01875019
      Syntax:                                                           01876019
                                                                        01877019
      >-- END ---><                                                     01878019
                                                                        01879019
                                                                        01879119
    END Command                                                         01879219
                                                                        01879319
      Use the END command to terminate a IF THEN DO or a ELSE DO        01879419
      group.                                                            01879519
                                                                        01879619
      Syntax:                                                           01879719
                                                                        01879819
      >-- END ---><                                                     01879919
                                                                        01880019
                                                                        01881019
                                                                        01882019
    comment Line                                                        01890018
      Any line having an asterisk as first nonblank character           01900018
      is treated as comment. You cannot include comments on other       01910018
      command lines.                                                    01920018
                                                                        01930018
                                                                        01940018
                                                                        01950018
    SYSPARM                                                             01960018
                                                                        01970018
      Use input read from file SYSPARM to set short form CICS IDs.      01980018
      Simply enter one line for each short form:                        01990018
        shortform  longform                                             02000018
                                                                        02010018
                                                                        02020018
      Sample:                                                           02030018
                                                                        02040018
        T1    CICST1                                                    02050018
                                                                        02060018
                                                                        02070018
                                                                        02080018
                                                                        02090018
   Sample Job                                                           02100018
                                                                        02110018
      //EXCIBTCH JOB ,'Kulovits',...                                    02120018
      //EXCI     EXEC PGM=IRXJCL,PARM='AOM$EXCI NOLOGO'                 02130018
      //STEPLIB  DD DSN=CICS410.SDFHEXCI,DISP=SHR                       02140018
      //SYSEXEC  DD DSN=AOM.LIB.CEXEC,DISP=SHR                          02150018
      //SYSPARM  DD *                                                   02160018
      T1 CICST1                                                         02170018
      T2 CICST2                                                         02180018
      //SYSTSPRT DD SYSOUT=*                                            02190018
      //SYSTSIN  DD *                                                   02200018
                                                                        02210018
        T2       CEMT I TAS                                             02220018
        RESETRC                                                         02230018
        CICST4   CEMT S PROG(AOM*) NEWCOPY                              02240018
        WHEN LASTCC >= 4 END                                            02250018
                                                                        02260018
        APPLID T2                                                       02270018
               CEMT I TAS                                               02280018
               CEMT I FILE(*)                                           02290018
        WHEN MAXCC > 4 END                                              02300018
        * This is a comment line                                        02310018
        * The next line is blank and ignored                            02320018
                                                                        02330018
        RESETRC                                                         02340018
        APPLID CICST4                                                   02350018
        CICST4 CEMT I TAS                                               02360018
        WHEN LASTCC = 4 END                                             02370018
               CEMT I FILE(*)                                           02380018
      //                                                                02390018
                                                                        02400018
                                                                        02410018
</help>                                                                 02420018
                                                                        02430018
*/                                                                      02440018
/*%INCLUDE AO$EXC */                                                    02450018
                                                                        02470018
DEBUG = 'O'                                                             02480019
LOGO = 'Y'                                                              02481019
MAXCC = 0                                                               02490018
LASTCC = 0                                                              02500018
CICSid = ''                                                             02510018
CmdCnt = 0                                                              02520018
LVL. = 1                                                                02521019
RXDPLTRACE = 'OFF' /* COMMON INIT TERM LINK SV GV *  */                 02530018
                                                                        02540018
Parse Upper Arg option                                                  02550018
                                                                        02560018
Do i = 1 to words(option)                                               02570018
   word = word(option,i)                                                02580018
   Select                                                               02590018
      When abbrev('LOGO', word, 1 ) Then LOGO = 'Y'                     02600018
      When abbrev('NOLOGO', word, 3 ) Then LOGO = 'N'                   02610018
      When abbrev('TRACE', word, 1 ) Then RXDPLTRACE = '*'              02620018
      When abbrev('NOTRACE', word, 3 ) Then RXDPLTRACE = 'OFF'          02630018
      When abbrev('DEBUG', word, 3 ) Then DEBUG = 'I'                   02631019
      When abbrev('NODEBUG', word, 3 ) Then DEBUG = 'O'                 02632019
      When word = '?' Then Do                                           02640018
         Call PrintHelp                                                 02650018
         Return 0                                                       02660018
         End                                                            02670018
      Otherwise                                                         02680018
      Say 'Invalid Option, found' word                                  02690018
      Return 8                                                          02700018
      End                                                               02710018
   End                                                                  02720018
                                                                        02730018
If LOGO = 'Y' Then Do                                                   02740018
   Say 'EXCI/Batch from System Automation'                              02750018
   Say 'Copyright (c) Christian Kulovits, 2002'                         02760018
   Say                                                                  02770018
   Say 'Enter ? or HELP for detailed Information !!'                    02780018
   Say                                                                  02790018
   Say                                                                  02800018
   End                                                                  02810018
                                                                        02820018
Call LoadSYSPARM                                                        02830018
                                                                        02840018
"EXECIO * DISKR SYSTSIN 1 (STEM SYSTSIN. FINIS)"                        02850009
                                                                        02860011
Command = SYSTSIN.0' Line(s) read from file SYSTSIN:'                   02870008
Call PrintHeader                                                        02880008
Say                                                                     02890008
Do i = 1 to SYSTSIN.0                                                   02900008
   Say right(i,6,'0')  strip(left(SYSTSIN.i,80),'T')                    02910008
   End                                                                  02920008
                                                                        02930019
rc = trace(Debug)                                                       02930119
                                                                        02930219
n = LVL.0                                                               02931019
Do i = 1 to SYSTSIN.0                                                   02940008
   Parse Upper Var SYSTSIN.i input                                      02950008
   input = space(left(input,72))                                        02960007
   word1 = word(input,1)                                                02970007
   word2 = word(input,2)                                                02980007
   Select                                                               02990007
      When input = '' Then Iterate                                      03000007
                                                                        03010007
      When left(input,1) = '*' Then Iterate                             03020007
                                                                        03030007
      When word1 = 'IF' Then Do                                         03250019
         Parse Var input . xcc op cc tw option                          03260019
         Select                                                         03270007
            When abbrev('MAXCC', xcc, 1) Then Do                        03280008
               xcc = 'MAXCC'                                            03290008
               rcc = MAXCC                                              03300008
               End                                                      03310008
            When abbrev('LASTCC', xcc, 1) Then Do                       03320008
               xcc = 'LASTCC'                                           03330008
               rcc = LASTCC                                             03340008
               End                                                      03350008
            Otherwise                                                   03360008
            out.MSG = 'Syntax error in IF command, expected:',          03370019
                      'LASTCC, MAXCC   found:' xcc                      03380008
            Call PrintSyntaxError                                       03390008
            LASTCC = 12                                                 03400008
            Leave                                                       03410008
            End                                                         03420008
         If verify(cc, '0123456789') > 0 Then Do                        03421019
            out.MSG = 'Syntax error in IF command, integer',            03422019
                      'not numeric     found:' cc                       03423019
            Call PrintSyntaxError                                       03424019
            LASTCC = 12                                                 03425019
            Leave                                                       03426019
            End                                                         03427019
         c = 0                                                          03428019
         Select                                                         03429019
            When op = 'EQ' ! op = '='  Then If rcc =  cc Then c = 1     03429119
            When op = 'NE' ! op = '\=' Then If rcc ^= cc Then c = 1     03429219
            When op = 'GT' ! op = '>'  Then If rcc >  cc Then c = 1     03429319
            When op = 'LT' ! op = '<'  Then If rcc <  cc Then c = 1     03429419
            When op = 'GE' ! op = '>=' Then If rcc >= cc Then c = 1     03429519
            When op = 'NG' ! op = '\>' Then If rcc ^> cc Then c = 1     03429619
            When op = 'LE' ! op = '<=' Then If rcc <= cc Then c = 1     03429719
            When op = 'NL' ! op = '\<' Then If rcc ^< cc Then c = 1     03429819
            Otherwise                                                   03429919
            out.MSG = 'Syntax error in IF command, expected:',          03430019
                      'EQ or =, NE or \=, GT or >, LT or <,',           03430119
                      'GE or >=, NG or \>, LE or <=,',                  03430219
                      'NL or \<   found:' op                            03430319
            Call PrintSyntaxError                                       03430419
            LASTCC = 12                                                 03430519
            Leave                                                       03430619
            End                                                         03430719
                                                                        03430819
         If tw >< 'THEN' Then Do                                        03431019
            out.MSG = 'Syntax error in IF command, expected:',          03440019
                      'THEN   found:' tw                                03450019
            Call PrintSyntaxError                                       03460008
            LASTCC = 12                                                 03470007
            Leave                                                       03480008
            End                                                         03490007
                                                                        03490119
         if LVL.n = 0 Then Call PrintNop                                03562019
                      Else Call PrintIf                                 03570019
         LVL.n = c                                                      03580019
         LVL.n.Else = 0                                                 03986019
         SYSTSIN.i = option                                             03987019
         i = i - 1                                                      03988019
         Iterate                                                        03989019
         End                                                            03991019
                                                                        04000007
      When word1 = 'ELSE' Then Do                                       04000119
         If LVL.n.Else = 1 Then Do                                      04000219
            out.MSG = 'Unexpected ELSE found'                           04000319
            Call PrintSyntaxError                                       04000419
            LASTCC = 12                                                 04000519
            Leave                                                       04000619
            End                                                         04000719
         Call PrintElse                                                 04000819
         LVL.n.Else = 1                                                 04000919
         If LVL.n = 1 Then LVL.n = 0                                    04001019
                      Else LVL.n = 1                                    04001119
         LVL.0 = n                                                      04001219
         Parse Var input . SYSTSIN.i                                    04001319
         i = i - 1                                                      04001419
         Iterate                                                        04001519
         End                                                            04001619
                                                                        04001719
      When word1 = 'DO' Then Do                                         04002019
         c = LVL.n                                                      04015019
         n = n + 1                                                      04015119
         LVL.0 = n                                                      04015219
         LVL.n = c                                                      04015319
         Iterate                                                        04015419
         End                                                            04015519
                                                                        04015619
      When word1 = 'END' Then Do                                        04017019
         If LVL.0 = 1 Then Do                                           04020019
            out.MSG = 'Unexpected END found'                            04030019
            Call PrintSyntaxError                                       04040019
            LASTCC = 12                                                 04050019
            Leave                                                       04060019
            End                                                         04070019
         Call PrintEndDo                                                04081019
         n = LVL.0 - 1                                                  04082019
         LVL.0 = n                                                      04083019
         End                                                            04090019
                                                                        04100019
      When abbrev('HELP', word1, 2) ! word1 = '?' Then Do               04143319
         if LVL.n = 0 Then Do                                           04143419
            Call PrintNop                                               04143519
            Iterate                                                     04143619
            End                                                         04143719
         Call PrintHeader                                               04143819
         Call PrintHelp                                                 04143919
         LASTCC = 0                                                     04144019
         End                                                            04144119
                                                                        04144219
      When abbrev('RESETRC', word1, 5) Then Do                          04144319
         if LVL.n = 0 Then Do                                           04144419
            Call PrintNop                                               04144519
            Iterate                                                     04144619
            End                                                         04144719
         Call PrintReset                                                04144819
         LASTCC = 0                                                     04144919
         MAXCC = 0                                                      04145019
         End                                                            04145119
                                                                        04145219
      When abbrev('APPLID', word1, 4) Then Do                           04145319
         if LVL.n = 0 Then Do                                           04145419
            Call PrintNop                                               04145519
            Iterate                                                     04145619
            End                                                         04145719
         CICSid = word2                                                 04145819
         c = wordpos(CICSid, CICSID.IDs)                                04145919
         If c > 0 Then CICSID = CICSID.c                                04146019
         Command = 'CICS Application ID is now set to' CICSid           04146119
         LASTCC = PerformEXCI(CICSid, Command)                          04146219
         CmdCnt = CmdCnt + 1                                            04146319
         End                                                            04146419
                                                                        04146519
      When word1 = 'EXIT' Then Do                                       04146619
         Call PrintExit                                                 04146719
         Leave                                                          04146819
         End                                                            04146919
                                                                        04147019
      When word1 = 'CEMT' ! word1 = 'CEDA' Then Do                      04147119
         LVL.n.Else = 1                                                 04147219
         if LVL.n = 0 Then Do                                           04147319
            Call PrintNop                                               04147419
            Iterate                                                     04147519
            End                                                         04147619
         If CICSid >< '' Then Do                                        04147719
            CmdCnt = CmdCnt + 1                                         04147819
            LASTCC = PerformEXCI(CICSid, input)                         04147919
            Call PrintTrailer                                           04148019
            End                                                         04148119
         Else Do                                                        04148219
            Call PrintHeader                                            04148319
            out.MSG = 'No CICS Applid available for Command:' input     04149019
            Call PrintSyntaxError                                       04149119
            LASTCC = 12                                                 04149219
            End                                                         04149319
         End                                                            04149419
                                                                        04149519
      When word2 = 'CEMT' ! word2 = 'CEDA' Then Do                      04150016
         LVL.n.Else = 1                                                 04150119
         if LVL.n = 0 Then Do                                           04151019
            Call PrintNop                                               04152019
            Iterate                                                     04153019
            End                                                         04154019
         Parse Var input cCICSid Command                                04160007
         CmdCnt = CmdCnt + 1                                            04170007
         c = wordpos(cCICSid, CICSID.IDs)                               04180011
         If c > 0 Then cCICSid = CICSID.c                               04190011
         LASTCC = PerformEXCI(cCICSid, Command)                         04200016
         Call PrintTrailer                                              04210007
         End                                                            04220007
                                                                        04230007
      Otherwise Do                                                      04240007
         Command = input                                                04250008
         Call PrintHeader                                               04260007
         out.MSG = 'Command not recognized:' word1                      04270008
         Call PrintSyntaxError                                          04280007
         LASTCC = 12                                                    04290007
         Leave                                                          04300008
         End                                                            04310007
      End                                                               04320007
                                                                        04330007
   MAXCC = max(MAXCC, LASTCC)                                           04340007
   End                                                                  04350007
                                                                        04360007
MAXCC = max(MAXCC, LASTCC)                                              04370008
                                                                        04380008
If i < SYSTSIN.0 Then Do                                                04390008
   Command = ''                                                         04400008
   Call PrintHeader                                                     04410008
   Say 'Input not processed:'                                           04420008
   Say                                                                  04430008
   Do i = i To SYSTSIN.0                                                04440008
      Say right(i,6,'0') SYSTSIN.i                                      04441019
      End                                                               04460008
   End                                                                  04470008
                                                                        04480008
If CmdCnt = 0 Then MAXCC = 12                                           04490008
Call PrintEnd                                                           04500008
Return MAXCC                                                            04510007
                                                                        04520011
                                                                        04530011
LoadSYSPARM:                                                            04540011
                                                                        04550011
   CICSID.0 = 0                                                         04560011
   CICSID.IDs = ''                                                      04570011
                                                                        04580011
   Signal Off Error                                                     04590011
                                                                        04600011
   "EXECIO * DISKR SYSPARM 1 (STEM SYSPARM. FINIS)"                     04610011
                                                                        04620011
   If RC = 0 Then Do                                                    04630011
      Do i = 1 to SYSPARM.0                                             04640011
         SYSPARM.i = left(SYSPARM.i,72)                                 04650011
         If SYSPARM.i = '' Then Iterate                                 04660011
         If left(space(SYSPARM.i),1) = '*' Then Iterate                 04670011
         parse upper var SYSPARM.i id ApplId .                          04680011
         CICSID.0 = CICSID.0 + 1                                        04690011
         c = CICSID.0                                                   04700011
         CICSID.IDs = CICSID.IDs id                                     04710011
         CICSID.c = ApplId                                              04720011
         End                                                            04730011
      End                                                               04740011
   Return                                                               04750011
                                                                        04760011
                                                                        04770000
/* PerformEXCI: Procedure expose RXDPLTRACE*/                           04780019
PerformEXCI:                                                            04781019
                                                                        04790000
   MAXCC = 0                                                            04800000
   Parse Upper Arg CICSid, Command                                      04810007
   Trx = word(Command,1)                                                04820016
                                                                        04830000
   rcc = RXDPL('INIT')                                                  04840016
                                                                        04850016
   Drop cs.                                                             04860007
   cs.applid = CICSid                                                   04870000
   cs.prog = 'AOMEXCI'                                                  04880018
   cs.tran = 'CSMI'                                                     04890000
   cs.userid = userid()                                                 04900007
   If cs.userid = 'CA7' Then cs.userid = 'AOM'                          04910007
                                                                        04920000
   Drop in.                                                             04930007
   in.1 = ''                                                            04940000
                                                                        04950016
   Numeric digits 10                                                    04960016
   TCB      = c2d(storage(21C,4))                                       04970016
   TIOT     = c2d(storage(d2x(TCB+12),4))                               04980016
   TIOCNJOB = storage(d2x(TIOT+0),8)                                    04990016
   TIOCPSTN = storage(d2x(TIOT+8),8)                                    05000016
   TIOCJSTN = storage(d2x(TIOT+16),8)                                   05010016
   in.1 = overlay(TIOCNJOB, in.1, 1)                                    05020016
   in.1 = overlay(TIOCPSTN, in.1, 9)                                    05030016
   in.1 = overlay(TIOCJSTN, in.1, 17)                                   05040016
   in.1 = overlay(copies('00'x,16), in.1, 25)                           05050016
   in.1 = overlay(Command, in.1, 43)                                    05060016
   in.1 = overlay(d2c(length(Command),2), in.1, 41)                     05070016
   in.0 = length(in.1)                                                  05080007
                                                                        05090000
   Drop out.                                                            05100007
   out.0 = 32500                                                        05110000
                                                                        05120015
   rcc = RXDPL('LINK', 'cs.', 'in.', 'out.')                            05130000
                                                                        05140002
   If symbol('out.DIDFLOW') = 'LIT' Then Do                             05150007
      out.DIDFLOW = 'N'                                                 05160002
      Parse Var rcc out.AC .                                            05170007
      out.RESP = 'n/a'                                                  05180002
      out.RESP2 = 'n/a'                                                 05190002
      out.ABEND = 'n/a'                                                 05200002
      out.MSG = ''                                                      05210002
      End                                                               05220007
                                                                        05230002
   If Trx = "CICS" Then Do                                              05230119
      Parse Arg ., Command   /* Reset Command from UC to ULC */         05231019
      End                                                               05232019
                                                                        05233019
   Call PrintHeader                                                     05240007
   If out.DIDFLOW = 'Y' Then Do                                         05250007
      If left(out.1,length(in.1)) = in.1 Then Do                        05260007
         If Trx >< "CICS" Then Do                                       05261019
            Say                                                         05270019
            Say 'No response received'                                  05280019
            MAXCC = 8                                                   05290019
            End                                                         05300019
         End                                                            05301019
      Else Do                                                           05310007
         NL = '15'x                                                     05320002
         Parse Var out.1 sf1 3 sf2 5 sf3 7 .                            05330007
         TR.Length = c2d(sf1)                                           05340007
         TR.MsgCount = c2d(sf2)                                         05350007
         TR.Severity = c2d(sf3)                                         05360007
         TR.Msgs = substr(substr(out.1,7,TR.Length-6),2)                05370007
         Say                                                            05380007
         Say Trx 'Translate Stage:' right(TR.MsgCount,5),               05390016
             'Message(s),  Severity('Tr.Severity')'                     05400002
         If TR.MsgCount > 0 Then Do                                     05410007
            Do Until TR.Msgs = ''                                       05420007
               Parse Var TR.Msgs line (NL) TR.Msgs                      05430007
               Say line                                                 05440007
               End                                                      05450007
            End                                                         05460007
                                                                        05470002
         If TR.Severity < 12 Then Do                                    05480007
            out.1 = substr(out.1,TR.Length+1)                           05490007
            Parse Var out.1 sf1 3 sf2 5 sf3 7 .                         05500007
            EX.Length = c2d(sf1)                                        05510007
            EX.ResourceCount = c2d(sf2)                                 05520007
            EX.ErrorCode = c2d(sf3)                                     05530007
            EX.Msgs = substr(substr(out.1,7,EX.Length-6),2)             05540007
            Say Trx ' Execute Stage:' right(EX.ResourceCount,5),        05550016
                'Resource(s), Last Error('EX.ErrorCode')  ',            05560007
                 DFHEIMDS(EX.ErrorCode)                                 05570002
            Say                                                         05580007
            Do Until EX.Msgs = ''                                       05590007
               Parse Var EX.Msgs line (NL) EX.Msgs                      05600007
               Say line                                                 05610007
               End                                                      05620007
            If EX.ErrorCode > 0 Then EX.Severity = 8                    05630007
                                Else EX.Severity = 0                    05640007
            MAXCC = max(TR.Severity, EX.Severity)                       05650007
            End                                                         05660007
         Else MAXCC = TR.Severity                                       05670007
         End                                                            05680007
      End                                                               05690007
   Else Do                                                              05700007
      Call PrintError                                                   05710007
      If out.DIDFLOW = 'N' Then Do                                      05720007
         Select                                                         05730007
            When out.AC = RXDPL.NO_CICS Then MAXCC = 4                  05740007
            Otherwise                                                   05750007
            MAXCC = 16                                                  05760002
            End                                                         05770007
         End                                                            05780007
      Else MAXCC = 16                                                   05790007
      End                                                               05800007
                                                                        05810000
   rcc = RXDPL('TERM')                                                  05820000
   Return MAXCC                                                         05830007
                                                                        05840016
PrintHeader:                                                            05850016
   Say copies('_',131)                                                  05860016
   line = 'EXCI/Batch from System Automation, by Christian Kulovits'    05870018
   line = right(line, 131)                                              05880016
   line = overlay('Applid( 'left(CICSid,8)' )  ' date() time(), line, 1)05890016
   ident = copies(' ',LVL.0 * 3)                                        05891019
   Say line                                                             05900016
   Say                                                                  05910016
   Say right(i,6,'0') ident !! Command                                  05911019
   Return                                                               05930016
                                                                        05940016
PrintTrailer:                                                           05950016
   Say                                                                  05960016
   Say 'EXCI/Batch Request completed, RC('right(LASTCC,2,'0')')'        05970018
   Return                                                               05980016
                                                                        05990016
PrintEnd:                                                               06000016
   Say                                                                  06010016
   Say 'EXCI/Batch from System Automation ended with',                  06020018
       'RC('right(MAXCC,2,'0')')'                                       06030016
   Return                                                               06040016
                                                                        06050016
PrintReset:                                                             06060016
   Say                                                                  06070016
   Say 'RESETRC done, highest Return Code was RC('right(MAXCC,2,'0')')' 06080016
   Return                                                               06090016
                                                                        06100016
PrintExit:                                                              06110019
   i = i + 1                                                            06120016
   Say                                                                  06130016
   Say 'EXCI/Batch processing stopping, 'xcc'('rcc')' op cc             06140018
   Return                                                               06150016
                                                                        06160016
PrintIf:                                                                06161019
   ident = copies(' ',LVL.0 * 3)                                        06162119
   Say                                                                  06163019
   Say right(i,6,'0') ident !! 'IF 'xcc'('rcc')' op cc 'THEN' option    06163119
   Return                                                               06165019
                                                                        06166019
PrintElse:                                                              06166119
   ident = copies(' ',LVL.0 * 3)                                        06166219
   Say                                                                  06166319
   Say right(i,6,'0') ident !! 'ELSE'                                   06166419
   Return                                                               06166519
                                                                        06166619
PrintNop:                                                               06166719
   ident = copies(' ',LVL.0 * 3)                                        06166819
   Say right(i,6,'0') ident !! input                                    06166919
   Return                                                               06167019
                                                                        06167119
PrintEndDo:                                                             06168019
   ident = copies(' ',LVL.0 * 3)                                        06168119
   Say right(i,6,'0') ident !! 'END'                                    06168219
   Return                                                               06169219
                                                                        06169319
PrintHelp:                                                              06170016
   HelpLine = 0                                                         06180016
   Do i = 1 To sourceline()                                             06190016
      Line = sourceline(i)                                              06200016
      If HelpLine = 1 Then Do                                           06210016
         If wordpos('</help>', Line) > 0 Then Leave                     06220016
         Say strip(Line, 'Trailing')                                    06230016
         End                                                            06240016
      Else Do                                                           06250016
         If wordpos('<help>', Line) > 0 Then Do                         06260016
            HelpLine = 1                                                06270016
            Iterate                                                     06280016
            End                                                         06290016
         End                                                            06300016
      End                                                               06310016
   If HelpLine = 0 Then Do                                              06320016
      Say 'Sorry, no help is currently available !'                     06330016
      Say                                                               06340016
      End                                                               06350016
   Return                                                               06360016
                                                                        06370016
PrintSyntaxError:                                                       06380016
                                                                        06390016
   Say                                                                  06400007
   Say strip(out.MSG)                                                   06410007
   Return                                                               06420007
                                                                        06430000
PrintError:                                                             06440007
                                                                        06450007
   Say                                                                  06460007
   Say 'EXCI/Batch request failed,  ' strip(out.MSG)                    06470018
   Say '     Diagnose Data:' space(rcc)                                 06480007
   Say '  EXCI Flow Status:' out.DIDFLOW                                06490007
   v = strip(out.AC,,'0')                                               06500007
   If symbol('RXDPL.RCMAP.'v) = 'VAR' Then Do                           06510019
      v = substr(RXDPL.RCMAP.v,7)                                       06520007
      v = translate(v,' ','_')                                          06530007
      End                                                               06540007
   Else v = ''                                                          06550007
   Say '  EXCI Reason Code:' out.AC '    ' v                            06560007
   v = strip(out.RESP,,'0')                                             06570007
   If symbol('RXDPL.RCMAP.'v) = 'VAR' Then Do                           06580019
      v = substr(RXDPL.RCMAP.v,7)                                       06590007
      v = translate(v,' ','_')                                          06600007
      End                                                               06610007
   Else v = ''                                                          06620007
   Say '  EXEC Return Code:' out.RESP '    ' v                          06630007
   Say '  EXEC Reason Code:' out.RESP2                                  06640007
   Say '  EXEC  Abend Code:' out.ABEND                                  06650007
   Return                                                               06660007
                                                                        06670007
DFHEIMDS: Procedure                                                     06680007
   Parse Arg RC                                                         06690007
   MSG.0   = ''                                                         06700000
   MSG.1   = 'NOT FOUND'                                                06710000
   MSG.2   = 'CLASS NOT FOUND'                                          06720000
   MSG.3   = 'Error'                                                    06730007
   MSG.4   = 'BEGINS With DFH'                                          06740007
   MSG.5   = 'CHANGE INVALID'                                           06750000
   MSG.6   = 'CANNOT NEWCOPY'                                           06760000
   MSG.7   = 'NOT AUTHORIZED'                                           06770000
   MSG.8   = 'OPTION CONFLICT'                                          06780000
   MSG.9   = 'PRIORITY > 255'                                           06790000
   MSG.10  = 'NOT FOR CONSOLE'                                          06800000
   MSG.11  = 'PROGRAM NOT FOUND'                                        06810000
   MSG.12  = 'BROWSE Error'                                             06820007
   MSG.13  = 'INVALID ATI / TTI'                                        06830000
   MSG.14  = 'IS NOT INTRA'                                             06840000
   MSG.15  = 'OPEN/SWITCH FAIL'                                         06850000
   MSG.16  = 'SDUMP BUSY'                                               06860000
   MSG.17  = 'NOT SUCCESSFUL'                                           06870000
   MSG.18  = '0 > TRIGGER > 32767'                                      06880000
   MSG.19  = 'NOT FOR INDIRECT'                                         06890000
   MSG.20  = '0 > MAXIMUM > 999'                                        06900000
   MSG.21  = 'IS NOT EXTRA'                                             06910000
   MSG.22  = 'OPEN/CLOSE FAILED'                                        06920000
   MSG.23  = 'SDUMP SUPPRESSED'                                         06930000
   MSG.24  = 'BEGINS With C'                                            06940007
   MSG.25  = 'JACD I/O Error'                                           06950007
   MSG.26  = 'JACD LOGIC Error'                                         06960007
   MSG.27  = 'NOT FOR SMF'                                              06970000
   MSG.28  = 'ALREADY EXISTS'                                           06980000
   MSG.29  = 'CATALOG I/O Error'                                        06990007
   MSG.30  = '32 > MAXTASKS > 999'                                      07000000
   MSG.31  = 'NOT FOR REMOTE'                                           07010000
   MSG.32  = 'NOSTG DSALIMIT'                                           07020000
   MSG.33  = '0 > AGING > 65535'                                        07030000
   MSG.34  = 'AKP NOT IN SYSTEM'                                        07040000
   MSG.35  = 'MAXTASK < AMAXTASK'                                       07050000
   MSG.36  = 'NOT IN SYSTEM'                                            07060000
   MSG.37  = 'ENA/DISA FAILED'                                          07070000
   MSG.38  = '200 > AKP > 65535'                                        07080000
   MSG.39  = 'CATALOG FULL'                                             07090000
   MSG.40  = '2M > DSALIMIT > 16MB'                                     07100000
   MSG.41  = '1 > MAXACTIVE > 999'                                      07110000
   MSG.42  = 'INVALID DUMPCODE'                                         07120000
   MSG.43  = 'FAILING'                                                  07130000
   MSG.44  = '500 > RUN. > 2700000'                                     07140000
   MSG.45  = '100 > TIME > 3600000'                                     07150000
   MSG.46  = 'BAD TRANSACTION CLASS'                                    07160000
   MSG.47  = 'TIME < SCANDELAY'                                         07170000
   MSG.48  = 'CEILING REACHED'                                          07180000
   MSG.49  = '1 > MROBATCH > 255'                                       07190000
   MSG.50  = '10M > EDSALIMIT > 1G'                                     07200000
   MSG.51  = 'CLOSE FAILED'                                             07210000
   MSG.52  = 'NOT FOR BDAM'                                             07220000
   MSG.53  = 'CLOCK INOPERATIVE'                                        07230000
   MSG.54  = 'NOT VALID VTAM'                                           07240000
   MSG.55  = 'NOT FOR PATH'                                             07250000
   MSG.56  = 'OPEN FILE'                                                07260000
   MSG.57  = 'BEING CLOSED'                                             07270000
   MSG.58  = 'BEING IMMCLOSED'                                          07280000
   MSG.59  = '0 > SCANDELAY > 5000'                                     07290000
   MSG.60  = 'NOT FOR SNASVCMG'                                         07300000
   MSG.61  = 'NOT FOR THIS TASK'                                        07310000
   MSG.62  = 'NOT FOR YOUR TERM'                                        07320000
   MSG.63  = 'NOT FOR YOUR CU'                                          07330000
   MSG.64  = 'NOT FOR YOUR LINE'                                        07340000
   MSG.65  = 'Queue IS DISABLED'                                        07350007
   MSG.66  = 'NOSTG EDSALIMIT'                                          07360000
   MSG.67  = 'PARTIAL DUMP'                                             07370000
   MSG.68  = 'DDNAME NOT FOUND'                                         07380000
   MSG.69  = 'BEING ACQUIRED'                                           07390000
   MSG.70  = 'BEING FORCECLOSED'                                        07400000
   MSG.71  = 'NOT FOR HOLD PROG'                                        07410000
   MSG.72  = 'LOAD FAILED'                                              07420000
   MSG.73  = 'SDUMP FAILED'                                             07430000
   MSG.74  = 'NOT CLOSED'                                               07440000
   MSG.75  = 'NOT DISABLED'                                             07450000
   MSG.76  = 'CLOSE REQUESTED'                                          07460000
   MSG.77  = 'BEING OPENED'                                             07470000
   MSG.78  = 'BEING UNENABLED'                                          07480000
   MSG.79  = 'BEING DISABLED'                                           07490000
   MSG.80  = 'READY FOR RECOVER'                                        07500000
   MSG.81  = 'READY FOR DUMP'                                           07510000
   MSG.82  = 'START/SWITCH FAIL'                                        07520000
   MSG.83  = 'DLI NOT ACTIVE'                                           07530000
   MSG.84  = 'INVALID INTERVAL'                                         07540000
   MSG.85  = 'OUT & ACQ INVALID'                                        07550000
   MSG.86  = 'SEE MSG DFH3768'                                          07560000
   MSG.87  = 'SEE MSG DFH3786'                                          07570000
   MSG.88  = 'NOT FOR MAPSET'                                           07580000
   MSG.89  = 'SEE MSG DFH3771'                                          07590000
   MSG.90  = 'NOT FOR PARTITION'                                        07600000
   MSG.91  = 'SEE MSG DFH3773'                                          07610000
   MSG.92  = 'SEE MSG DFH3787'                                          07620000
   MSG.93  = 'SEE MSG DFH3775'                                          07630000
   MSG.94  = 'SEE MSG DFH3776'                                          07640000
   MSG.95  = 'SEE MSG DFH3777'                                          07650000
   MSG.96  = 'SEE MSG DFH3778'                                          07660000
   MSG.97  = 'SEE MSG DFH3779'                                          07670000
   MSG.98  = 'SEE MSG DFH3780'                                          07680000
   MSG.99  = 'SEE MSG DFH3781'                                          07690000
   MSG.100 = 'SEE MSG DFH3791'                                          07700000
   MSG.101 = 'ONLY FOR VTAM'                                            07710000
   MSG.102 = 'GOING OUT'                                                07720000
   MSG.103 = 'SPECIFY NUMBER'                                           07730000
   MSG.104 = 'NUMBER Error'                                             07740007
   MSG.105 = 'NEGPOLL INVALID'                                          07750000
   MSG.106 = '> 20000'                                                  07760000
   MSG.107 = 'INVALID ENDOFDAY'                                         07770000
   MSG.108 = 'MAX ! SHUTDOWN'                                           07780000
   MSG.109 = 'LINE DCB NOT OPEN'                                        07790000
   MSG.110 = 'JOURNAL NOT FOUND'                                        07800000
   MSG.111 = 'SET FAILED'                                               07810000
   MSG.112 = 'REMOVE FAILED'                                            07820000
   MSG.113 = 'REQUEST FAILED'                                           07830000
   MSG.114 = 'FILECOUNT > 0'                                            07840000
   MSG.115 = 'NOT OPEN'                                                 07850000
   MSG.116 = 'BACKOUT FAILED'                                           07860000
   MSG.117 = 'DAT X NOT READY'                                          07870000
   MSG.118 = '> MAXIMUM'                                                07880000
   MSG.119 = 'NOT LUC'                                                  07890000
   MSG.120 = 'PREV IRLM CLEANUP'                                        07900000
   MSG.121 = 'NO LOCAL DLI'                                             07910000
   MSG.122 = 'CONNECTION NOT ACQD'                                      07920000
   MSG.123 = 'IRLM REQUEST FAIL'                                        07930000
   MSG.124 = 'IN PROGRESS'                                              07940000
   MSG.125 = 'IRLM NOT UP YET'                                          07950000
   MSG.126 = 'NO IRLM SUPPORT'                                          07960000
   MSG.127 = 'ALREADY CONNECTED'                                        07970000
   MSG.128 = 'RESOURCE MISSING'                                         07980000
   MSG.129 = 'STATS MISSING'                                            07990000
   MSG.130 = 'IS SIT PARAMETER'                                         08000000
   MSG.131 = 'CANNOT LOAD PLT'                                          08010000
   MSG.132 = 'ALREADY EXISTS'                                           08020000
   MSG.133 = 'NO DATASET'                                               08030000
   MSG.134 = 'DLI I/F Error'                                            08040007
   MSG.135 = 'PURGE FAILED'                                             08050000
   MSG.136 = 'FILE IN USE'                                              08060000
   MSG.137 = 'ONLY FOR BDAM'                                            08070000
   MSG.138 = 'STOPPED'                                                  08080000
   MSG.139 = 'SEE MSG DFH3798'                                          08090000
   MSG.140 = 'PROGRAM IS URM'                                           08100000
   MSG.141 = 'IN USE'                                                   08110000
   MSG.142 = 'IN USE BY ICE'                                            08120000
   MSG.143 = 'IN USE BY PCT'                                            08130000
   MSG.144 = 'NOT RELEASED'                                             08140000
   MSG.145 = 'DELETE FAILED'                                            08150000
   MSG.146 = 'WORK PENDING'                                             08160000
   MSG.147 = 'NOT OUTSERVICE'                                           08170000
   MSG.148 = 'IN USE BY TCT'                                            08180000
   MSG.149 = 'AUTOINSTALLED'                                            08190000
   MSG.150 = 'IS ENABLED Exit'                                          08200007
   MSG.151 = 'INV DTRPROGRAM'                                           08210000
   MSG.152 = 'IN USE BY AID'                                            08220000
   MSG.153 = 'NOT FOR SESSION'                                          08230000
   MSG.154 = 'NOT FOR PIPELINE'                                         08240000
   MSG.155 = 'NOT DISCARDABLE'                                          08250000
   MSG.156 = 'NOT LOCAL SYSTEM'                                         08260000
   MSG.157 = 'NOT FOR SYSTEM'                                           08270000
   MSG.158 = 'NOT FOR MODEL'                                            08280000
   MSG.159 = 'NO ACTION'                                                08290000
   MSG.160 = 'CANNOT LOAD XLT'                                          08300000
   MSG.161 = 'ISC NOT DEFINED'                                          08310000
   MSG.162 = 'ALREADY ACTIVE'                                           08320000
   MSG.163 = 'JOURNAL NOT TAPE'                                         08330000
   MSG.164 = 'JOURNAL NOT SL'                                           08340000
   MSG.165 = 'NO BWO SUPPORT'                                           08350000
   MSG.166 = 'DSNB IS INVALID'                                          08360000
   MSG.167 = 'DSNB BDAM OR PATH'                                        08370000
   MSG.168 = 'UPDATE COUNT > 0'                                         08380000
   MSG.169 = 'DSN NOT SMS MGD'                                          08390000
   MSG.170 = 'BWO Error'                                                08400007
   MSG.171 = 'DFHTMP Error'                                             08410007
   MSG.172 = 'PRESET SIGNON ERR'                                        08420000
   MSG.173 = 'NOT FOR CPSVCMG'                                          08430000
   MSG.174 = 'PRM UNAVAILABLE'                                          08440000
   MSG.175 = 'NOT When XLN DONE'                                        08450007
   MSG.176 = 'INV PROGAUTOINST'                                         08460000
   MSG.177 = 'INV PROGAUTOCTLG'                                         08470000
   MSG.178 = 'INV PROGAUTOEXIT'                                         08480000
   MSG.179 = 'FREE NOT COMPLETE'                                        08490000
   MSG.180 = 'BEING RELEASED'                                           08500000
   MSG.181 = 'REUSE DEFINED'                                            08510000
   MSG.182 = 'UNBLOCKED DEFINED'                                        08520000
   MSG.183 = '16 < MAX. < 16777215'                                     08530000
   MSG.184 = 'FORMAT NOT VARBLE'                                        08540000
   MSG.185 = 'NO LSRPOOL'                                               08550000
   MSG.186 = 'NEVER OPENED'                                             08560000
   MSG.187 = 'INVALID FREQUENCY'                                        08570000
   MSG.188 = '1 > PURGET. > 1000000'                                    08580000
   MSG.189 = 'INVALID PSDINT'                                           08590000
   MSG.190 = 'NOT With XRF'                                             08600007
   MSG.191 = 'SETLOGON FAILURE'                                         08610000
   MSG.192 = 'BACK LEVEL VTAM'                                          08620000
   MSG.193 = 'ACB CLOSED'                                               08630000
   MSG.194 = 'RECOVERY Error'                                           08640007
   MSG.195 = 'DEFERRED'                                                 08650000
   MSG.196 = 'NOT FOR LOCAL SYS'                                        08660000
   MSG.197 = 'SEE MSG DFH3799'                                          08670000
   MSG.198 = 'ONLY FOR APPC'                                            08680000
   MSG.199 = 'ESM INACTIVE'                                             08690000
   MSG.200 = 'REGISTER Error'                                           08700007
   MSG.201 = 'DEREGISTER Error'                                         08710007
   MSG.202 = 'AIDS CANCELED'                                            08720000
   MSG.203 = 'ALREADY IN USE'                                           08730000
   MSG.204 = 'SUFFIX NOT FOUND'                                         08740000
   MSG.205 = 'INVALID SUFFIX'                                           08750000
   MSG.206 = 'NOT REQUIRED'                                             08760000
   MSG.207 = 'STILL CLOSING'                                            08770000
   MSG.208 = 'NO AIDS CANCELED'                                         08780000
   MSG.209 = 'INVALID IDLE'                                             08790000
   MSG.210 = 'NOT If IN RESYNC'                                         08800007
                                                                        08810000
   Return MSG.RC                                                        08820007
                                                                        08830001
/*%INCLUDE AO$ERROR */                                                  08840001
                                                                        08850001
