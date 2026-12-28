/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1999.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.6  2006.04.27   10:24:28.734800 */              00003105
                                                                        00004000
/*%INCLUDE AO$EXC */                                                    00005000
/*%INCLUDE AO$TRACE */                                                  00006000
/*                                                                      00008000
   this EXEC returns directory information for the                      00009000
    specified pds                                                       00010000
*/                                                                      00011000
                                                                        00012000
parse arg dsn pattern                                                   00020001
                                                                        00030000
Call Free                                                               00043004
                                                                        00050204
RC = ENQUEUE('DDNAME','RXDIR','STEP','EXCL','WAIT')                     00050305
                                                                        00050405
"ALLOC DSN("dsn") DDNAME(RXDIR) DSORG(PS) RECFM(F) LRECL(256)",         00051002
  " BLKSIZE(256) SHR"                                                   00060002
address MVS "EXECIO * DISKR RXDIR 1 (STEM block. FINIS)"                00070002
                                                                        00071000
if rc > 0 then do                                                       00080000
   Call Free
   return 0
   end
                                                                        00081000
members = 0   /* member count */                                        00090000
                                                                        00100000
do i = 1 to block.0                                                     00110000
   BlockLength = c2d(substr(block.i,1,2))                               00120000
   j = 3                                                                00130000
   do while j <= BlockLength                                            00140000
      member = substr(block.i,j,8)                    /* member name */ 00150000
      if member = 'FFFFFFFFFFFFFFFF'x then leave                        00160000
      ttr = c2x(substr(block.i,j+8,3))                /* ttr in pds */  00170000
      alias = c2d(substr(block.i,j+11,1))%128         /* an alias */    00180000
      len = c2d(bitand(substr(block.i,j+11,1),'1f'x))*2                 00190000
      data = c2x(substr(block.i,j+12,len))            /* user data */   00200000
        /* length of entry is 12 bytes plus */                          00210000
        /* 2 * the number of half words     */                          00220000
      if match(member,pattern) then,                                    00221001
         queue member ttr len alias data                                00230001
        /* we stack member name ttr length alias-indicator */           00240000
      j = j+len+12                   /* next member */                  00250000
      members = members + 1                                             00260000
      end                                                               00270000
   if member = 'FFFFFFFFFFFFFFFF'x then leave                           00280000
   end                                                                  00290000
                                                                        00291000
drop block. member                                                      00300000
Call Free                                                               00310004
return members                                                          00320000
                                                                        00321004
Free:                                                                   00330004
                                                                        00330104
   Signal Off Error                                                     00330204
                                                                        00330304
   RC = DEQUEUE('DDNAME','RXDIR','STEP')                                00330405
   "FREE DDNAME(RXDIR)"                                                 00331004
   Return                                                               00332004
                                                                        00340000
/*%INCLUDE AO$ERROR */                                                  00350000
                                                                        00360000
