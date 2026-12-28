/*         AO$MCFE  - MCF member trailer                             */ 00010001
grp = value("MCF.Member."Src.Exec".Group")                              00020010
MCF.Group.grp.Status = 4                                                00030003
RC = SHARVPUT("SYSTEM","MCF.Group."grp".Status")                        00040010
Return                                                                  00050010
                                                                        00060001
/* Returns an unique TRAP Identifier */                                 00070007
TrapId:                                                                 00080004
Return Src.Exec''right(value('id',id+1),8,'0')                          00090010
                                                                        00100004
/*%INCLUDE AO$ERROR */                                                  00110001
                                                                        00120001
/* End of  AO$MCFE                                                   */ 00130010
