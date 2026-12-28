SMFU1    RSECT                                                          00010002
SMFU1    AMODE ANY                                                      00011002
SMFU1    RMODE ANY                                                      00012002
         SAVE  (14,12),,SMFU1-&SYSDATE-&SYSTIME-KULOVITS-CHRISTIAN      00020000
         USING SMFU1,10                                                 00030000
         LR    10,15                                                    00040000
         LM    2,4,0(1)                                                 00050000
*                                                                       00060000
*  SUPPRESS ALL SMF TYPE '02'X AND '03'X (DUMP HEADER, TRAILER)         00060103
*                                                                       00060203
         USING SMF2,3                                                   00060500
         CLI   SMF2RTY,X'02'           DUMP HEADER ?                    00060600
         BE    RC04                    YES ...                          00060702
         CLI   SMF2RTY,X'03'           DUMP TRAILER ?                   00060800
         BE    RC04                    YES ...                          00060902
*                                                                       00061200
RC00     LA    15,0                    NORMAL PROCESSING                00140002
         B     RETURN                                                   00140100
RC04     LA    15,4                    DONT WRITE TO OUTPUT DATASET     00140202
RETURN   RETURN (14,12),T,RC=(15)                                       00141001
*                                                                       00150000
         DROP  10                                                       00190500
*                                                                       00190600
SMF2     DSECT                                                          00190700
SMF2LEN  DS    H           RECORD LENGTH                                00190800
SMF2SEG  DS    H                                                        00190900
SMF2FLG  DS    X                                                        00191000
SMF2RTY  DS    X                                                        00192000
         END   SMFU1                                                    00196000
