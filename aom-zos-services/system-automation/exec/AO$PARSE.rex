/*         AO$PARSE - Perform standard parse source instruction      */ 00010001
parse source Src.Env Src.Mode Src.Exec,                                 00020000
             Src.Dd Src.Dsn Src.Cmd Src.Hostcmd,                        00030000
             Src.Asidname Src.Token                                     00040000
Src.Resource = Src.Exec                                                 00050002
/*%INCLUDE AO$TRPID */                                                  00051008
/* End of  AO$PARSE                                                  */ 00070000
