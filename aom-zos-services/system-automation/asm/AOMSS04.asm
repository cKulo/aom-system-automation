AOMSS04  CSECT                                                          00010000
AOMSS04  AMODE  ANY                                                     00020000
AOMSS04  RMODE  ANY                                                     00030000
*********************************************************************** 00040000
*                                                                     * 00050000
*  Function:                                                          * 00060000
*                                                                     * 00070000
*     This function routine of the AOM subsystem is invoked by the    * 00071000
*     SSI broadcast of EOT and issues a WTO to indicate this event.   * 00072000
*                                                                     * 00073000
*********************************************************************** 00074000
*                                                                     * 00075000
*  Name of the module:  AOMSS04                                       * 00076000
*                                                                     * 00077000
*  System macros used:                                                * 00078000
*                       FREEMAIN                                      * 00079000
*                       GETMAIN                                       * 00080000
*                       IEFJSCVT                                      * 00090000
*                       IEFJSSIB                                      * 00100000
*                       IEFSSOBH                                      * 00110000
*                       WTO                                           * 00120000
*                                                                     * 00130000
*  Base register:  12                                                 * 00140000
*                                                                     * 00150000
*  Other register use:                                                * 00160000
*                  10   SSCVT                                         * 00170000
*                  11   SSOB                                          * 00180000
*                   9   SSIB                                          * 00190000
*                                                                     * 00200000
*  Attributes:                                                        * 00210000
*     This routine must be reentrant and reside in a library          * 00220000
*     accessible at the time subsystem initialization occurs.         * 00230000
*                                                                     * 00240000
*********************************************************************** 00250000
*                                                                       00260000
*********************************************************************** 00270000
* Chain saveareas                                                     * 00280000
*********************************************************************** 00290000
         USING AOMSS04,12                                               00300000
         SAVE  (14,12)                 Save caller registers            00310000
         LR    12,15                   Establish module base register   00320000
*                                                                       00330000
         LR    10,0                    Establish addressability         00340000
         USING SSCT,10                  to the SSCVT                    00350000
         LR    11,1                    Establish addressability         00360000
         USING SSOB,11                  to the SSOB                     00370000
*                                                                       00380000
         GETMAIN R,LV=WORKALEN         Get working storage              00390000
         ST    13,4(1)                 Chain saveareas forward          00400000
         ST    1,8(13)                 Chain saveareas backward         00410000
         LR    13,1                    Point to this module's savearea  00420000
         USING WORKAREA,13                                              00430000
*                                                                       00440000
*********************************************************************** 00450000
* Validate the request and issue a WTO for message AOMSS04            * 00460000
*********************************************************************** 00470000
         L     9,SSOBSSIB              Establish addressability         00480000
         USING SSIB,9                   to the SSIB                     00490000
         CLC   SSIBSSNM,SSCTSNAM       Verify the subsystem name        00500000
         BNE   ERROR                   This should never happen         00510000
*                                                                       00520000
         L     8,SSOBINDV              Establish addressability         00530000
         USING SSOBEXT,8                to the SSEN                     00540000
*                                                                       00550000
         MVC   EOTWTOD(EOTWTOL),EOTWTOS    Copy static message          00560000
*                                                                       00570000
         TM    SSETFLAG,SSETYPE        Abnormal termination ?           00580001
         BO    *+4+6                   Yes ...                          00590000
         MVC   EOTWTOD+4+9(2),=C'  '   Put reason code in message       00600000
*                                                                       00610000
         LH    7,SSETASID              Get ASID                         00620000
         CVD   7,DOUBLE                Convert to decimal               00630000
         UNPK  F,DOUBLE                Make printable                   00631000
         MVZ   F+3(1),F                                                 00632000
         MVC   EOTWTOD+4+48(4),F       Put into message                 00633000
*                                                                       00634000
         L     7,SSETASCB                                               00635000
         USING ASCB,7                                                   00636000
         L     15,ASCBJBNI             A(JOBNAME) FOR INITIATED PROGS   00637000
         LTR   15,15                                                    00638000
         BNZ   SETJOBNM                                                 00639000
         L     15,ASCBJBNS             A(JOBNAME) FOR STC               00640000
         LTR   15,15                                                    00640100
         BZ    ISSWTO                  Yes ...                          00640600
SETJOBNM MVC   EOTWTOD+4+25(8),0(15)   Put jobname into Message         00640800
*                                                                       00640900
ISSWTO   WTO   MF=(E,EOTWTOD)                                           00641000
*                                                                       00642000
         MVC   SSOBRETN,=F'0'          Indicate function success        00643000
         B     RETURN                                                   00644000
*                                                                       00645000
ERROR    EQU   *                                                        00646000
         MVC   SSOBRETN,=F'4'          Indicate function failure        00647000
*                                                                       00648000
*********************************************************************** 00649000
* Return to the SSI                                                   * 00650000
*********************************************************************** 00660000
RETURN   EQU   *                                                        00670000
         L     8,4(13)                 Pointer to caller's savearea     00680000
         FREEMAIN R,LV=WORKALEN,A=(13)                                  00690000
         LR    13,8                                                     00700000
         LM    14,12,12(13)            Restore caller' registers        00710000
         LA    15,0                    RC=0                             00720000
         BSM   0,14                    Return to the SSI                00730000
*                                                                       00740000
EOTWTOS  WTO   'AOMSS04  ABNORMAL EOT OF jobname  stepname ASID xxxx', +00750000
               ROUTCDE=(2),MF=L                                         00760000
EOTWTOL  EQU   *-EOTWTOS                                                00770000
*                                                                       00780000
         LTORG                                                          00790000
*                                                                       00800000
WORKAREA DSECT                                                          00810000
LSA      DS    18F                                                      00820000
DOUBLE   DS    D                       CVD work area                    00830000
F        DS    F                       Fullword workarea                00840000
*                                                                       00850000
EOTWTOD  WTO   'AOMSS04  xxNORMAL EOT OF xxxxxxxx xxxxxxxx ASID xxxx', +00851000
               ROUTCDE=(2),MF=L                                         00852000
WORKALEN EQU *-WORKAREA                                                 00852100
*                                                                       00852200
         IEFJSCVT                                                       00852300
         IEFJSSOB (ET),CONTIG=NO                                        00852400
         IEFJSSIB                                                       00852500
         IHAASCB                                                        00852600
         END                                                            00852700
