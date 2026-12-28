/* Rexx */                                                              00010000
enqrc = enqueue('AFOPER', Src.Exec, 'STEP', 'EXCL', 'WAIT', 60)         00020000
If enqrc <> 0 Then Return                                               00030001
