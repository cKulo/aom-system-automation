SMFU1    CSECT                                                          00010000
*********************************************************************** 00010100
*                                                                     * 00010200
*  PROGRAM:     SMFU1 (IFASMFDP USER1 EXIT)                           * 00010300
*  AUTHOR:      CHRISTIAN KULOVITS                                    * 00010400
*  ENVIRONMENT: Z/OS - HIGH LEVEL ASSEMBLER (HLASM)                   * 00010500
*                                                                     * 00010600
*  DESCRIPTION:                                                       * 00010700
*    IFASMFDP USER1 EXIT USED DURING MULTI-GENERATION SMF DUMP        * 00010800
*    CONSOLIDATION RUNS. INSPECTS EVERY INPUT RECORD FROM DUMPIN AND  * 00010900
*    SUPPRESSES EXISTING SMF RECORD TYPE 2 (DUMP HEADER) AND TYPE 3   * 00011000
*    (DUMP TRAILER) RECORDS SO THAT IFASMFDP + SMFU2/SMFU3 PRODUCE    * 00011100
*    A SINGLE UNIFIED HEADER/TRAILER PAIR FOR THE CONSOLIDATED DUMP.  * 00011200
*                                                                     * 00011300
*  INPUT PARAMETERS (R1 -> 3-WORD PARAMETER LIST):                    * 00011400
*    +0 (R2) = ADDRESS OF 3-WORD USER WORK AREA                       * 00011500
*    +4 (R3) = ADDRESS OF SMF RECORD READ FROM DUMPIN (SMF2 DSECT)    * 00011600
*    +8 (R4) = ADDRESS OF DUMPOUT DCB                                 * 00011700
*                                                                     * 00011800
*  REGISTER USAGE:                                                    * 00011900
*    R1      = PARAMETER LIST POINTER ON ENTRY                        * 00012000
*    R2-R4   = UNPACKED PARAMETER LIST ADDRESSES                      * 00012100
*    R10     = PROGRAM BASE REGISTER                                  * 00012200
*    R13     = CALLER SAVE AREA POINTER                               * 00012300
*    R14     = RETURN ADDRESS                                         * 00012400
*    R15     = ENTRY POINT ADDRESS / RETURN CODE ON EXIT              * 00012500
*                                                                     * 00012600
*  RETURN CODES (R15):                                                * 00012700
*    RC = 0  - PROCESS RECORD NORMALLY (PASS TO SELECTION / DUMPOUT)  * 00012800
*    RC = 4  - SUPPRESS RECORD (DO NOT WRITE TO OUTPUT DATASET)       * 00012900
*                                                                     * 00013000
*********************************************************************** 00013100
         SAVE  (14,12),,SMFU1-&SYSDATE-&SYSTIME-KULOVITS-CHRISTIAN      00020000
         USING SMFU1,10                ESTABLISH ADDRESSABILITY         00030000
         LR    10,15                   LOAD BASE REGISTER FROM ENTRY    00040000
         LM    2,4,0(1)                R2=WORKAREA, R3=SMFREC, R4=DCB   00050000
*                                                                       00060000
*  SUPPRESS ALL SMF TYPE '02'X AND '03'X (DUMP HEADER, TRAILER)         00060103
*                                                                       00060203
         USING SMF2,3                  MAP SMF HEADER DSECT TO R3       00060500
         CLI   SMF2RTY,X'02'           IS RECORD TYPE 2 (DUMP HEADER)?  00060600
         BE    RC04                    YES -> SUPPRESS RECORD (RC=4)    00060702
         CLI   SMF2RTY,X'03'           IS RECORD TYPE 3 (DUMP TRAILER)? 00060800
         BE    RC04                    YES -> SUPPRESS RECORD (RC=4)    00060902
         DROP  3                       RELEASE SMF HEADER MAPPING       00061000
*                                                                       00061200
RC00     LA    15,0                    RC=0: NORMAL RECORD PROCESSING   00140002
         B     RETURN                  EXIT TO IFASMFDP                 00140100
RC04     LA    15,4                    RC=4: DO NOT WRITE TO OUTPUT     00140202
RETURN   RETURN (14,12),T,RC=(15)      RESTORE REGISTERS & RETURN       00141001
*                                                                       00150000
         DROP  10                      RELEASE BASE REGISTER            00190500
*                                                                       00190600
*********************************************************************** 00190610
*  SMF RECORD HEADER DSECT (STANDARD 18-BYTE HEADER PREFIX)           * 00190620
*********************************************************************** 00190630
SMF2     DSECT                                                          00190700
SMF2LEN  DS    H                       RECORD LENGTH (RDW)              00190800
SMF2SEG  DS    H                       SEGMENT DESCRIPTOR               00190900
SMF2FLG  DS    X                       SYSTEM INDICATOR FLAGS           00191000
SMF2RTY  DS    X                       RECORD TYPE ('02'X/'03'X)        00192000
         END   SMFU1                                                    00196000
