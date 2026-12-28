/*         AO$MCFB  - MCF member header                              */ 00010002
/*%INCLUDE AO$EXC */                                                    00020001
/*%INCLUDE AO$TRACE */                                                  00030001
                                                                        00040001
RC = SHARVGET("SYSTEM","MCF.Groups")                                    00050011
If symbol("MCF.Groups") = "VAR" Then Do                                 00060011
   End                                                                  00070011
Else Do                                                                 00080011
   "WTO 'MCF is not initialized, execution of message list",            00090007
        Src.Exec "canceled.'"                                           00100007
   End                                                                  00110011
                                                                        00120007
MbrName = Src.Exec                                                      00130007
                                                                        00140007
RC = SHARVGET("SYSTEM","MCF.Group."GrpName".")                          00150011
RC = SHARVGET("SYSTEM","MCF.Member."MbrName".")                         00160011
If symbol("MCF.Member."MbrName".Group") = "VAR" Then Do                 00170011
   grp = MCF.Member.MbrName.Group                                       00180007
   If symbol("MCF.Group."grp".Member") = "VAR" Then Do                  00190011
      If MCF.Group.grp.Member = MbrName Then Do                         00200011
         End                                                            00210011
      Else Do                                                           00220011
         "WTO 'Group Name" grp "already assigned to Member",            00230007
               MCF.Group.grp.Member"'"                                  00240007
         Return                                                         00250011
         End                                                            00260011
      End                                                               00270011
   End                                                                  00280011
                                                                        00290007
If symbol("MCF.Group."GrpName".Status") = "VAR" Then Do                 00300011
   If MCF.Group.GrpName.Status > 1 Then Do                              00310011
      "TRAP DELETE("Src.Exec"*)"                                        00320007
      MCF.Group.GrpName.Status = 1                                      00330007
      RC = SHARVPUT("SYSTEM","MCF.Group."GrpName".Status")              00340011
      End                                                               00350011
   End                                                                  00360011
Else Do                                                                 00370011
   MCF.Member.MbrName.Group = GrpName                                   00380008
   MCF.Group.GrpName.Member = MbrName                                   00390008
   MCF.Group.GrpName.Start  = GrpStart                                  00400008
   MCF.Group.GrpName.Stop   = GrpStop                                   00410008
   MCF.Group.GrpName.System = GrpSystem                                 00420008
   MCF.Group.GrpName.Status = 0                                         00430007
   MCF.Groups = MCF.Groups GrpName                                      00440007
   RC = SHARVPUT("SYSTEM","MCF.Member."MbrName".")                      00450011
   RC = SHARVPUT("SYSTEM","MCF.Group."GrpName".")                       00460011
   RC = SHARVPUT("SYSTEM","MCF.Groups")                                 00470011
   Return                                                               00480011
   End                                                                  00490011
                                                                        00500007
id = 0                                                                  00510007
Call SYSVGET 'AOSYSID'                                                  00520011
/* End of  AO$MCFB                                                   */ 00530011
