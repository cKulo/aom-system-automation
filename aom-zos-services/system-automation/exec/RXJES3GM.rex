/* Rexx */                                                              00001000
/*%Copyright Copyright (c)  2004.  Christian Kulovits  */               00001101
/*%Copyright All Rights Reserved.  */                                   00001201
/*%Copyright Version 01.01  2004.08.12   11:43:14.169717 */             00001301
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
Numeric digits 10                     /* allow for fullword addr */     00030000
CVT      = c2d(storage(10,4))                                           00040000
JESCT    = c2d(storage(d2x(CVT+296),4))     /* A(JESCT) */              00050000
SSCT     = c2d(storage(d2x(JESCT+24),4))    /* A(SSCT) */               00060000
MPNAME = ''                                                             00061000
Do While SSCT > 0                                                       00070000
   SSCTSNAM = storage(d2x(SSCT+8),4)           /* Subsystem Name */     00080000
   If SSCTSNAM = 'JES3' Then Do                                         00090000
      SSCTSSVT = c2d(storage(d2x(SSCT+16),4))                           00100000
      MPC = c2d(storage(d2x(SSCTSSVT+780),4))                           00110000
      Do While MPC > 0                                                  00120000
         Main = ''                                                      00130000
         MPSYSTEM = storage(d2x(MPC+90),1)                              00140000
         If bitand(MPSYSTEM,'10'x) = '10'x Then Main = 'GLOBAL'         00150000
         If bitand(MPSYSTEM,'08'x) = '08'x Then Main = 'LOCAL'          00160000
         If Main = 'GLOBAL' Then Do                                     00170000
            MPNAME = strip(storage(d2x(MPC+56),8))                      00180000
            Leave                                                       00190000
            End                                                         00200000
         MPC = c2d(storage(d2x(mpc),4))                                 00210000
         End                                                            00220000
      Leave                                                             00230000
      End                                                               00240000
   SSCT = c2d(storage(SSCT+4),4)                                        00250000
   End                                                                  00260000
                                                                        00270000
Select                                                                  00271000
   When StackOption = 'FIFO' Then Do                                    00272000
      Queue MPNAME                                                      00273000
      End                                                               00275000
   When StackOption = 'LIFO' Then Do                                    00276000
      Push MPNAME                                                       00277000
      End                                                               00279000
   When StackOption = 'FUNCTION' Then Do                                00279100
      Return MPNAME                                                     00279300
      End                                                               00279400
   When StackOption = 'NONE' Then Do                                    00279500
      Say 'Name of JES3 Global Main is' MPNAME                          00279600
      End                                                               00279800
   Otherwise                                                            00279900
   End                                                                  00280000
Return 0                                                                00281001
                                                                        00290000
