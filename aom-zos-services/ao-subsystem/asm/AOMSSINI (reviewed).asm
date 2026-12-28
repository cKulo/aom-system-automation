AOMSSINI RSECT                                                          00010000
AOMSSINI AMODE ANY                                                      00020000
AOMSSINI RMODE ANY                                                      00030000
*********************************************************************** 00040000
*  Function:                                                          * 00050000
*   This is the AOM subsystem initialization routine.  It is          * 00060000
*   called as the result of subsystem definition in any of the        * 00070000
*   following ways:                                                   * 00080000
*                                                                     * 00090000
*     IEFSSNxx parmlib member                                         * 00100000
*     SETSSI ADD command                                              * 00110000
*     IEFSSI REQUEST=ADD macro                                        * 00120000
*                                                                     * 00130000
*   Initialization for the AOM subsystem consists of the following    * 00140000
*   steps:                                                            * 00150000
*                                                                     * 00160000
*     1. Establish recovery                                           * 00170000
*     2. Issue the IEFSSVT REQUEST=CREATE macro to create the         * 00180000
*        subsystem vector table                                       * 00190000
*     3. Issue the IEFSSI REQUEST=PUT macro to store information      * 00220000
*        for use by the AOM subsystem function routines               * 00230000
*     4. Issue the IEFSSI REQUEST=ACTIVATE macro to enable the        * 00240000
*        AOM subsystem to receive function requests                   * 00250000
*     5. Cancel recovery and return                                   * 00260000
*                                                                     * 00270000
*   INPUT                                                             * 00280000
*     Register 1 points to a two-word parameter list                  * 00290000
*     - Word 1 = address of the SSCVT for the AOM subsystem           * 00300000
*     - Word 2 = address of the JSIPL                                 * 00310000
*                                                                     * 00320000
*   REGISTER USE                                                      * 00330000
*      1 - AOMCB                                                      * 00340000
*     10 - SSCVT                                                      * 00350000
*     11 - JSIPL                                                      * 00360000
*     12 - Code register                                              * 00370000
*     13 - Data register                                              * 00380000
*                                                                     * 00390000
*   MACROS                                                            * 00400000
*     CVT                                                             * 00410000
*     ESTAE                                                           * 00420000
*     FREEMAIN                                                        * 00430000
*     GETMAIN                                                         * 00440000
*     IHASDWA                                                         * 00450000
*     IEFJESCT                                                        * 00460000
*     IEFJSCVT                                                        * 00470000
*     IEFSSI                                                          * 00480000
*     IEFSSVT                                                         * 00490000
*     IEFSSVTI                                                        * 00500000
*     RETURN                                                          * 00510000
*     SETRP                                                           * 00520000
*     WTO                                                             * 00530000
*                                                                     * 00540000
*********************************************************************** 00550000
*                                                                       00580000
*********************************************************************** 00590000
* Chain saveareas.                                                    * 00600000
*********************************************************************** 00610000
         USING AOMSSINI,12                                              00620000
         SAVE  (14,12)                 Save caller's registers          00630000
         LR    12,15                   Establish module base register   00640000
         LR    10,1                    Save pointer to parameter list   00650000
         STORAGE OBTAIN,LENGTH=WORKALEN,SP=230,KEY=PROP                 00660001
         ST    13,4(1)                 Chain saveareas backward         00670000
         ST    1,8(13)                 Chain saveareas forward          00680000
         LR    13,1                    Point to this module's savearea  00690000
*                                                                       00700000
         USING WORKAREA,13             Addressability to work area      00710000
         L     11,4(10)                Establish addressability         00720000
         USING JSIPL,11                 to the JSIPL                    00730000
         L     10,0(10)                Establish addressability         00740000
         USING SSCT,10                  to the SSCVT                    00750000
*                                                                       00760000
*********************************************************************** 00770000
* Establish ESTAE                                                     * 00780000
*********************************************************************** 00790000
         XC    ESTAED,ESTAED           Clear ESTAE parameter list       00800000
         L     8,=A(AOMERR)            Address of ESTAE routine         00810000
         ESTAE (8),CT,PARAM=ARETRY,MF=(E,ESTAED)                        00820000
         LTR   15,15                   If ESTAE failed                  00830000
         BNZ   ESTAERR                  report it and return            00840000
*                                                                       00850000
*********************************************************************** 00860000
* Invoke the IEFSSVT REQUEST(CREATE) macro to build and initialize    * 00870000
* the vector table, using the static function routine input table.    * 00880000
* The function routines reside in LINKLIB and must be loaded to       * 00890000
* global storage to make them available to all address spaces.        * 00900000
* Register notation is used to identify the output token for          * 00910000
* demonstration purposes.                                             * 00920000
*********************************************************************** 00930000
         LA    2,TOKEN1                                                 00940000
*                                                                       00950000
         IEFSSVT REQUEST=CREATE,SUBNAME=SSCTSNAM,SSVTDATA=AOMSSVT,     *00960000
               OUTTOKEN=(2),LOADTOGLOBAL=YES,MAXENTRIES=ENTRIES,       +00970000
               RETCODE=RC,RSNCODE=REASON,                              +00980000
               MF=(E,VTPARMS)                                           00990000
*                                                                       01000000
         B     TESTVTCR(15)            Check return code                01010000
*                                                                       01020000
TESTVTCR EQU   *                                                        01030000
         B     OPTIONS                 0 - Processing successful        01040000
         B     VTERR                   4 - Warning                      01050000
         B     VTERR                   8 - Invalid parameters           01060000
         B     VTERR                  12 - Request failure              01070000
         B     VTERR                  16 - Error loading subsystem      01080000
         B     VTERR                  20 - System error                 01090000
         B     VTERR                  24 - SSI service not available    01100000
*                                                                       01110000
*********************************************************************** 01470000
* Inform the SSI that AOM will respond to the SETSSI command.         * 01480000
*********************************************************************** 01490000
OPTIONS  EQU   *                       Entry for successful PUT         01500000
*                                                                       01510000
         IEFSSI REQUEST=OPTIONS,SUBNAME=SSCTSNAM,COMMAND=YES,          +01520000
               RETCODE=RC,RSNCODE=REASON,                              +01530000
               MF=(E,SSIPARMS)                                          01540000
*                                                                       01550000
         B     TESTOPT(15)             Check return code                01560000
*                                                                       01570000
TESTOPT  EQU   *                                                        01580000
         B     ACTIVATE                0 - Processing successful        01590000
         B     SSIERR                  4 - Warning                      01600000
         B     SSIERR                  8 - Invalid parameters           01610000
         B     SSIERR                 12 - Request failure              01620000
         B     SSIERR                 16 - Not defined                  01630000
         B     SSIERR                 20 - System error                 01640000
         B     SSIERR                 24 - SSI service not available    01650000
*                                                                       01660000
ACTIVATE EQU   *                       Entry for successful OPTIONS     01670000
*********************************************************************** 01700000
* Activate the subsystem.                                             * 01710000
*********************************************************************** 01720000
         IEFSSI REQUEST=ACTIVATE,SUBNAME=SSCTSNAM,INTOKEN=TOKEN1,      +01730000
               RETCODE=RC,RSNCODE=REASON,                              +01740000
               MF=(E,SSIPARMS)                                          01750000
*                                                                       01760000
         B     TESTACT(15)                                              01770000
*                                                                       01780000
TESTACT  EQU   *                                                        01790000
         B     ACTIVEOK                0 - Processing successful        01800000
         B     SSIERR                  4 - Warning                      01810000
         B     SSIERR                  8 - Invalid parameters           01820000
         B     SSIERR                 12 - Request failed               01830000
         B     SSIERR                 16 - Not defined                  01840000
         B     SSIERR                 20 - System error                 01850000
         B     SSIERR                 24 - SSI service not available    01860000
*                                                                       01870000
ACTIVEOK EQU   *                                                        01880000
         WTO 'AOM - SUBSYSTEM INITIALIZED'                              01890000
         B     DONE                                                     01900000
*                                                                       01910000
VTERR    EQU   *                       Entry for IEFSSVT error          01920000
         MVC   FAILSRV(L'SSVTSRV),SSVTSRV  Get name of failing service  01930000
         B     ERRMSG                  Issue error message              01940000
*                                                                       01950000
SSIERR   EQU   *                       Entry for IEFSSI error           01960000
         MVC   FAILSRV(L'SSISRV),SSISRV  Get name of failing service    01970000
*                                                                       01980000
**********************************************************************  01990000
* Convert the return and reason code and issue an error message.     *  02000000
**********************************************************************  02010000
ERRMSG   EQU   *                                                        02020000
         MVC   SERVERRD(SERVMSGL),SERVERRS  Copy static message         02030000
*                                                                       02040000
         L     7,RC                    Get return code                  02050000
         CVD   7,DOUBLE                Convert to decimal               02060000
         UNPK  RCODE1,DOUBLE           Make return code printable       02070000
         OI    RCODE1+3,X'F0'          Ensure printable sign nibble     02080001
         MVC   SERVERRD+43(2),RCODE1+2  Put return code in message      02090000
*                                                                       02100000
         L     7,REASON                Get reason code                  02110000
         CVD   7,DOUBLE                Convert to decimal               02120000
         UNPK  RCODE1,DOUBLE           Make reason code printable       02130000
         OI    RCODE1+3,X'F0'          Ensure printable sign nibble     02140001
         MVC   SERVERRD+55(4),RCODE1   Put reason code in message       02150000
*                                                                       02160000
         MVC   SERVERRD+18(L'FAILSRV),FAILSRV  Put name of failing     +02170000
                                         service in message             02180000
         WTO   MF=(E,SERVERRD),CONSNAME=JSICNAME  Issue message         02190000
         B     DONE                                                     02200000
*                                                                       02210000
INITERR  EQU   *                                                        02220000
         MVC   INITERRD(INITMSGL),INITERRS  Copy static message         02230000
         WTO   MF=(E,INITERRD),CONSNAME=JSICNAME  Issue message         02240000
         B     DONE                                                     02250000
*                                                                       02260000
ESTAERR  EQU   *                                                        02270000
         MVC   ESTAERRD(ESTAMSGL),ESTAERRS  Copy static message         02280000
         WTO   MF=(E,ESTAERRD),CONSNAME=JSICNAME  Issue message         02290000
         B     RETURN                                                   02300000
*                                                                       02310000
*********************************************************************** 02320000
* Cancel the ESTAE and return to caller.                              * 02330000
*********************************************************************** 02340000
DONE     EQU   *                                                        02350000
         ESTAE 0                                                        02360000
RETURN   EQU   *                                                        02370000
         L     8,4(13)                 Pointer to caller's savearea     02380000
         STORAGE RELEASE,LENGTH=WORKALEN,ADDR=(13),SP=230,KEY=PROP      02390001
         LR    13,8                                                     02400000
         RETURN (14,12),RC=0                                            02410000
*                                                                       02420000
*********************************************************************** 02430000
* ESTAE routine.                                                      * 02440000
*********************************************************************** 02450000
AOMERR   EQU   *                                                        02460000
         DROP  12                      Drop current addressability      02470000
         USING AOMERR,15               Set addressability to AOMERR     02480000
         LR    12,15                   Copy address of AOMERR           02490000
         S     12,=A(AOMERR-AOMSSINI)  Reestablish code register        02500000
         DROP  15                      Drop addressability to AOMERR    02510000
         USING AOMSSINI,12             Reset addressability             02520000
         CL    0,=F'12'                If no SDWA provided              02530000
         BE    AOMERRA                 Branch to percolate              02540000
         USING SDWA,1                                                   02550000
         L     4,SDWAPARM                                               02560000
         L     4,0(4)                                                   02570000
         DROP  1                                                        02580000
         SETRP WKAREA=(1),RC=4,RETADDR=(4),FRESDWA=YES,RETREGS=YES      02590000
AOMERRA  EQU   *                                                        02600000
         XR    15,15                   Indicate percolation             02610000
         BR    14                                                       02620000
*                                                                       02630000
*********************************************************************** 02640000
* Define static function routine input table.                         * 02650000
*********************************************************************** 02660000
         IEFSSVTI TYPE=INITIAL,SSVTDATA=AOMSSVT,TABLEN=STABLEN          02670000
* Note: FCODES=4 (EOT) disabled by default to limit WTO volume;         02690001
*       uncomment below and set ENTRIES=H'2' to enable EOT tracking.    02695001
*        IEFSSVTI TYPE=ENTRY,NUMFCODES=1,FCODES=4,FUNCNAME=AOMSS04      02700003
         IEFSSVTI TYPE=ENTRY,NUMFCODES=1,FCODES=8,FUNCNAME=AOMSS08      02701002
         IEFSSVTI TYPE=FINAL                                            02710000
*                                                                       02720000
*********************************************************************** 02750000
* Function routine data.                                              * 02760000
*********************************************************************** 02770000
ENTRIES  DC    H'1'                                                     02810003
SSVTSRV  DC    CL7'IEFSSVT'                                             02820000
SSISRV   DC    CL7'IEFSSI '                                             02830000
*                                                                       02850000
ARETRY   DC    A(INITERR)                                               02860000
*                                                                       02870000
SERVERRS WTO 'AOM  ERROR IN xxxxxxx SERVICE, RETCODE xx, RSNCODE xxxx',+02880000
               CONSNAME=,MF=L                                           02890000
SERVMSGL EQU   *-SERVERRS                                               02900000
*                                                                       02910000
INITERRS WTO 'AOM - SUBSYSTEM INITIALIZATION FAILED',                  +02920000
               CONSNAME=,MF=L                                           02930000
INITMSGL EQU   *-INITERRS                                               02940000
*                                                                       02950000
ESTAERRS WTO 'AOM - SUBSYSTEM ESTAE FAILED',                           +02960000
               CONSNAME=,MF=L                                           02970000
ESTAMSGL EQU   *-ESTAERRS                                               02980000
*                                                                       02990000
*                                                                       03000000
         LTORG                                                          03010000
*                                                                       03020000
WORKAREA DSECT                                                          03030000
SAVEAREA DS    18F                                                      03040000
         DS    0D                                                       03050000
DOUBLE   DS    CL8                     CVD work area                    03060000
RCODE1   DS    F                       Return/reason code in message    03070000
RC       DS    F                       Return code                      03080000
REASON   DS    F                       Reason code                      03090000
FAILSRV  DS    CL7                     Name of failing service          03110000
         DS    0F                                                       03120000
TOKEN1   DS    F                       Vector table token               03130000
*                                                                       03160000
         IEFSSVT MF=(L,VTPARMS)                                         03170000
*                                                                       03180000
         IEFSSI MF=(L,SSIPARMS)                                         03190000
*                                                                       03200000
SERVERRD WTO 'AOM  ERROR IN xxxxxxx SERVICE, RETCODE xx, RSNCODE xxxx',+03210000
               CONSNAME=,MF=L                                           03220000
INITERRD WTO 'AOM - SUBSYSTEM INITIALIZATION FAILED',                  +03230000
               CONSNAME=,MF=L                                           03240000
ESTAERRD WTO 'AOM - SUBSYSTEM ESTAE FAILED',                           +03250000
               CONSNAME=,MF=L                                           03260000
*                                                                       03270000
ESTAED   ESTAE PARAM=ARETRY,MF=L                                        03280000
*                                                                       03290000
WORKALEN EQU *-WORKAREA                                                 03300000
*                                                                       03310000
         CVT DSECT=YES             CVT                                  03390000
         IEFJESCT                  JESCT                                03410000
         IEFJSCVT                  SSCVT                                03430000
         IEFJSRC                   SSI return and reason codes          03450000
         IEFJSIPL                  Init routine parameter list          03470000
         IHASDWA                                                        03500000
         IEFSSVTI TYPE=LIST                                             03520000
         END                                                            03540000
