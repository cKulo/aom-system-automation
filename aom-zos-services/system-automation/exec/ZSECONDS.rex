/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 2002.  Christian Kulovits  */                00020002
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.5  2007.12.10   21:01:04.306275 */              00031004
/*                                                                      00040000
                                                                        00050000
   ZSECONDS                                                             00060000
                                                                        00070000
   Returns up to five characters giving the number of seconds since     00080000
   midnight + arg(1) in the format: sssss (no leading zeroes or blanks, 00081000
   except for a result of 0). The number of seconds is decreased by     00081100
   the number of seconds per day (86400) if passing midnight and a date 00081203
   in the form mm/dd/yy is appended.                                    00081303
                                                                        00160000
*/                                                                      00170000
                                                                        00180000
   Parse arg Delay                                                      00200000
                                                                        00210000
   sssss = time('S') + Delay                                            00211001
   If sssss > 86400 Then Do                                             00212003
      secs = sssss // 86400                                             00212204
      days = (sssss-secs) / 86400                                       00212704
      sssss = secs date('U',date('C')+days,'C')                         00212804
      End                                                               00212904
                                                                        00213001
   Return sssss                                                         00360001
