/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 2000.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
                                                                        00040000
parse upper arg Profile ISPTLIB .                                       00050000
                                                                        00060000
If sysvar('SYSISPF') = 'NOT ACTIVE' then do                             00070000
   "PDF CMD(%"sysvar('SYSICMD') Profile")"                              00080000
   Exit 0                                                               00090000
   End                                                                  00100000
                                                                        00110000
If sysvar('SYSENV') = 'FORE' then do                                    00120000
   if ISPTLIB <> '' then,                                               00130000
      "ISPEXEC LIBDEF ISPTLIB DATASET ID("ISPTLIB")"                    00140000
      "ISPEXEC LIBDEF ISPTABL DATASET ID("ISPTLIB")"                    00141000
                                                                        00150000
   "ALLOC F(AOMLIST) UNIT(VIO) SP(1 10) TRA REL NEW DEL REUS",          00160000
        "DSORG(PS) RECFM(F B A)",                                       00170000
        "LRECL(132) BLKSIZE(8184)"                                      00180000
                                                                        00190000
   "ISPEXEC LMINIT DATAID(LID) DDNAME(AOMLIST) ENQ(EXCLU)"              00200000
   "ISPEXEC LMOPEN DATAID(&LID) OPTION(OUTPUT)"                         00210000
   End                                                                  00220000
Else do                                                                 00230000
   "ALLOC F(SYSPRINT) DA(*) SP(1 10) SHR REUS",                         00240000
        "DSORG(PS) RECFM(F B A)",                                       00241000
        "LRECL(132) BLKSIZE(8184)"                                      00242000
   End                                                                  00242100
                                                                        00242200
call UpdateIspfTables Profile                                           00242300
                                                                        00242400
                                                                        00242800
If sysvar('SYSENV') = 'FORE' then do                                    00242900
   "ISPEXEC LIBDEF ISPTLIB"                                             00243000
   "ISPEXEC LMCLOSE DATAID(&LID)"                                       00244000
   "ISPEXEC CONTROL DISPLAY SAVE"                                       00245000
   "ISPEXEC EDIT DATAID(&LID) PROFILE(DATA)"                            00246000
   "ISPEXEC CONTROL DISPLAY RESTORE"                                    00247000
   "ISPEXEC LMFREE DATAID(&LID)"                                        00248000
   "FREE F(AOMLIST)"                                                    00249000
   End                                                                  00250000
Else do                                                                 00260000
   "EXECIO 0 DISKW SYSPRINT (FINIS"                                     00270000
   End                                                                  00280000
                                                                        00290000
return                                                                  00300000
                                                                        00310000
                                                                        00320000
UpdateIspfTables: Procedure expose RS.                                  03234600
                                                                        03234700
   parse upper arg Profile .                                            03234800
                                                                        03234900
   TABRS = Profile !! 'RS'                                              03235000
   TABAC = Profile !! 'A2' /*'AC'*/                                     03235100
   TABAM = Profile !! 'AM'                                              03235200
   TABRE = Profile !! 'RE'                                              03235300
   TABPR = Profile !! 'PR'                                              03235400
   TABEV = Profile !! 'EV'                                              03235500
   TABDO = Profile !! 'DO'                                              03235600
   TABSC = Profile !! 'SC'                                              03235700
                                                                        03235800
                                                                        03235900
/* "ISPEXEC TBOPEN "TABRS" NOWRITE"                                     03236000
   "ISPEXEC TBTOP "TABRS                                                03236100
   "ISPEXEC TBSKIP "TABRS                                               03236200
   rs = 0                                                               03236300
   If rc = 0 then do until rc > 0                                       03236400
      rs = rs + 1                                                       03236500
      RS.rsrname.Index = rs                                             03236600
      RS.rs.Status = 0                                                  03236700
      RS.rs.SU.0 = 0                                                    03236800
      RS.rs.RE.0 = 0                                                    03236900
      RS.rs.AC.0 = 0                                                    03237000
      RS.rs.AM.0 = 0                                                    03238000
      RS.rs.PR.0 = 0                                                    03239000
      RS.rs.EV.0 = 0                                                    03239100
      RS.rs.DO.0 = 0                                                    03239200
      RS.rs.SC.0 = 0                                                    03239300
      RS.rs.RNAME  = RSRNAME                                            03239400
      RS.rs.ACTS   = RSACTS                                             03239500
      RS.rs.ALACT  = RSALACT                                            03239600
      RS.rs.ALACTP = RSALACTP                                           03239700
      RS.rs.ALWAYS = RSALWAYS                                           03239800
      RS.rs.CAL    = RSCAL                                              03239900
      RS.rs.CEXIT  = RSCEXIT                                            03240000
      RS.rs.CLASS  = RSCLASS                                            03240100
      RS.rs.DESC   = RSDESC                                             03240200
      RS.rs.GROUP  = RSGROUP                                            03240300
      RS.rs.MESS   = RSMESS                                             03240400
      RS.rs.NEXIT  = RSNEXIT                                            03240500
      RS.rs.NGROUP = RSNGROUP                                           03240600
      RS.rs.PREDS  = RSPREDS                                            03240700
      RS.rs.PREDWT = RSPREDWT                                           03240800
      RS.rs.RCVR   = RSRCVR                                             03240900
      RS.rs.RETLIM = RSRETLIM                                           03241000
      RS.rs.RETPRD = RSRETPRD                                           03241100
      RS.rs.SCHED  = RSSCHED                                            03241200
      RS.rs.STPWRN = RSSTPWRN                                           03241300
      RS.rs.SYSID  = RSSYSID                                            03241400
      RS.rs.TASK   = RSTASK                                             03241500
      RS.rs.TYPE   = RSTYPE                                             03241600
      RS.rs.VER    = RSVER                                              03241700
      "ISPEXEC TBSKIP "TABRS                                            03241800
      End                                                               03241900
   RS.0 = rs                                                            03242000
   "ISPEXEC TBEND "TABRS                                                03242100
                                                                        03242200
   "ISPEXEC TBOPEN "TABRE" NOWRITE"                                     03242300
   "ISPEXEC TBTOP "TABRE                                                03242400
   "ISPEXEC TBSKIP "TABRE                                               03242500
   If rc = 0 then do until rc > 0                                       03242600
      if symbol('RS.'rename'.Index') = 'VAR' then do                    03242700
         rs = RS.rename.Index                                           03242800
                                                                        03242900
         RS.rs.RE.0 = RS.rs.RE.0 + 1                                    03243000
         i = RS.rs.RE.0                                                 03243100
                                                                        03243200
         RS.rs.RE.i.TASK   = RETASK                                     03243300
         RS.rs.RE.i.TEXT   = RETEXT                                     03243400
         RS.rs.RE.i.JOBNM  = REJOBNM                                    03243500
         RS.rs.RE.i.SYSID  = RESYSID                                    03243600
         RS.rs.RE.i.ACTION = REACTION                                   03243700
         RS.rs.RE.i.APARM  = REPARM                                     03243800
         End                                                            03243900
      "ISPEXEC TBSKIP "TABRE                                            03244000
      End                                                               03245000
   "ISPEXEC TBEND "TABRE                                                03246000
*/                                                                      03247000
   "ISPEXEC TBOPEN "TABAC /*" NOWRITE"*/                                03247200
   "ISPEXEC TBTOP "TABAC                                                03247300
   "ISPEXEC TBSKIP "TABAC                                               03247400
   If rc = 0 then do until rc > 0                                       03247500
/*    if symbol('RS.'acrname'.Index') = 'VAR' then do                   03247600
         rs = RS.acrname.Index                                          03247700
                                                                        03247800
         RS.rs.AC.0 = RS.rs.AC.0 + 1                                    03247900
         i = RS.rs.AC.0                                                 03248000
                                                                        03248100
         RS.rs.AC.i.ACTION = ACACTION                                   03248200
         RS.rs.AC.i.APARM  = ACAPARM                                    03248300
         RS.rs.AC.i.ACTCMD = ACACTCMD                                   03248400
         RS.rs.AC.i.FAIL   = ACFAIL                                     03248500
         RS.rs.AC.i.SUCCSS = ACSUCCSS                                   03248600
         RS.rs.AC.i.TIME   = ACTIME                                     03248700
         RS.rs.AC.i.TRIES  = ACTRIES                                    03248800
         RS.rs.AC.i.AM.0 = 0                                            03248900
         End */                                                         03249000
      if ACACTION = 'START' & ACAPARM = '' then do                      03249100
         parse var ACACTCMD ex "'" p "'"                                03249200
         parse var p a1 a2 a3                                           03249300
         if ACSUCCSS = '' then do                                       03249400
            ACSUCCSS = space(ex "'"space(a1 "SUCCESS" a3)"'")           03249500
            end                                                         03249600
         if ACFAIL = '' then do                                         03249700
            ACFAIL = space(ex "'"space(a1 "FAILURE" a3)"'")             03249800
            end                                                         03249900
         "ISPEXEC TBPUT "TABAC                                          03250000
         end                                                            03250200
                                                                        03250300
      if ACACTION = 'STOP' & ACAPARM = '' then do                       03250400
         parse var ACACTCMD ex "'" p "'"                                03250500
         parse var p a1 a2 a3                                           03250600
         if ACSUCCSS = '' then do                                       03250700
            ACSUCCSS = space(ex "'"space(a1 "SUCCESS" a3)"'")           03250800
            end                                                         03250900
         if ACFAIL = '' then do                                         03251000
            ACFAIL = space(ex "'"space(a1 "FAILURE" a3)"'")             03251100
            end                                                         03251200
         "ISPEXEC TBPUT "TABAC                                          03251300
         end                                                            03251500
                                                                        03251600
      "ISPEXEC TBSKIP "TABAC                                            03251700
      End                                                               03251800
/* "ISPEXEC TBEND "TABAC*/                                              03251900
   "ISPEXEC TBCLOSE "TABAC                                              03252000
                                                                        03252100
/* "ISPEXEC TBOPEN "TABAM" NOWRITE"                                     03252200
   "ISPEXEC TBTOP "TABAM                                                03252300
   "ISPEXEC TBSKIP "TABAM                                               03252400
   If rc = 0 then do until rc > 0                                       03252500
      rs = RS.amrname.Index                                             03252600
                                                                        03252700
      RS.rs.AM.0 = RS.rs.AM.0 + 1                                       03252800
      i = RS.rs.AM.0                                                    03252900
                                                                        03253000
      RS.rs.AM.i.ACTION = AMACTION                                      03253100
      RS.rs.AM.i.APARM  = AMAPARM                                       03253200
      RS.rs.AM.i.TEXT   = AMTEXT                                        03253300
      RS.rs.AM.i.JOBNM  = AMJOBNM                                       03253400
      RS.rs.AM.i.SYSID  = AMSYSID                                       03253500
      RS.rs.AM.i.FLAG   = AMFLAG                                        03253600
                                                                        03253700
      Do a = 1 to RS.rs.AC.0                                            03253800
         If RS.rs.AC.a.ACTION = RS.rs.AM.i.ACTION,                      03253900
          & RS.rs.AC.a.APARM = RS.rs.AM.i.APARM then do                 03254000
            RS.rs.AC.a.AM.0 = RS.rs.AC.a.AM.0 + 1                       03254100
            j = RS.rs.AC.a.AM.0                                         03254200
            RS.rs.AC.a.AM.j = i                                         03254300
            Leave                                                       03254400
            End                                                         03254500
         End                                                            03254600
                                                                        03254700
   "ISPEXEC TBSKIP "TABAM                                               03254800
      End                                                               03254900
   "ISPEXEC TBEND "TABAM                                                03255000
                                                                        03255100
   Do i = 1 to RS.rs.AC.0                                               03255200
                                                                        03255300
      End                                                               03255400
                                                                        03255500
   "ISPEXEC TBOPEN "TABPR" NOWRITE"                                     03255600
   "ISPEXEC TBTOP "TABPR                                                03255700
   "ISPEXEC TBSKIP "TABPR                                               03255800
   If rc = 0 then do until rc > 0                                       03255900
      if symbol('RS.'prrname'.Index') = 'VAR',                          03256000
       & symbol('RS.'prpname'.Index') = 'VAR' then do                   03256100
         rs = RS.prrname.Index                                          03256200
         RS.rs.PR.0 = RS.rs.PR.0 + 1                                    03256300
         p = RS.rs.PR.0                                                 03256400
         RS.rs.PR.p = RS.prpname.Index                                  03256500
         RS.rs.PR.p.SUCC = PRSUCC                                       03256600
                                                                        03256700
         rs = RS.prpname.Index                                          03256800
         RS.rs.SU.0 = RS.rs.SU.0 + 1                                    03256900
         s = RS.rs.SU.0                                                 03257000
         RS.rs.SU.s = RS.prrname.Index                                  03257100
         End                                                            03257200
                                                                        03257300
      "ISPEXEC TBSKIP "TABPR                                            03257400
      End                                                               03257500
   "ISPEXEC TBEND "TABPR                                                03257600
                                                                        03257700
   "ISPEXEC TBOPEN "TABSC" NOWRITE"                                     03257800
   "ISPEXEC TBTOP "TABSC                                                03257900
   "ISPEXEC TBSKIP "TABSC                                               03258000
   If rc = 0 then do until rc > 0                                       03258100
      if symbol('RS.'scrname'.Index') = 'VAR' then do                   03258200
         rs = RS.scrname.Index                                          03258300
                                                                        03258400
         RS.rs.SC.0 = RS.rs.SC.0 + 1                                    03258500
         i = RS.rs.SC.0                                                 03258600
                                                                        03258700
         RS.rs.SC.i.DATEFR = SCDATEFR                                   03258800
         RS.rs.SC.i.DAYFR  = SCDAYFR                                    03258900
         RS.rs.SC.i.TIMEFR = SCTIMEFR                                   03259000
         RS.rs.SC.i.ACTFRM = SCACTFRM                                   03259100
         RS.rs.SC.i.ACTFRP = SCACTFRP                                   03259200
         RS.rs.SC.i.LATEFR = SCLATEFR                                   03259300
         RS.rs.SC.i.DATETO = SCDATETO                                   03259400
         RS.rs.SC.i.DAYTO  = SCDAYTO                                    03259500
         RS.rs.SC.i.TIMETO = SCTIMETO                                   03259600
         RS.rs.SC.i.ACTTO  = SCACTTO                                    03259700
         RS.rs.SC.i.ACTTOP = SCACTTOP                                   03259800
         RS.rs.SC.i.LATETO = SCLATETO                                   03259900
         RS.rs.SC.i.DAYTOR = SCDAYTOR                                   03260000
         RS.rs.SC.i.CALNAM = SCCALNAM                                   03260100
         End                                                            03260200
      "ISPEXEC TBSKIP "TABSC                                            03260300
      End                                                               03260400
   "ISPEXEC TBEND "TABSC                                                03260500
*/                                                                      03260600
   Return                                                               03260700
                                                                        03260800
                                                                        03260900
Put: Procedure expose LID                                               03261000
                                                                        03261100
   parse arg Text                                                       03261200
   LINE1 = left(Text,132)                                               03261300
                                                                        03261400
   If sysvar('SYSENV') = 'FORE' then do                                 03261500
      "ISPEXEC LMPUT DATAID(&LID)",                                     03261600
                    "MODE(INVAR)",                                      03261700
                    "DATALOC(LINE1)",                                   03261800
                    "DATALEN(132)"                                      03262000
      End                                                               03270000
   Else do                                                              03280000
      "EXECIO 1 DISKW SYSPRINT (STEM LINE"                              03290000
      End                                                               03300000
   Return                                                               03310000
                                                                        03320000
