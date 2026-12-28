AOMSS08  CSECT                                                          00010000
AOMSS08  AMODE  ANY                                                     00020000
AOMSS08  RMODE  ANY                                                     00030000
*********************************************************************** 00040000
*                                                                     * 00050000
*  Function:                                                          * 00060000
*                                                                     * 00070000
*     This function routine of the AOM subsystem is invoked by the    * 00071000
*     SSI broadcast of EOM and issues a WTO to indicate this event.   * 00072000
*                                                                     * 00120000
*********************************************************************** 00130000
*                                                                     * 00140000
*  Name of the module:  AOMSS08                                       * 00150000
*                                                                     * 00160000
*  System macros used:                                                * 00170000
*                       FREEMAIN                                      * 00180000
*                       GETMAIN                                       * 00190000
*                       IEFJSCVT                                      * 00200000
*                       IEFJSSIB                                      * 00210000
*                       IEFSSOBH                                      * 00220000
*                       WTO                                           * 00230000
*                                                                     * 00240000
*  Base register:  12                                                 * 00250000
*                                                                     * 00260000
*  Other register use:                                                * 00270000
*                  10   SSCVT                                         * 00280000
*                  11   SSOB                                          * 00290000
*                   9   SSIB                                          * 00300000
*                                                                     * 00310000
*  Attributes:                                                        * 00320000
*     This routine must be reentrant and reside in a library          * 00330000
*     accessible at the time subsystem initialization occurs.         * 00340000
*                                                                     * 00350000
*********************************************************************** 00360000
*                                                                       00370000
*********************************************************************** 00380000
* Chain saveareas                                                     * 00390000
*********************************************************************** 00400000
         USING AOMSS08,12                                               00410000
         SAVE  (14,12)                 Save caller registers            00420000
         LR    12,15                   Establish module base register   00430000
*                                                                       00440000
         LR    10,0                    Establish addressability         00450000
         USING SSCT,10                  to the SSCVT                    00460000
         LR    11,1                    Establish addressability         00470000
         USING SSOB,11                  to the SSOB                     00480000
*                                                                       00490000
         STORAGE OBTAIN,LENGTH=WORKALEN,SP=230,KEY=PROP                 00491007
         ST    13,4(1)                 Chain saveareas forward          00510000
         ST    1,8(13)                 Chain saveareas backward         00520000
         LR    13,1                    Point to this module's savearea  00530000
         USING WORKAREA,13                                              00531000
*                                                                       00540000
*********************************************************************** 00570000
* Validate the request and issue a WTO for message AOMSS08            * 00580000
*********************************************************************** 00590000
         L     9,SSOBSSIB              Establish addressability         00600000
         USING SSIB,9                   to the SSIB                     00610000
         CLC   SSIBSSNM,SSCTSNAM       Verify the subsystem name        00620000
         BNE   ERROR                   This should never happen         00630000
*                                                                       00630100
         L     8,SSOBINDV              Establish addressability         00630200
         USING SSOBEXT,8                to the SSEN                     00630300
*                                                                       00630500
         MVC   EOMWTOD(EOMWTOL),EOMWTOS    Copy static message          00631000
*                                                                       00632000
         TM    SSENFLAG,SSENTYPE       Abnormal termination ?           00632100
         BO    *+4+6                   Yes ...                          00632200
         MVC   EOMWTOD+4+9(2),=C'  '   Put reason code in message       00632300
*                                                                       00632400
         LH    7,SSENASID              Get ASID                         00633000
         CVD   7,DOUBLE                Convert to decimal               00634000
         UNPK  F,DOUBLE                Make printable                   00635000
         OI    F+3,X'F0'               Ensure printable sign nibble     00636007
         MVC   EOMWTOD+4+39(4),F       Put into message                 00637003
*                                                                       00638000
         L     7,SSENASCB                                               00639703
         USING ASCB,7                                                   00639803
         L     15,ASCBJBNI             A(JOBNAME) FOR INITIATED PROGS   00639903
         LTR   15,15                                                    00640003
         BNZ   SETJOBNM                                                 00640104
*                                                                       00640206
         L     15,ASCBJBNS             A(JOBNAME) FOR STC               00640303
         LTR   15,15                                                    00640404
         BNZ   SETJOBNM                                                 00640505
*                                                                       00640606
         L     14,SSENJBNM             Get addr of jobname list         00640706
         LA    15,4(14)                                                 00640806
         LTR   14,14                   Is zero ?                        00640906
         BNZ   SETJOBNM                No ...                           00641006
*                                                                       00641106
         L     14,ASCBOUCB                                              00641206
         USING OUCB,14                                                  00641306
         LTR   14,14                   Is zero ?                        00641406
         BZ    ISSWTO                  Yes ...                          00641506
         LA    15,OUCBUSRD                                              00641606
         TM    OUCBYFL,OUCBLOG         Logon created User ?             00641706
         BO    SETJOBNM                Yes ...                          00641806
         LA    15,OUCBTRXN                                              00641906
         DROP  7,14                                                     00642006
SETJOBNM MVC   EOMWTOD+4+25(8),0(15)   Put jobname into Message         00642104
*                                                                       00642200
ISSWTO   WTO   MF=(E,EOMWTOD),LINKAGE=BRANCH                            00643007
*                                                                       00680000
         MVC   SSOBRETN,=F'0'          Indicate function success        00690000
         B     RETURN                                                   00700000
*                                                                       00710000
ERROR    EQU   *                                                        00720000
         MVC   SSOBRETN,=F'4'          Indicate function failure        00730000
*                                                                       00740000
*********************************************************************** 00750000
* Return to the SSI                                                   * 00760000
*********************************************************************** 00770000
RETURN   EQU   *                                                        00780000
         L     8,4(13)                 Pointer to caller's savearea     00790000
         STORAGE RELEASE,LENGTH=WORKALEN,ADDR=(13),SP=230,KEY=PROP      00800007
         LR    13,8                                                     00810000
         LM    14,12,12(13)            Restore caller' registers        00820000
         LA    15,0                    RC=0                             00830000
         BSM   0,14                    Return to the SSI                00840000
*                                                                       00850000
EOMWTOS  WTO   'AOMSS08  ABNORMAL EOM OF **N/A*** ASID xxxx',          +00850105
               ROUTCDE=(2),MF=L                                         00850202
EOMWTOL  EQU   *-EOMWTOS                                                00850300
*                                                                       00850400
         LTORG                                                          00850500
*                                                                       00850600
WORKAREA DSECT                                                          00850700
LSA      DS    18F                                                      00850800
DOUBLE   DS    D                       CVD work area                    00851000
F        DS    F                       Fullword workarea                00851100
*                                                                       00852000
EOMWTOD  WTO   'AOMSS08  xxNORMAL EOM OF xxxxxxxx ASID xxxx',          +00852505
               ROUTCDE=(2),MF=L                                         00852602
WORKALEN EQU *-WORKAREA                                                 00852700
*                                                                       00853000
         IEFJSCVT                                                       00860000
         IEFJSSOB (EN),CONTIG=NO                                        00890000
         IEFJSSIB                                                       00900000
         IHAASCB                                                        00910003
         IRAOUCB                                                        00911006
         END                                                            00920000
