/* REXX NOCOMMENT                                                       00010000
                                                                        00020000
Update JCL SET variable                                                 00020100
                                                                        00020200
   // SET CURRENT=2001051                                               00020300
                                                                        00021000
*/                                                                      00030000
                                                                        00040001
Parse Upper arg Variable                                                00050000
                                                                        00060000
'EXECIO * DISKR CONTROL (STEM control. FINIS'                           00070000
Do i = 1 To control.0                                                   00080000
   Parse Var control.i LinePrefix 'SET' VarName '=' VarValue LineSuffix 00090000
   VarName = strip(VarName)                                             00100000
   VarValue = strip(VarValue)                                           00110000
   If VarName = Variable Then Do                                        00120000
      VarValue = xdate('J',xdate('B',VarValue,'J')+1,'B')               00130000
      maxdate = xdate('J')                                              00131001
      If VarValue > maxdate Then VarValue = maxdate                     00132001
      control.i = LinePrefix'SET 'VarName'='VarValue LineSuffix         00140000
      End                                                               00150000
   End                                                                  00160000
                                                                        00170000
'EXECIO * DISKW CONTROL (STEM control. FINIS'                           00180000
                                                                        00190000
Return                                                                  00200000
