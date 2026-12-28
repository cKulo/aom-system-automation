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
      "ISPEXEC LIBDEF ISPTABL DATASET ID("ISPTLIB")"                    00141001
   End                                                                  00220000
/*                                                                      00230001
   TABRS = Profile !! 'RS'                                              00240001
   TABAC = Profile !! 'A2'                                              00241001
   TABAM = Profile !! 'AM'                                              00242001
   TABRE = Profile !! 'RE'                                              00242101
   TABPR = Profile !! 'PR'                                              00242201
   TABEV = Profile !! 'EV'                                              00242301
   TABDO = Profile !! 'DO'                                              00242401
   TABSC = Profile !! 'SC' */                                           00242501
                                                                        00242700
call UpdateIspfTables Profile !! 'A2'                                   00242801
call UpdateIspfTables Profile !! 'AC'                                   00242901
                                                                        00243001
return                                                                  00300000
                                                                        00310000
UpdateIspfTables: Procedure                                             03234601
                                                                        03234700
   parse upper arg TABAC .                                              03234801
                                                                        03234900
   "ISPEXEC TBOPEN "TABAC /*" NOWRITE"*/                                03247200
   "ISPEXEC TBTOP "TABAC                                                03247300
   "ISPEXEC TBSKIP "TABAC                                               03247400
   If rc = 0 then do until rc > 0                                       03247500
/*       RS.rs.AC.i.ACTION = ACACTION                                   03248201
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
      if ACACTION = 'STOP' & ACAPARM = '' then do                       03250401
         parse var ACACTCMD ex "'" p "'"                                03250501
         parse var p a1 a2 a3                                           03250601
         if ACSUCCSS = '' then do                                       03250701
            ACSUCCSS = space(ex "'"space(a1 "SUCCESS" a3)"'")           03250801
            end                                                         03250901
         if ACFAIL = '' then do                                         03251001
            ACFAIL = space(ex "'"space(a1 "FAILURE" a3)"'")             03251101
            end                                                         03251201
         "ISPEXEC TBPUT "TABAC                                          03251301
         end                                                            03251501
                                                                        03251601
      "ISPEXEC TBSKIP "TABAC                                            03251701
      End                                                               03251801
/* "ISPEXEC TBEND "TABAC*/                                              03251901
   "ISPEXEC TBCLOSE "TABAC                                              03252001
                                                                        03252101
   Return                                                               03260701
                                                                        03260801
