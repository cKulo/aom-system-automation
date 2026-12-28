/* REXX NOCOMMENT                                                       00010000
                                                                        00020000
   Enhanced Data Set Selection for SMF dump processing.                 00030000
   This Exec generates a JCL for a specified date range.                00040000
   Only the required generations of the SMFDUMP GDG are defined         00050000
   for input processing.                                                00060000
                                                                        00070000
*/                                                                      00080000
                                                                        00090016
/* arg sid date genjcl trace */                                         00100000
                                                                        00110005
Parse Upper Arg "TRACE("trc")"                                          00120000
RC = trace(trc)                                                         00130000
                                                                        00140000
Parse Upper Arg "SID("sid")"                                            00150000
Select                                                                  00160000
   When sid = "IPO1" ! sid = "SY1" Then ssid = "A"                      00170018
   When sid = "IPO2" ! sid = "SY2" Then ssid = "B"                      00180018
   When sid = "IPO3" ! sid = "SY3" Then ssid = "C"                      00190018
   When sid = "IPO4" ! sid = "SY4" Then ssid = "D"                      00200018
   When sid = "IPO5" ! sid = "SY5" Then ssid = "E"                      00210018
   When sid = "" Then Nop                                               00220000
   Otherwise                                                            00230000
      Say sid "is not a defined System Identifier !!"                   00240000
      Exit(12)                                                          00250000
   End                                                                  00260000
                                                                        00270013
Parse Upper Arg "DATE("date")"                                          00280000
If date = "" Then date = "AUTO"                                         00290000
If ^abbrev("AUTOMATIC", date) Then Do                                   00300000
   Parse Var date sdate "," edate                                       00310000
   If edate = "" Then edate = sdate                                     00320000
   If edate << sdate Then Do                                            00330000
      Say "Invalid Date range specified !!"                             00340000
      Exit(12)                                                          00350000
      End                                                               00360000
   End                                                                  00370000
                                                                        00380000
Parse Upper Arg "GENJCL("genjcl"))"                                     00390000
                                                                        00400000
Var.0 = words(genjcl)                                                   00410000
Do v = 1 to Var.0                                                       00420000
   Var = word(genjcl,v)                                                 00430000
   Parse Var Var Var.v "(" Value.v ")"                                  00440000
   End                                                                  00450000
                                                                        00460000
maxcc=0                                                                 00470000
concat. =                                                               00480000
concat.0 = 0                                                            00490000
gdg. =                                                                  00500000
gdg.0 = 1   /* gdg.1 = "OPTIONS: SID(....) AUTODATE(...)     " */       00510000
autodate =                                                              00520000
                                                                        00530000
'EXECIO * DISKR CONTROL (STEM control. FINIS'                           00540000
If word(control.1,1) == "OPTIONS:" Then Do                              00550000
   Parse Upper Var control.1 "AUTODATE(" autodate ")"                   00560000
   Parse Upper Var control.1 "SID("control.sid")"                       00570000
   If sid = "" Then sid = control.sid                                   00580000
   Else If sid <> control.sid Then Do                                   00590000
      Say "SID("sid") does not match SID("control.sid") from",          00600000
          "CONTROL file, run terminates abnormal"                       00610000
      Exit(12)                                                          00620000
      End                                                               00630000
   End                                                                  00640000
Select                                                                  00650000
   When sid = "IPO1" ! sid = "SY1" Then ssid = "A"                      00660019
   When sid = "IPO2" ! sid = "SY2" Then ssid = "B"                      00670019
   When sid = "IPO3" ! sid = "SY3" Then ssid = "C"                      00680019
   When sid = "IPO4" ! sid = "SY4" Then ssid = "D"                      00690019
   When sid = "IPO5" ! sid = "SY5" Then ssid = "E"                      00700019
   Otherwise                                                            00710000
      Say "SID("sid") is not an allowed System Identifier !!"           00720000
      Exit(12)                                                          00730000
   End                                                                  00740000
                                                                        00750000
x = outtrap('line.', '*')                                               00760000
"LISTC EN('SMF."sid".SMFDUMP') NONVSAM"                                 00770000
x = outtrap(off)                                                        00780000
                                                                        00790000
If RC > 0 Then Do                                                       00800000
   Say "Error during LISTC Command, RC="RC                              00810000
   'EXECIO * DISKW SYSTSPRT (STEM line. FINIS'                          00820000
   Exit(12)                                                             00830000
   End                                                                  00840000
                                                                        00850000
/*'EXECIO * DISKR LISTC (STEM line. FINIS' */                           00860000
                                                                        00870000
'EXECIO * DISKW SYSTSPRT (STEM line. FINIS'                             00880000
                                                                        00890000
Say                                                                     00900000
gdg.1 = "OPTIONS: SID("sid") AUTODATE("autodate")"                      00910000
maxdate = 0                                                             00920000
Do i = 1 to line.0 by 2                                                 00930000
   gdg.0 = gdg.0 + 1                                                    00940000
   g = gdg.0                                                            00950000
   Parse Upper Var line.i "NONVSAM -" void " " dsn .                    00960000
   RC = listdsi("'"dsn"'" NORECALL)                                     00970000
   If RC = 0 Then Do                                                    00980000
      Do c = 1 to control.0                                             00990000
         If word(control.c,1) = dsn Then Do                             01000000
            gdg.g = control.c                                           01010000
            c = control.0                                               01020000
            Say "Information available in CONTROL data set",            01030000
                "for data set "dsn                                      01040000
            End                                                         01050000
         End                                                            01060000
      If gdg.g = "" Then Do                                             01070000
         Say "Information unavailable in CONTROL data set",             01080000
             "for data set "dsn                                         01090000
         gdg.g = getkey(dsn)                                            01100000
         End                                                            01110000
      End                                                               01120000
   Else Do                                                              01130000
      If sysreason = 9 Then Do                                          01140000
         Do c = 1 to control.0                                          01150000
            If word(control.c,1) = dsn Then Do                          01160000
               gdg.g = control.c                                        01170000
               c = control.0                                            01180000
               Say "Information available in CONTROL data set,",        01190000
                   "DFSMShsm Recall bypassed for data set "dsn          01200000
               End                                                      01210000
            End                                                         01220000
         If gdg.g = "" Then Do                                          01230000
            Say "Information unavailable in CONTROL data set,",         01240000
                "DFSMShsm Recall required for data set "dsn             01250000
            gdg.g = getkey(dsn)                                         01260000
            End                                                         01270000
         End                                                            01280000
      Else Do                                                           01290000
         Say "Error during LISTDSI for "dsn" RC="RC" rs="sysreason      01300000
         Say sysmsglvl1                                                 01310000
         Say sysmsglvl2                                                 01320000
         maxcc = 12                                                     01330000
         End                                                            01340000
      End                                                               01350000
   maxdate = max(maxdate, word(gdg.g,9))                                01360000
   End                                                                  01370000
                                                                        01380000
'EXECIO * DISKW CONTROL (STEM gdg. FINIS'                               01390000
                                                                        01400000
If abbrev("AUTOMATIC", date) Then Do                                    01410000
   If autodate = "" Then Do                                             01420000
      date = maxdate                                                    01430000
      sdate = date                                                      01440000
      edate = sdate                                                     01450000
/*    date = maxdate                                                    01460000
      Parse Var date yyyy 5 ddd                                         01470000
      x = outtrap('yyyyddd.', '*')                                      01480000
      d = yyyy"."ddd                                                    01490000
      "%SYSXVAR &SYSXJDATE(&SYSXDAY(&SYSXDAYS(&SYSXSDATE("d"))))"       01500000
      x = outtrap('off')                                                01510000
      If RC = 0 Then Do                                                 01520000
         date = substr(yyyyddd.1,1,4)substr(yyyyddd.1,6)                01530000
         sdate = date                                                   01540000
         edate = sdate                                                  01550000
         End                                                            01560000
      Else Do i = 1 to yyyyddd.0                                        01570000
         Say yyyyddd.i                                                  01580000
         Exit(12)                                                       01590000
         End */                                                         01600000
      End                                                               01610000
   Else Do                                                              01620000
      If sysdsn("SMF."sid".SMFDUMP.D"autodate) = 0 Then Do              01630000
/*       date = xdate('J',xdate('B',autodate,'J')+2,'B')  5.1.2001 */   01640011
         date = xdate('J',xdate('B',autodate,'J')+1,'B')                01641011
         sdate = date                                                   01650000
         edate = sdate                                                  01660000
/*       Parse Var autodate yyyy 5 ddd                                  01670000
         x = outtrap('yyyyddd.', '*')                                   01680000
         d = yyyy"."ddd                                                 01690000
    "%SYSXVAR &SYSXJDATE(&SYSXDAY(&EVAL(&SYSXDAYS(&SYSXSDATE("d"))+2))" 01700000
         x = outtrap('off')                                             01710000
         If RC = 0 Then Do                                              01720000
            date = substr(yyyyddd.1,1,4)substr(yyyyddd.1,6)             01730000
            sdate = date                                                01740000
            edate = sdate                                               01750000
            End                                                         01760000
         Else Do i = 1 to yyyyddd.0                                     01770000
            Say yyyyddd.i                                               01780000
            Exit(12)                                                    01790000
            End*/                                                       01800000
         If date = maxdate Then Do                                      01810000
            Call SMFHeaders                                             01820000
            Say "Automatic date selection is invalid,",                 01830000
                "SMFDUMP for date("date") not yet completed !!"         01840000
            'EXECIO * DISKW CONTROL (STEM gdg. FINIS'                   01850000
            Exit(8)                                                     01860000
            End                                                         01870000
         End                                                            01880000
      Else Do                                                           01890000
         date = autodate                                                01900000
         sdate = date                                                   01910000
         edate = date                                                   01920000
         End                                                            01930000
      End                                                               01940000
   Say                                                                  01950000
   Say "Automatic date selection done, set to date("date")"             01960000
   autodate = date                                                      01970000
   End                                                                  01980000
                                                                        01990000
Parse Value sdate                with yyyy 5 ddd                        02000000
Parse Value xdate('S',sdate,'J') with yyyy 5 mm 7 dd                    02010000
Parse Value xdate('N',sdate,'J') with . mmm .                           02020000
                                                                        02030000
/*                                                                      02040000
Parse Var sdate yyyy 5 ddd                                              02050000
x = outtrap('yyyymmdd.', '*')                                           02060000
"%SYSXVAR &SYSXSDATE("YYYY"."DDD")"                                     02070000
x = outtrap('off')                                                      02080000
If RC = 0 Then Do                                                       02090000
   Parse Var yyyymmdd.1 yyyy "/" mm "/" dd                              02100000
   month = "JAN FEB MAR APR MAY JUN JUL AUG SEP OCT NOV DEC"            02110000
   mmm = word(month,mm)                                                 02120000
   End                                                                  02130000
Else Do i = 1 to yyyymmdd.0                                             02140000
   Say yyyymmdd.i                                                       02150000
   Exit(12)                                                             02160000
   End */                                                               02170000
                                                                        02180000
Say                                                                     02190000
Call SMFHeaders                                                         02200000
Do i = 2 to gdg.0                                                       02210000
   Parse Var gdg.i dsn . smf2dte smf2tme,                               02220000
                         smf3dte smf3tme,                               02230000
                         smfxdte smfxtme,                               02240000
                         smfydte smfytme                                02250000
   If (smfxdte <= sdate ! smfxdte <= edate) & ,                         02260000
      (smfydte >= sdate ! smfydte >= edate) Then Do                     02270000
      concat.0 = concat.0 + 1                                           02280000
      c = concat.0                                                      02290000
      concat.c = dsn smfxdte""smfxtme smfydte""smfytme                  02300000
      End                                                               02310000
   End                                                                  02320000
                                                                        02330000
If concat.0 > 0 Then Do                                                 02340000
   Call sort                                                            02350000
                                                                        02360000
                                                                        02370000
   ddname = "DUMPIN  "                                                  02380000
   range = "1900001000000"                                              02390000
   dumpin.0 = 0                                                         02400000
   logsmf.0 = 0                                                         02401000
   Say                                                                  02410000
   Say "Data Sets concatenated for SMF date("sdate","edate"):"          02420000
   Do i = 1 to concat.0                                                 02430000
      Say concat.i                                                      02440000
      If word(concat.i,2) >= range Then Do                              02450000
         j = dumpin.0 + 1                                               02460000
         dumpin.j = "//"ddname" DD DSN="word(concat.i,1)",DISP=SHR"     02470000
         stepname = right(word(concat.i,1),8)                           02470101
         logsmf.j = "//"stepname" EXEC LDMLOG,DRLLOG="word(concat.i,1)  02471001
         j = j + 1                                                      02480000
         dumpin.j = "//*           SMF DATA RANGE=("word(concat.i,2),   02490000
                                               " :" word(concat.i,3)")" 02500000
         logsmf.j = "//*"                                               02501000
         dumpin.0 = j                                                   02510000
         logsmf.0 = j                                                   02511000
         ddname = "        "                                            02520000
         range = word(concat.i,2)                                       02530000
         End                                                            02540000
      Else Do                                                           02550000
         Say "SMF Date/time overlaps !!!!"                              02560000
         maxcc = 12                                                     02570000
         End                                                            02580000
      End                                                               02590000
                                                                        02600000
   Say                                                                  02610000
   If maxcc < 8 Then Do                                                 02620000
                                                                        02630000
      If Var.0 > 0 Then Do                                              02640000
         Say "User defined Variable available for GENJCL:"              02650000
         Do v = 1 to Var.0                                              02660000
            Say "  "Var.v" = '"Value.v"'"                               02670000
            End                                                         02680000
         End                                                            02690000
                                                                        02700000
      Say                                                               02710000
      Say "GENJCL started:"                                             02720000
                                                                        02730000
      'EXECIO * DISKR JCLIN (STEM jcl. FINIS'                           02740000
      Do j = 1 to jcl.0                                                 02750000
         jcl.j = left(jcl.j,72)                                         02760000
         Do While pos("%",jcl.j) > 0                                    02770000
            b = pos("%",jcl.j)                                          02780000
            e = verify(substr(jcl.j,b+1),"., =()%&","M")                02790000
            jcl1 = substr(jcl.j,1,b-1)                                  02800000
            jcl2 = substr(jcl.j,b+e)                                    02810000
            if left(jcl2,1) = '.' then jcl2 = substr(jcl2,2)            02811002
            Var = substr(jcl.j,b+1,e-1)                                 02820000
            Select                                                      02830000
               When Var = "DATE" Then Nop                               02840000
               When Var = "YYYY" Then Nop                               02850000
               When Var = "DDD" Then Nop                                02860000
               When Var = "MMM" Then Nop                                02870000
               When Var = "DD" Then Nop                                 02880000
               When Var = "MM" Then Nop                                 02890000
               When Var = "SID" Then Nop                                02900000
               When Var = "SSID" Then Nop                               02910000
               When Var = "EDATE" Then Nop                              02920000
               When Var = "SDATE" Then Nop                              02930000
               Otherwise Do                                             02940000
                  badvar = "Y"                                          02950000
                  Do v = 1 to Var.0                                     02960000
                     If Var = Var.v Then Do                             02970000
                        Interpret 'Var = "Value.'v'"'                   02980000
                        v = Var.0                                       02990000
                        badvar = "N"                                    03000000
                        End                                             03010000
                     End                                                03020000
                  If badvar = "Y" Then Do                               03030000
                  /* Say jcl.j */                                       03040000
                     Say "--  Undefined Variable %"Var "in skeleton JCL"03050000
                     iterate j                                          03060000
                  /* delstack                                           03070000
                     Exit(8) */                                         03080000
                     End                                                03090000
                  End                                                   03100000
               End                                                      03110000
            Interpret 'jcl.j = jcl1""'Var'""jcl2'                       03120000
            End                                                         03130000
         Say jcl.j                                                      03140000
         End                                                            03150000
                                                                        03160000
      genjcl. =                                                         03170000
      genjcl.0 = 0                                                      03180000
      gj = 0                                                            03181000
                                                                        03182000
      Do j = 1 To jcl.0                                                 03183000
         Select                                                         03183100
            When left(jcl.j,9) = "//*DUMPIN" Then Do                    03183200
               Do d = 1 To dumpin.0                                     03184100
                  gj = gj + 1                                           03184200
                  genjcl.gj = dumpin.d                                  03184300
                  Say genjcl.gj                                         03184400
                  End                                                   03184500
               End                                                      03184600
            When left(jcl.j,9) = "//*LOGSMF" Then Do                    03184700
               Do d = 1 To logsmf.0                                     03184800
                  gj = gj + 1                                           03184900
                  genjcl.gj = logsmf.d                                  03185000
                  Say genjcl.gj                                         03185100
                  End                                                   03185200
               End                                                      03185300
            Otherwise Do                                                03185400
               gj = gj + 1                                              03185500
               genjcl.gj =jcl.j                                         03185600
               Say genjcl.gj                                            03185700
               End                                                      03185800
            End                                                         03185900
         End                                                            03186000
      genjcl.0 = gj                                                     03240000
                                                                        03250000
/*    j = jcl.0 + 1                                                     03260000
      k = j + queued()                                                  03270000
      Do i = j to k                                                     03280000
         Pull jcl.i                                                     03290000
         Say jcl.i                                                      03300000
         End */                                                         03310000
                                                                        03320000
      Say "GENJCL completed, RC="maxcc                                  03330000
      'EXECIO * DISKW INTRDR (STEM genjcl. FINIS'                       03340000
                                                                        03350000
      gdg.1 = "OPTIONS: SID("sid") AUTODATE("autodate")"                03360000
      'EXECIO * DISKW CONTROL (STEM gdg. FINIS'                         03370000
                                                                        03380000
      End                                                               03390000
   Else Do                                                              03400000
      Say "GENJCL terminated, RC="maxcc                                 03410000
      End                                                               03420000
   End                                                                  03430000
                                                                        03440000
Else Do                                                                 03450000
   maxcc = 8                                                            03460000
   Say "GENJCL bypassed, no SMF data found in range, RC="maxcc          03470000
   End                                                                  03480000
                                                                        03490000
delstack                                                                03500000
Exit(maxcc)                                                             03510000
                                                                        03520000
                                                                        03530000
getkey: Procedure Expose maxcc                                          03540000
   Arg dsn                                                              03550000
                                                                        03560000
   gdg =                                                                03570000
                                                                        03580000
   x = outtrap('line.', 4)                                              03590000
   "PRINT IDS('"dsn"') COUNT(2) HEX"                                    03600000
   x = outtrap('off')                                                   03610000
                                                                        03620000
   If RC=0 Then Do                                                      03630000
   /* record = space(subword(line.2, 2, 8),                             03640000
                     subword(line.3, 2, 2),0) */                        03650000
      record = space(line.2, 0)                                         03660000
      Parse Var record smf2flg +2,                                      03670000
                       smf2rty +2,                                      03680000
                       smf2tme +8,                                      03690000
                       smf2dte +7 void +1,                              03700000
                       smf2sid +8,                                      03710000
                       smf3tme +8,                                      03720000
                       smf3dte +7 void +1,                              03730000
                       smfxtme +8,                                      03740000
                       smfxdte +7 void +1,                              03750000
                       smfytme +8,                                      03760000
                       smfydte +7 void +1                               03770000
                                                                        03780000
      If smf2rty = "02" Then Do                                         03790000
         if length(record) >< 38*2 then Do                              03800000
            Say "**** gdg   SMF record typ 2 has no local extension !!!"03810000
            Say "            ",                                         03820000
                "building date/time info from next record !"            03830000
            record = space(line.4, 0)                                   03840000
            Parse Var record smf2flg +2,                                03850000
                             smf2rty +2,                                03860000
                             smf3tme +8,                                03870000
                             smf3dte +7 .                               03880000
            smfxtme = smf3tme                                           03890000
            smfxdte = smf3dte                                           03900000
            smfytme = smf3tme                                           03910000
            smfydte = smf3dte                                           03920000
            End                                                         03930000
         smf2sid = x2c(smf2sid)                                         03940000
         smf2tme = hsec2hh(smf2tme)                                     03950000
         smf2dte = cyy2yyyy(smf2dte)                                    03960000
         smf3tme = hsec2hh(smf3tme)                                     03970000
         smf3dte = cyy2yyyy(smf3dte)                                    03980000
         smfxtme = hsec2hh(smfxtme)                                     03990000
         smfxdte = cyy2yyyy(smfxdte)                                    04000000
         smfytme = hsec2hh(smfytme)                                     04010000
         smfydte = cyy2yyyy(smfydte)                                    04020000
         gdg = dsn smf2sid smf2dte smf2tme ,                            04030000
                           smf3dte smf3tme ,                            04040000
                           smfxdte smfxtme ,                            04050000
                           smfydte smfytme                              04060000
         End                                                            04070000
                                                                        04080000
      Else Do                                                           04090000
         Say "**** gdg   No SMF record typ 2 found !!!"                 04100000
         Exit(12)                                                       04110000
         End                                                            04120000
      End                                                               04130000
   Else Do                                                              04140000
      Say "Error during IDCAMS Print, RC="RC                            04150000
      'EXECIO * DISKW SYSTSPRT (STEM line. FINIS'                       04160000
      "GQSCAN ENQ(MIN("dsn"))"                                          04161003
      Exit(12)                                                          04170000
      End                                                               04180000
   Return(gdg)                                                          04190000
                                                                        04200000
SMFHeaders: Procedure Expose gdg.                                       04210000
                                                                        04220000
   Do i = 2 to gdg.0                                                    04230000
      Parse Var gdg.i dsn . smf2dte smf2tme,                            04240000
                            smf3dte smf3tme,                            04250000
                            smfxdte smfxtme,                            04260000
                            smfydte smfytme                             04270000
      Say dsn ,                                                         04280000
          "    Dumped from:" smf2dte smf2tme,                           04290000
          "    SMF Data from:" smfxdte smfxtme                          04300000
      Say copies(" ",length(dsn)) ,                                     04310000
          "             to:" smf3dte smf3tme,                           04320000
          "               to:" smfydte smfytme                          04330000
                                                                        04340000
      End                                                               04350000
   Return                                                               04360000
                                                                        04370000
sysdsn: Procedure                                                       04380000
   Arg dsn                                                              04390000
   x = outtrap('line.', '*')                                            04400000
   "LISTC EN('"dsn"')"                                                  04410000
   x = outtrap(off)                                                     04420000
   Return RC                                                            04430000
                                                                        04440000
hsec2hh: Procedure                                                      04450000
   Arg hsecs                                                            04460000
   hsecs=x2d(hsecs)                                                     04470000
   secs=trunc(hsecs/100)                                                04480000
   mins=trunc(secs/60)                                                  04490000
   hours=trunc(mins/60)                                                 04500000
   ss=right(secs-mins*60,2,"0")                                         04510000
   mm=right(mins-hours*60,2,"0")                                        04520000
   hh=right(hours,2,"0")                                                04530000
   hhmmss = hh""mm""ss                                                  04540000
   Return hhmmss                                                        04550000
                                                                        04560000
cyy2yyyy: Procedure                                                     04570000
   Arg ccyyddd                                                          04580000
   yyyy=1900+left(ccyyddd,4)                                            04590000
   ddd=right(ccyyddd,3)                                                 04600000
   yyyyddd=yyyy""ddd                                                    04610000
   Return yyyyddd                                                       04620000
                                                                        04630000
sort: Procedure Expose concat.                                          04640000
   If concat.0 < 2 Then Return                                          04650000
   Do c = 1 to concat.0                                                 04660000
                                                                        04670000
/*    aa =                                                              04680000
      Do i = 1 to concat.0                                              04690000
         aa = aa" "subword(concat.i,2,1)                                04700000
         End                                                            04710000
      Say aa   */                                                       04720000
                                                                        04730000
      min.0 = c                                                         04740000
      min.1 = subword(concat.c,2,1)                                     04750000
      min.2 = concat.c                                                  04760000
                                                                        04770000
      Do i = c+1 to concat.0 Until c+1 = concat.0                       04780000
         If subword(concat.i,2,1) << min.1 Then Do                      04790000
            min.0 = i                                                   04800000
            min.1 = subword(concat.i,2,1)                               04810000
            min.2 = concat.i                                            04820000
            End                                                         04830000
         End                                                            04840000
                                                                        04850000
      /* swap current With lowest */                                    04860000
      If min.0 > c Then Do                                              04870000
         concat = concat.c                                              04880000
         concat.c = min.2                                               04890000
         i = min.0                                                      04900000
         concat.i = concat                                              04910000
         End                                                            04920000
      End                                                               04930000
                                                                        04940000
   Return                                                               04950000
