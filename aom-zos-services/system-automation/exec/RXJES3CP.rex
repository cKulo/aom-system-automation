/* Rexx */                                                              00010000
/*%Copyright Copyright (c)  2004.  Christian Kulovits  */               00011002
/*%Copyright All Rights Reserved.  */                                   00012002
/*%Copyright Version 01.02  2004.08.12   11:42:43.580457 */             00013002
                                                                        00020000
Parse Source . Mode .                                                   00030000
If Mode = 'COMMAND' Then Parse Upper Arg /* arg1 arg2 */ StackOption    00031001
                    Else Parse Upper Arg /* arg1, arg2, */ StackOption  00031101
                                                                        00032000
Select                                                                  00033000
   When Mode = 'FUNCTION' Then StackOption = 'FUNCTION'                 00034000
   When StackOption = 'FIFO' Then Nop                                   00035000
   When StackOption = 'LIFO' Then Nop                                   00036000
   When StackOption = 'NONE' Then Nop                                   00037000
   When StackOption = 'FUNCTION' Then Nop                               00038000
   Otherwise                                                            00039000
   StackOption = 'NONE'                                                 00040000
   End                                                                  00050000
                                                                        00060000
Numeric digits 10                         /* allow for fullword addr */ 00070000
CVT      = c2d(storage(10,4))                                           00080000
JESCT    = c2d(storage(d2x(CVT+296),4))     /* A(JESCT) */              00090000
SSCT     = c2d(storage(d2x(JESCT+24),4))    /* A(SSCT) */               00100000
Do While SSCT > 0                                                       00110000
   SSCTSNAM = storage(d2x(SSCT+8),4)           /* Subsystem Name */     00120000
   If SSCTSNAM = 'JES3' Then Do                                         00130000
      SSCTSSVT = c2d(storage(d2x(SSCT+16),4))                           00140000
      SVTSYSTS = c2d(storage(d2x(SSCTSSVT+996),4))                      00150000
      SVTPLEXS = c2d(storage(d2x(SSCTSSVT+1000),4))                     00160000
      SystemPrefix = strip(storage(d2x(SVTSYSTS+1),8))                  00170000
      SysplexPrefix = strip(storage(d2x(SVTPLEXS+1),8))                 00180000
      Select                                                            00181000
         When StackOption = 'FIFO' Then Do                              00182000
            Queue SystemPrefix                                          00182100
            Queue SysplexPrefix                                         00182200
            End                                                         00182300
         When StackOption = 'LIFO' Then Do                              00182400
            Push SystemPrefix                                           00182500
            Push SysplexPrefix                                          00182600
            End                                                         00182700
         When StackOption = 'FUNCTION' Then Do                          00182800
            FuncResp = SystemPrefix SysplexPrefix                       00182900
            Return FuncResp                                             00183000
            End                                                         00183100
         When StackOption = 'NONE' Then Do                              00183200
            Say SystemPrefix                                            00183300
            Say SysplexPrefix                                           00183400
            End                                                         00183500
         Otherwise                                                      00183600
         End                                                            00183700
      Leave                                                             00183800
      End                                                               00184000
   SSCT = c2d(storage(d2x(SSCT+4),4))                                   00185000
   End                                                                  00186000
                                                                        00187000
Return 0                                                                00470002
