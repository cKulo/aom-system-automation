/*         AO$ARG - Set arguments from REXXarg(AF) to REXXarg(TSO) */   00010007
                                                                        00020005
/*%INCLUDE AO$PARSE */                                                  00030005
                                                                        00040005
If arg() > 1 Then Do                                                    00050009
   arg = ''                                                             00060009
   Do i = 1 to arg()                                                    00070009
      arg = space(arg arg(i))                                           00080009
      End                                                               00090009
   End                                                                  00100009
Else Parse Arg arg                                                      00110009
/* End of  AO$ARG                                                  */   00120007
