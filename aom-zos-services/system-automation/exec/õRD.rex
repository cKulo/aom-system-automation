/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
                                                                        00040000
/*%INCLUDE AO$EXC */                                                    00050000
/*%INCLUDE AO$TRACE */                                                  00060000
/*%INCLUDE AO$ARG */                                                    00070000
                                                                        00080000
parse arg Profile Table .                                               00090003
                                                                        00100003
T.Name = Profile""Table                                                 00110003
M1 = 'OMIT'                                                             00120004
M2 = 'OMIT'                                                             00130004
M3 = 'OMIT'                                                             00140004
M4 = 'OMIT'                                                             00150004
M5 = 'OMIT'                                                             00160004
M6 = 'OMIT'                                                             00170004
M7 = 'OMIT'                                                             00180004
M8 = 'OMIT'                                                             00190004
                                                                        00200004
RDTB = T.Name                                                           00210004
                                                                        00220004
/*"ISPEXEC CONTROL ERRORS RETURN"*/                                     00230004
"ISPEXEC LIBDEF ISPTLIB DATASET ID('CANDLE.AF340.RKANISP')"             00240009
                                                                        00250004
select                                                                  00260004
   when Table = 'RS' then do                                            00270003
      RDTBDES = 'Resource Definitions'                                  00280005
      M1 = '_Z$RSRNAME'                                                 00290004
      M8 = '*'copies(' ',130)'+'                                        00300004
                                                                        00310003
      M1 = overlay('%Description:$RSDESC', M1, 16)                      00320007
      M2 = overlay('%  System Id:$RSSYSID', M2, 16)                     00330007
      M3 = overlay('%  Task Name:$RSTASK', M3, 16)                      00340007
      M4 = overlay('% Group Name:$RSGROUP', M4, 16)                     00350007
      M5 = overlay('% Class Name:$RSCLASS', M5, 16)                     00360007
      M6 = overlay('% Predecessor Wait Time:$RSPREDWT', M6, 16)         00370007
      M7 = overlay('%          Warning Time:$RSSTPWRN', M7, 16)         00380007
                                                                        00390003
      M2 = overlay('%Calendar:$RSCAL', M2, 38)                          00400004
                                                                        00410003
      M2 = overlay('%  Check Exit:$RSCEXIT ', M2, 60)                   00420003
      M3 = overlay('% Notify Exit:$RSNEXIT',  M3, 60)                   00430003
      M4 = overlay('%Notify Group:$RSNGROUP', M4, 60)                   00440003
                                                                        00450003
      M1 = overlay('%       Always Active:$RSALWAYS', M1, 90)           00460003
      M2 = overlay('%     Always Activity:$RSALACT',  M2, 90)           00470003
      M3 = overlay('%  Activity Qualifier:$RSALACTP', M3, 90)           00480003
      M4 = overlay('%Recovery Retry Limit:$RSRETLIM', M4, 90)           00490003
      M5 = overlay('%       Within Period:$RSRETPRD', M5, 90)           00500005
                                                                        00510003
      "ISPEXEC VPUT (RDTAB, RDTBDES, M1, M2, M3, M4, M5, M6, M7, M8)"   00520004
      "ISPEXEC TBOPEN "T.Name" NOWRITE"                                 00530003
      "ISPEXEC TBDISPL "T.Name" PANEL(õRD)"                             00540003
      "ISPEXEC TBCLOSE "T.Name                                          00550003
      end                                                               00560003
                                                                        00570000
   when Table = 'AC',                                                   00580005
    !   Table = 'A2' then do                                            00590005
      RDTBDES = 'Resource Activities'                                   00600005
      M1 = '_Z$ACRNAME'                                                 00610004
      M8 = '*'copies(' ',130)'+'                                        00620004
                                                                        00630004
      M1 = overlay('$ACACTION', M1, 16)                                 00640007
      M1 = overlay('$ACAPARM', M1, 20)                                  00650004
      M1 = overlay('%Process:$ACACTCMD', M1, 25)                        00660007
      M2 = overlay('% Success Process:$ACSUCCSS', M2, 16)               00670007
      M3 = overlay('% Failure Process:$ACFAIL', M3, 16)                 00680007
      M4 = overlay('%Activity Timeout:$ACTIME', M4, 16)                 00690007
      M5 = overlay('%Maximum Retry Count:$ACTRIES', M5, 13)             00700007
                                                                        00710004
      "ISPEXEC VPUT (RDTAB, RDTBDES, M1, M2, M3, M4, M5, M6, M7, M8)"   00720004
      "ISPEXEC TBOPEN "T.Name" NOWRITE"                                 00730004
      "ISPEXEC TBDISPL "T.Name" PANEL(õRD)"                             00740004
      "ISPEXEC TBCLOSE "T.Name                                          00750004
      end                                                               00760004
                                                                        00770004
   when Table = 'AM',                                                   00780005
    !   Table = 'M2' then do                                            00790005
      RDTBDES = 'Resource Activity Messages'                            00800005
      M1 = '_Z$AMRNAME'                                                 00810005
      M8 = '*'copies(' ',130)'+'                                        00820005
                                                                        00830005
      M1 = overlay('$AMACTION', M1, 16)                                 00840007
      M1 = overlay('%WTO:$AMTEXT', M1, 35)                              00860008
      M2 = overlay('$AMAPARM', M2, 22)                                  00861008
      M2 = overlay('%Jobname:$AMJOBNM', M2, 35)                         00870005
      M2 = overlay('%Sysid:$AMSYSID', M2, 55)                           00880005
      M2 = overlay('%Flag:$AMFLAG', M2, 73)                             00890005
                                                                        00900005
      "ISPEXEC VPUT (RDTAB, RDTBDES, M1, M2, M3, M4, M5, M6, M7, M8)"   00910005
      "ISPEXEC TBOPEN "T.Name" NOWRITE"                                 00920005
      "ISPEXEC TBDISPL "T.Name" PANEL(õRD)"                             00930005
      "ISPEXEC TBCLOSE "T.Name                                          00940005
      end                                                               00950005
                                                                        00960005
   when Table = 'SC',                                                   00970005
    !   Table = 'SM' then do                                            00980005
      RDTBDES = 'Resource Eschedule Entries'                            00990005
      M1 = '_Z$SCRNAME'                                                 01000005
      M8 = '*'copies(' ',130)'+'                                        01010005
                                                                        01020005
      M1 = overlay('%Calender:$SCCALNAM', M1, 16)                       01030007
      M2 = overlay('%Daytype:$SCDAYFR', M2, 16)                         01040007
      M2 = overlay('%or Specific Date:$SCDATEFR', M2, 42)               01050005
      M3 = overlay('%Order:$SCACTTOP', M3, 16)                          01060007
      M4 = overlay('%Time:$SCTIMEFR', M4, 16)                           01070007
      M4 = overlay('%Late Time:$SCLATEFR', M4, 42)                      01080005
      M5 = overlay('%Activity:$SCACTFRM', M5, 35)                       01090005
      M5 = overlay('%Qualifier:$SCACTFRP', M5, 35)                      01100005
                                                                        01110005
      "ISPEXEC VPUT (RDTAB, RDTBDES, M1, M2, M3, M4, M5, M6, M7, M8)"   01120005
      "ISPEXEC TBOPEN "T.Name" NOWRITE"                                 01130005
      "ISPEXEC TBDISPL "T.Name" PANEL(õRD)"                             01140005
      "ISPEXEC TBCLOSE "T.Name                                          01150005
      end                                                               01160005
                                                                        01170005
   when Table = 'RE',                                                   01180006
    !   Table = 'RM' then do                                            01190005
      RDTBDES = 'Resource Recovery Messages'                            01200005
      M1 = '_Z$RENAME'                                                  01210005
      M8 = '*'copies(' ',130)'+'                                        01220005
                                                                        01230005
      M1 = overlay('%WTO Text:$RETEXT ', M1, 16)                        01240007
      M2 = overlay('% Jobname:$REJOBNM ', M2, 16)                       01250007
      M2 = overlay('%Sysid:$RESYSID ', M2, 37)                          01260007
      M2 = overlay('%Recovery Activity:$REACTION ', M2, 54)             01270005
      M2 = overlay('%Qualifier:$REPARM ', M2, 83)                       01280005
                                                                        01290005
      "ISPEXEC VPUT (RDTAB, RDTBDES, M1, M2, M3, M4, M5, M6, M7, M8)"   01300005
      "ISPEXEC TBOPEN "T.Name" NOWRITE"                                 01310006
      "ISPEXEC TBDISPL "T.Name" PANEL(õRD)"                             01320005
      "ISPEXEC TBCLOSE "T.Name                                          01330005
      end                                                               01340005
                                                                        01350006
/* when Table = 'RE',                                                   01360006
    !   Table = 'RM' then do                                            01370006
      RDTBDES = 'Resource Recovery Messages'                            01380006
      M1 = '_Z$RENAME'                                                  01390006
      M8 = '*'copies(' ',130)'+'                                        01400006
                                                                        01410006
      M1 = overlay('%WTO Text:_RETEXT ', M1, 16)                        01420007
      M2 = overlay('% Jobname:_REJOBNM ', M2, 16)                       01430007
      M2 = overlay('%Sysid:_RESYSID ', M2, 33)                          01440006
      M2 = overlay('%Recovery Activity:_REACTION ', M2, 54)             01450006
      M2 = overlay('%Qualifier:_REPARM ', M2, 83)                       01460006
                                                                        01470006
      "ISPEXEC VPUT (RDTAB, RDTBDES, M1, M2, M3, M4, M5, M6, M7, M8)"   01480006
      "ISPEXEC TBOPEN "T.Name" WRITE"                                   01490006
                                                                        01500006
      tdtop = 0                                                         01510006
      csr = 0                                                           01520006
      cur = 'ZCMD'                                                      01521006
      TbRC = 0                                                          01530006
      do until (TbRC >= 8)                                              01540006
         if TbRC < 4 then do                                            01550006
            "ISPEXEC TBTOP "T.Name                                      01560006
            "ISPEXEC TBSKIP "T.Name" NUMBER("tdtop")"                   01570006
            "ISPEXEC TBDISPL "T.Name" PANEL(õRD)",                      01580006
                                     "CURSOR("cur")",                   01590006
                                     "CSRROW("csr")",                   01600006
                                     "ROWID(ROWID)",                    01610006
                                     "POSITION(CRP)",                   01620006
                                     "AUTOSEL(NO)"                      01630006
            end                                                         01640006
         else do                                                        01650006
            "ISPEXEC TBDISPL "T.Name "CURSOR("cur")",                   01660006
                                     "CSRROW("csr")",                   01670006
                                     "ROWID(ROWID)",                    01680006
                                     "POSITION(CRP)",                   01690006
                                     "AUTOSEL(NO)"                      01700006
            end                                                         01710006
         TbRc = rc                                                      01720006
                                                                        01730006
         tdtop = ZTDTOP                                                 01750006
         tdsels = ZTDSELS                                               01760006
                                                                        01770006
         parse var ZCMD pcmd o1                                         01780006
                                                                        01790006
         select                                                         01800006
            when pcmd = '' then do                                      01810006
               end                                                      01811006
            otherwise                                                   01820006
            end                                                         01830006
                                                                        01840006
         if TbRC = 4 ! tdsels > 0 then do                               01850006
            cur = 'LCMD'                                                01860006
            csr = CRP                                                   01870006
            select                                                      01880006
               when LCMD = 'C' then do                                  01890006
                  "ISPEXEC TBPUT "T.Name                                01891006
                  end                                                   01900006
               otherwise                                                01910006
               end                                                      01920006
            end                                                         01921006
                                                                        01930006
         if TbRC = 8 then do                                            01940006
            "ISPEXEC TBEND "T.Name                                      01950006
            end                                                         01960006
                                                                        01970006
         end                                                            01990006
      end                                                               01991006
*/                                                                      02000006
   when Table = 'PM',                                                   02010006
    !   Table = 'PR' then do                                            02020006
      RDTBDES = 'Resource Predecessors'                                 02030006
      M1 = '_Z$PRRNAME'                                                 02040006
                                                                        02050006
      M1 = overlay('$PRPNAME', M1, 16)                                  02060007
      M1 = overlay('$PRSUCC', M1, 26)                                   02070007
      M1 = overlay('$PRVER', M1, 36)                                    02080007
                                                                        02090006
      "ISPEXEC VPUT (RDTAB, RDTBDES, M1, M2, M3, M4, M5, M6, M7, M8)"   02100006
      "ISPEXEC TBOPEN "T.Name" NOWRITE"                                 02110006
      "ISPEXEC TBDISPL "T.Name" PANEL(õRD)"                             02120006
      "ISPEXEC TBCLOSE "T.Name                                          02130006
      end                                                               02140006
                                                                        02150006
   otherwise                                                            02160006
   end                                                                  02170006
"ISPEXEC LIBDEF ISPTLIB"                                                02180006
return                                                                  02190006
                                                                        02200006
/*%INCLUDE AO$ERROR */                                                  02210006
                                                                        02220005
