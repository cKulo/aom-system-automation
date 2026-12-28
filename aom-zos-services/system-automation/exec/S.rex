/* Rexx */                                                              00010000
If arg() > 1 Then Do                                                    00012000
   cmd = ''                                                             00013000
   Do i = 1 to arg()                                                    00014000
      cmd = space(cmd arg(i))                                           00015000
      End                                                               00016000
   End                                                                  00017000
Else Parse Arg cmd                                                      00018000
RC = afshow(cmd)                                                        00020000
If RC = 0 Then Do n = 1 To AFSHOW.0                                     00030000
   v = n + 1                                                            00031000
/* Parse Var AFSHOW.n 'šAOP0767 NAME ='VarName                          00040000
   Parse Var AFSHOW.v 'šAOP0768 VALUE='VarValue                         00041000
   If VarName ^= '' Then Do                                             00042000
      If length(space(Varname)) > 32 Then VName = left(VName,31)'+'     00043000
                                     Else VName = left(VarName,32)      00044000
      Say VName '=' VarValue                                            00050000
      n = v                                                             00051000
      End                                                               00052000
   Else*/ Say AFSHOW.n                                                  00053000
   End                                                                  00060000
