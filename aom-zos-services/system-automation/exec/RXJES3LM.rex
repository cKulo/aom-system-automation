/* Rexx */                                                              00001000
                                                                        00002000
Parse Source . Mode .                                                   00003000
If Mode = 'COMMAND' Then Parse Upper Arg /* arg1 arg2 */ StackOption    00004000
                    Else Parse Upper Arg /* arg1, arg2, */ StackOption  00005000
                                                                        00006000
Select                                                                  00007000
   When Mode = 'FUNCTION' Then StackOption = 'FUNCTION'                 00008000
   When StackOption = 'FIFO' Then Nop                                   00009000
   When StackOption = 'LIFO' Then Nop                                   00009100
   When StackOption = 'NONE' Then Nop                                   00009200
   When StackOption = 'FUNCTION' Then Nop                               00009300
   Otherwise                                                            00009400
   StackOption = 'NONE'                                                 00009500
   End                                                                  00009600
                                                                        00009700
Numeric digits 10                                                       00030000
CVT      = c2d(storage(10,4))                                           00040000
JESCT    = c2d(storage(d2x(CVT+296),4))     /* A(JESCT) */              00050000
SSCT     = c2d(storage(d2x(JESCT+24),4))    /* A(SSCT) */               00060000
Buffer = ''                                                             00070000
iLocal = 0                                                              00080000
Do While SSCT > 0                                                       00090000
   SSCTSNAM = storage(d2x(SSCT+8),4)           /* Subsystem Name */     00100000
   If SSCTSNAM = 'JES3' Then Do                                         00110000
      SSCTSSVT = c2d(storage(d2x(SSCT+16),4))                           00120000
      /* Test If the active Main is the Global */                       00130000
      ActMPC = c2d(storage(d2x(SSCTSSVT+776),4))                        00140000
      ActMPSYSTEM = storage(d2x(ActMPC+90),1)                           00150000
      If bitand(ActMPSYSTEM,'50'x) = '50'x Then Do                      00160000
         MPC = c2d(storage(d2x(SSCTSSVT+780),4))                        00170000
         Do While MPC > 0                                               00180000
            MPSYSTEM = storage(d2x(MPC+90),1)                           00190000
            Status = 'RESET'                                            00200000
            /* This is a Local main ? */                                00210000
            If bitand(MPSYSTEM,'08'x) = '08'x Then Do                   00220000
               iLocal = iLocal + 1                                      00230000
               MPNAME = strip(storage(d2x(MPC+56),8))                   00240000
               MPLFLG = storage(d2x(MPC+788),1)                         00250000
               /* Local Main is ipled ? */                              00260000
               If bitand(MPLFLG,'10'x) = '10'x Then Status = 'IPLED'    00270000
               Select                                                   00281000
                  When StackOption = 'FIFO' Then Do                     00282000
                     Queue MPNAME Status                                00283000
                     End                                                00284000
                  When StackOption = 'LIFO' Then Do                     00285000
                     Push MPNAME Status                                 00286000
                     End                                                00287000
                  When StackOption = 'FUNCTION' Then Do                 00288000
                     Buffer = Buffer MPNAME Status                      00288100
                     End                                                00289100
                  When StackOption = 'NONE' Then Do                     00289200
                     Say MPNAME Status                                  00289300
                     End                                                00289400
                  Otherwise                                             00289500
                  End                                                   00289600
               End                                                      00290000
            MPC = c2d(storage(d2x(mpc),4))                              00300000
            End                                                         00310000
         If iLocal > 0 Then RetCode = 0                                 00320000
                       Else RetCode = 4                                 00330000
         If StackOption = 'FUNCTION',                                   00331000
         Then Return RetCode iLocal space(Buffer)                       00331100
         Else Return Retcode                                            00340000
         End                                                            00350000
      Else Return 8 /* This is not the Global */                        00360000
      End                                                               00370000
   SSCT = c2d(storage(SSCT+4),4)                                        00380000
   End                                                                  00390000
                                                                        00400000
Return 12 /* JES3 Subsystem not found */                                00410000
                                                                        00411000
