SMFU2    RSECT                                                          00010002
SMFU2    AMODE ANY                                                      00011002
SMFU2    RMODE ANY                                                      00012002
*********************************************************************** 00013000
*                                                                     * 00013100
*  PROGRAM:     SMFU2 (IFASMFDP USER2 EXIT)                           * 00013200
*  AUTHOR:      CHRISTIAN KULOVITS                                    * 00013300
*  ENVIRONMENT: Z/OS - HIGH LEVEL ASSEMBLER (HLASM) - RENT / RSECT    * 00013400
*                                                                     * 00013500
*  DESCRIPTION:                                                       * 00013600
*    IFASMFDP USER2 EXIT INVOKED AFTER RECORD SELECTION AND BEFORE    * 00013700
*    WRITING TO DUMPOUT. ALLOCATES A REENTRANT WORKAREA VIA STORAGE   * 00013800
*    OBTAIN (ANCHORED IN WORD 3 OF THE IFASMFDP USER WORK AREA) TO    * 00013900
*    TRACK THE EARLIEST (TIME1) AND LATEST (TIME98) SMF RECORD        * 00014000
*    TIMESTAMPS AS WELL AS THE TYPE 3 DUMP TRAILER TIMESTAMP (TIME99).* 00014100
*    FOR NON-TAPE TARGETS (DASD), EXPANDS THE STANDARD 18-BYTE SMF    * 00014200
*    TYPE 2 DUMP HEADER BY 24 BYTES TO 42 BYTES (X'002A') AND         * 00014300
*    INITIALIZES THE EXTENSION FIELDS FOR SUBSEQUENT IN-PLACE UPDATE  * 00014400
*    BY SMFU3 (USER3 EXIT).                                           * 00014500
*                                                                     * 00014600
*  INPUT PARAMETERS (R1 -> 3-WORD PARAMETER LIST):                    * 00014700
*    +0 (R2) = ADDRESS OF 3-WORD USER WORK AREA (WORD 3 = A(SMFWORK)) * 00014800
*    +4 (R3) = ADDRESS OF SELECTED SMF RECORD (SMF2 DSECT)            * 00014900
*    +8 (R4) = ADDRESS OF DUMPOUT DCB (PASSED TO DEVTYPE)             * 00015000
*                                                                     * 00015100
*  REGISTER USAGE:                                                    * 00015200
*    R1      = PARAMETER LIST / STORAGE OBTAIN RETURN POINTER         * 00015300
*    R2-R4   = UNPACKED PARAMETER LIST ADDRESSES                      * 00015400
*    R7      = SMFWORK DYNAMIC WORKAREA BASE REGISTER                 * 00015500
*    R10     = PROGRAM BASE REGISTER                                  * 00015600
*    R13     = CALLER SAVE AREA POINTER                               * 00015700
*    R14     = RETURN ADDRESS                                         * 00015800
*    R15     = ENTRY POINT ADDRESS / RETURN CODE ON EXIT (ALWAYS 0)   * 00015900
*                                                                     * 00016000
*  RETURN CODES (R15):                                                * 00016100
*    RC = 0  - WRITE RECORD TO DUMPOUT (ALWAYS)                       * 00016200
*                                                                     * 00016300
*********************************************************************** 00016400
         SAVE  (14,12),,SMFU2-&SYSDATE-&SYSTIME-KULOVITS-CHRISTIAN      00020000
         USING SMFU2,10                ESTABLISH ADDRESSABILITY         00030000
         LR    10,15                   LOAD BASE REGISTER FROM ENTRY    00040000
         LM    2,4,0(1)                R2=WORKAREA, R3=SMFREC, R4=DCB   00050000
*                                                                       00050101
*********************************************************************** 00050110
*  ALLOCATE OR RETRIEVE REENTRANT WORKAREA (SMFWORK)                  * 00050120
*********************************************************************** 00050130
         L     7,8(,2)                 GET A(SMFWORK) FROM USER WORD 3  00050202
         LTR   7,7                     ALREADY ALLOCATED?               00050302
         BNZ   HAVWRK                  YES -> REUSE EXISTING WORKAREA   00050402
*                                                                       00050502
         STORAGE OBTAIN,LENGTH=SMFWLEN,SP=0,CALLRKY=YES                 00050602
         LR    7,1                     SET R7 -> NEW SMFWORK AREA       00050702
         ST    7,8(,2)                 SAVE A(SMFWORK) IN USER WORD 3   00050802
         USING SMFWORK,7               MAP DYNAMIC WORKAREA             00050902
         XC    SMFWORK(SMFWLEN),SMFWORK CLEAR WORKAREA TO ZEROS         00051002
         MVC   TIME1+4(4),DECIMAL      INIT PACKED DATE SIGN (0000000F) 00051102
         MVC   TIME98+4(4),DECIMAL     INIT PACKED DATE SIGN (0000000F) 00051202
         MVC   TIME99+4(4),DECIMAL     INIT PACKED DATE SIGN (0000000F) 00051302
*                                                                       00051402
*********************************************************************** 00051500
*  DISPATCH BY SMF RECORD TYPE (HEADER X'02', TRAILER X'03', DATA)    * 00051600
*********************************************************************** 00051700
HAVWRK   USING SMFWORK,7               ESTABLISH WORKAREA MAPPING       00052002
         USING SMF2,3                  MAP SMF RECORD HEADER TO R3      00060001
         CLI   SMF2RTY,X'02'           IS RECORD TYPE 2 (DUMP HEADER)?  00060101
         BE    SETSMF2                 YES -> EXPAND HEADER ON DASD     00060201
         CLI   SMF2RTY,X'03'           IS RECORD TYPE 3 (DUMP TRAILER)? 00060301
         BNE   SETIME                  NO  -> TRACK DATA RECORD TIME    00060401
         MVC   TIME99,SMF2TME          SAVE DUMP TRAILER TIME + DATE    00060501
         B     RETURN                  EXIT TO IFASMFDP                 00060601
*                                                                       00060700
*********************************************************************** 00060710
*  CAPTURE EARLIEST (TIME1) AND LATEST (TIME98) SMF RECORD TIMESTAMPS * 00060720
*********************************************************************** 00060730
SETIME   DS    0H                                                       00060800
         TM    FLAGS,FLGTME1           FIRST DATA RECORD ALREADY SEEN?  00060900
         BO    SETIME1                 YES -> ONLY UPDATE LATEST TIME   00061000
         OI    FLAGS,FLGTME1           MARK FIRST RECORD TIMESTAMP SET  00061100
         MVC   TIME1,SMF2TME           SAVE EARLIEST RECORD TIME + DATE 00061200
SETIME1  DS    0H                                                       00061300
         MVC   TIME98,SMF2TME          UPDATE LATEST RECORD TIME + DATE 00061501
         B     RETURN                  EXIT TO IFASMFDP                 00061600
*                                                                       00061700
*********************************************************************** 00061710
*  EXPAND SMF TYPE 2 DUMP HEADER (18 -> 42 BYTES) FOR DASD TARGETS    * 00061720
*********************************************************************** 00061730
SETSMF2  DS    0H                                                       00061801
         DEVTYPE (4),TDEVTYPE          QUERY DUMPOUT DEVICE ATTRIBUTES  00062201
         CLI   DEVCLASS,X'80'          IS DUMPOUT A TAPE DEVICE?        00062301
         BE    RETURN                  YES -> LEAVE HEADER AT 18 BYTES  00063001
*                                                                       00064001
         LH    1,SMF2LEN               LOAD CURRENT RECORD LENGTH       00090000
         CH    1,=H'18'                STANDARD 18-BYTE TYPE 2 HEADER?  00091000
         BNE   RETURN                  NO  -> ALREADY EXPANDED / SKIP   00092000
         LA    1,24(,1)                ADD 24-BYTE TIMESTAMP EXTENSION  00100000
         STH   1,SMF2LEN               STORE NEW LENGTH (42 = X'002A')  00110000
         XC    SMF3TME,SMF3TME         CLEAR DUMP END TIME (+18)        00110100
         XC    SMFXTME,SMFXTME         CLEAR EARLIEST RECORD TIME (+26) 00110200
         XC    SMFXETME,SMFXETME       CLEAR LATEST RECORD TIME (+34)   00110300
         MVC   SMF3DTE,DECIMAL         INIT DUMP END DATE (0000000F)    00110400
         MVC   SMFXDTE,DECIMAL         INIT EARLIEST DATE (0000000F)    00110500
         MVC   SMFXEDTE,DECIMAL        INIT LATEST DATE (0000000F)      00110600
*                                                                       00120000
RETURN   RETURN (14,12),T,RC=0         RESTORE REGISTERS & WRITE RECORD 00180000
*                                                                       00181000
DECIMAL  DC    X'0000000F'             PACKED DECIMAL ZERO SIGN MASK    00190901
         LTORG                                                          00191002
         DROP  3,7,10                  RELEASE DSECT & BASE REGISTERS   00191602
*                                                                       00191700
*********************************************************************** 00191702
*  DYNAMIC REENTRANT WORKAREA (PASSED TO SMFU3 VIA USER WORD 3)       * 00191704
*********************************************************************** 00191706
SMFWORK  DSECT                                                          00191712
TIME1    DS    CL8                     EARLIEST SMF RECORD (TME+DTE)    00191722
TIME98   DS    CL8                     LATEST SMF RECORD (TME+DTE)      00191732
TIME99   DS    CL8                     DUMP TRAILER (TME+DTE)           00191742
FLAGS    DS    X                       STATE FLAGS BYTE                 00191752
FLGTME1  EQU   X'40'                   1 = TIME1 HAS BEEN CAPTURED      00191762
         DS    0F                      FULLWORD ALIGNMENT FOR DEVTYPE   00191772
TDEVTYPE DS    0F                      DEVTYPE OUTPUT AREA (4 BYTES)    00191782
TPMODEL  DS    C  UCBTBYT1             DEVICE MODEL BITS                00191792
TPOPTNS  DS    C  UCBTBYT2             DEVICE OPTIONS                   001917A2
DEVCLASS DS    C  UCBTBYT3             DEVICE CLASS (X'80' = TAPE)      001917B2
TPUNIT   DS    C  UCBTBYT4             DEVICE UNIT CODE                 001917C2
SMFWLEN  EQU   *-SMFWORK               TOTAL WORKAREA LENGTH            001917D2
*                                                                       001917E2
*********************************************************************** 001917E4
*  ENRICHED SMF RECORD TYPE 2 DSECT (42 BYTES = X'002A' ON DASD)      * 001917E6
*********************************************************************** 001917E8
SMF2     DSECT                                                          00191800
SMF2LEN  DS    H                       RECORD LENGTH (X'002A' = 42)     00191900
SMF2SEG  DS    H                       SEGMENT DESCRIPTOR               00192000
SMF2FLG  DS    X                       SYSTEM INDICATOR FLAGS           00192100
SMF2RTY  DS    X                       RECORD TYPE ('02'X = HEADER)     00192200
SMF2TME  DS    XL4                     DUMP START TIME (0.01S BINARY)   00193000
SMF2DTE  DS    XL4                     DUMP START DATE (0CYYDDDF)       00194000
SMF2SID  DS    CL4                     SYSTEM IDENTIFICATION (SMF SID)  00195000
SMF3TME  DS    XL4                     DUMP END TIME (FROM TYPE 3)      00196000
SMF3DTE  DS    XL4                     DUMP END DATE (FROM TYPE 3)      00197000
SMFXTME  DS    XL4                     EARLIEST RECORD TIME IN DUMP     00198000
SMFXDTE  DS    XL4                     EARLIEST RECORD DATE IN DUMP     00199000
SMFXETME DS    XL4                     LATEST RECORD TIME IN DUMP       00199100
SMFXEDTE DS    XL4                     LATEST RECORD DATE IN DUMP       00199200
         END   SMFU2                                                    00200000
