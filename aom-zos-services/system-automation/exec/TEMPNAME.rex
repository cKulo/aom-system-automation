x = Time(option)                                                        00001010
/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits.  */               00011000
/*%Copyright All Rights Reserved.  */                                   00012000
                                                                        00013000
/*%INCLUDE AO$EXC */                                                    00014007
/*%INCLUDE AO$TRACE */                                                  00015007
/*%INCLUDE AO$ARG */                                                    00016007
                                                                        00016107
say  racfuser("SYSLOG")                                                 00016406
say  racfuser("AFOPCM")                                                 00016506
say 'racfuser'("DSNCMSTR")                                              00016606
                                                                        00016708
say "Env      >"Src.Env                                                 00016808
say "Mode     >"Src.Mode                                                00016908
say "Exec     >"Src.Exec                                                00017008
say "Dd       >"Src.Dd                                                  00017108
say "Dsn      >"Src.Dsn                                                 00017208
say "Cmd      >"Src.Cmd                                                 00017308
say "Hostcmd  >"Src.Hostcmd                                             00017408
say "Asidname >"Src.Asidname                                            00017508
Src.Token                                                               00017608
/* End of  AO$PARSE                                                  */ 00017708
  ISPEXEC  VPUT  NAMELIST  ASIS                                         00017809
  IF &LASTCC ^= 0 THEN    /* RETURN CODES                          */ + 00017909
    DO                    /*  8 - VARIABLE NOT FOUND               */   00018009
    END                   /* 16 - DATA TRUNCATION                  */   00018109
  ELSE                    /* 20 - SEVERE ERROR                     */ + 00018209
    DO                    /*                                       */   00018309
    END                   /*                                       */   00018409
                                                                        00018508
say "Hello from Tempname !"                                             00018608
say "AOM.Wto.Rout ="     AOM.Wto.Rout                                   00018708
rc = SHARVGET("SYSTEM","AOM.Wto")                                       00018808
say "AOM.Wto.Rout ="     AOM.Wto.Rout                                   00018908
say "AOM.Wto.Desc ="     AOM.Wto.Desc                                   00019008
say "AOM.Wto.MsgPrefix ="AOM.Wto.MsgPrefix                              00019108
drop AOM.                                                               00019208
rc = SHARVGET("SYSTEM","AOM.WTO")                                       00019308
say "AOM.Wto.Rout ="     AOM.Wto.Rout                                   00019408
say "AOM.Wto.Desc ="     AOM.Wto.Desc                                   00019508
say "AOM.Wto.MsgPrefix ="AOM.Wto.MsgPrefix                              00019608
drop AOM.                                                               00019708
rc = SHARVGET("SYSTEM","AOM.")                                          00019808
say "AOM.Wto.Rout ="     AOM.Wto.Rout                                   00019908
say "AOM.Wto.Desc ="     AOM.Wto.Desc                                   00020008
say "AOM.Wto.MsgPrefix ="AOM.Wto.MsgPrefix                              00020108
say "AOM.Exec.TraceOpt ="AOM.Exec.TraceOpt                              00020208
say "AOM.Notify.User ="  AOM.Notify.User                                00020308
                                                                        00021007
/*%INCLUDE AO$ERROR */                                                  00030007
                                                                        00040007
