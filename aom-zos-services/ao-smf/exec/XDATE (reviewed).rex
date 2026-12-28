/* REXX                                                                 00010001
         XDATE(format1, date, format2)                                  00020018
                                                                        00030001
         by Christian Kulovits, 2000                                    00040001
*/                                                                      00050001
Month = 'January February March April May June',                        00060001
        'July August September October November December'               00070001
MonthShort = 'Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec'          00080002
Weekday = 'Monday Tuesday Wednesday Thursday Friday Saturday Sunday'    00090002
DayOfMonth.1 = 31                                                       00100002
DayOfMonth.2 = 28                                                       00110002
DayOfMonth.3 = 31                                                       00120002
DayOfMonth.4 = 30                                                       00130002
DayOfMonth.5 = 31                                                       00140002
DayOfMonth.6 = 30                                                       00150002
DayOfMonth.7 = 31                                                       00160002
DayOfMonth.8 = 31                                                       00170002
DayOfMonth.9 = 30                                                       00180002
DayOfMonth.10 = 31                                                      00190002
DayOfMonth.11 = 30                                                      00200002
DayOfMonth.12 = 31                                                      00210002
                                                                        00220002
day = ''                                                                00230002
dd = ''                                                                 00240002
ddd = ''                                                                00250002
dddddd = ''                                                             00260002
mm = ''                                                                 00270002
mon = ''                                                                00280002
yy = ''                                                                 00290002
yyyy = ''                                                               00300002
                                                                        00310002
Parse arg format1, date, format2, traceopt, .                           00320018
                                                                        00330008
upper format1                                                           00340018
upper format2                                                           00350018
                                                                        00360005
if traceopt >< '' then ot = trace(traceopt)                             00370008
                                                                        00380008
signal on syntax name xdate                                             00390019
return Date(format1, date, format2)                                     00400018
xdate:                                                                  00410018
                                                                        00420018
If format1 >< '' then do                                                00430018
   format1 = left(format1,1)                                            00440018
   If verify(format1,'BCDEJMNOSUWHLA') > 0 then do                      00450018
      Say 'XDATE: Invalid output format'                                00460018
      Exit                                                              00470018
      End                                                               00480018
   End                                                                  00490018
Else format1 = 'N'                                                      00500018
                                                                        00510018
If date = '' then do                                                    00520018
   format2 = format1                                                    00530018
   Select                                                               00540018
      When format1 = 'E' then do                                        00550018
         date = substr(date('E'),1,6) !! left(date('S'),4)              00560018
         End                                                            00570018
      When format1 = 'J' then do                                        00580018
         date = left(date('S'),4) !! substr(date('J'),3)                00590018
         End                                                            00600018
      When format1 = 'O' then do                                        00610018
         date = left(date('S'),4) !! substr(date('O'),3)                00620018
         End                                                            00630018
      When format1 = 'U' then do                                        00640018
         date = substr(date('U'),1,6) !! left(date('S'),4)              00650018
         End                                                            00660018
      /* When format1 = 'H' then do                                     00670020
         date = date('S')                                               00680020
         format2 = format1                                              00690020
         End  */                                                        00700020
      When format1 = 'H',                                               00710018
         ! format1 = 'L',                                               00720018
         ! format1 = 'A' then do                                        00730018
         date = date('S')                                               00740018
         format2 = 'S'                                                  00750018
         End                                                            00760018
      Otherwise                                                         00770018
      date = date(format1)                                              00780018
      End                                                               00790018
   End                                                                  00800018
If format2 >< '' then do                                                00810018
   format2 = left(format2,1)                                            00820018
   If verify(format2,'BCDEJMNOSUW') > 0 then do                         00830018
      Say 'XDATE: Invalid input format'                                 00840018
      Exit                                                              00850018
      End                                                               00860018
   End                                                                  00870018
Else do                                                                 00880018
   format2 = 'N'                                                        00890020                                   00890018
   End                                                                  00900018
                                                                        00910018
/* Validate input format and date */                                    00920018
                                                                        00930005
If format2 = format1 then do                                            00940018
   result = date                                                        00950005
   End                                                                  00960005
Else do                                                                 00970005
                                                                        00980005
   If format2 = 'W' then do                                             00990018
      /* 'Friday' */                                                    01000005
      w = wordpos(translate(date), translate(Weekday)) - 1              01010011
      date = trunc(date('B')/7)*7+w                                     01020005
      if format1 = 'B' then date = date - 1                             01030018
      format2 = 'B'                                                     01040018
      End                                                               01050005
                                                                        01060005
   If format2 = 'C' then do                                             01070018
      /* '33675' */                                                     01080005
      yyyy = left(date('S'),4)                                          01090005
      cy = trunc(yyyy/100)*100                                          01100005
      If cy > 0 then cy = cy - 1                                        01110005
      d1 = cy * 365                                                     01120005
      d2 = trunc(cy / 4)                                                01130005
      d3 = trunc(cy / 100)                                              01140005
      d4 = trunc(cy / 400)                                              01150005
      date = date + d1 + d2 - d3 + d4 + 1                               01160005
      format2 = 'B'                                                     01170018
      End                                                               01180005
                                                                        01190005
   If format2 = 'B' then do                                             01200018
      /* '727269' */                                                    01210005
      dddddd = date + 1                                                 01220009
      l1 = 365 * 4 + 1                                                  01230005
      l2 = trunc(dddddd / l1) * 4                                       01240005
      l5 = trunc(l2 / 100)                                              01250009
      l6 = trunc(l2 / 400)                                              01260009
      l7 = dddddd +l5 - l6                                              01270011
      l2 = trunc(l7 / l1) * 4                                           01280011
      l3 = trunc((l7 // l1) / 365)                                      01290011
      l4 = (l7 // l1) // 365                                            01300011
      If l4 = 0 then do                                                 01310009
         l3 = l3 - 1                                                    01320009
         l4 = 365                                                       01330009
         End                                                            01340005
      ddd = l4                                                          01350009
      yyyy = l2 + l3 + 1                                                01360009
      End                                                               01370005
                                                                        01380002
   If format2 = 'D' then do                                             01390018
      /* '73' */                                                        01400010
      yyyy = left(date('S'),4)                                          01410010
      ddd = date                                                        01420010
      End                                                               01430010
                                                                        01440010
   If format2 = 'E' then do                                             01450018
      /* '13/03/1992' */                                                01460010
      Parse upper var date dd '/' mm '/' yyyy                           01470010
      End                                                               01480005
                                                                        01490002
   If format2 = 'J' then do                                             01500018
      /* '1992073' */                                                   01510010
      Parse upper var date 1 yyyy 5 ddd                                 01520010
      End                                                               01530010
                                                                        01540010
   If format2 = 'M' then do                                             01550018
      /* 'March' */                                                     01560010
      date = '1' left(date,3) left(date('S'),4)                         01570010
      format2 = 'N'                                                     01580018
      End                                                               01590010
                                                                        01600010
   If format2 = 'N' then do                                             01610018
      /* '13 Mar 1992' */                                               01620010
      Parse upper var date dd mon yyyy                                  01630010
      mm = wordpos(mon, translate(MonthShort))                          01640010
      End                                                               01650010
                                                                        01660002
   If format2 = 'O' then do                                             01670018
      /* '1992/03/13' */                                                01680010
      Parse upper var date yyyy '/' mm '/' dd                           01690010
      End                                                               01700010
                                                                        01710010
   If format2 = 'S' then do                                             01720018
      /* '19920313' */                                                  01730010
      Parse upper var date 1 yyyy 5 mm 7 dd                             01740010
      End                                                               01750010
                                                                        01760008
   If format2 = 'U' then do                                             01770018
      /* '03/13/1992' */                                                01780010
      Parse upper var date mm '/' dd '/' yyyy                           01790010
      End                                                               01800010
                                                                        01810010
                                                                        01820010
   If trunc(yyyy // 4) = 0 then do                                      01830005
      If trunc(yyyy // 100) = 0 then do                                 01840005
         If trunc(yyyy // 400) = 0 then DayOfMonth.2 = 29               01850005
         End                                                            01860005
      Else DayOfMonth.2 = 29                                            01870005
      End                                                               01880005
                                                                        01890002
   If dd = '' then do                                                   01900005
      dd = ddd                                                          01910002
      Do mm = 1 to 12                                                   01920002
         If dd <= DayOfMonth.mm then leave                              01930005
         dd = dd - DayOfMonth.mm                                        01940002
         End                                                            01950005
      End                                                               01960005
                                                                        01970002
   If ddd = '' then do                                                  01980005
      ddd = dd                                                          01990002
      Do i = 1 to 12                                                    02000007
         if mm = i then leave                                           02010007
         ddd = ddd + DayOfMonth.i                                       02020002
         End                                                            02030005
      End                                                               02040005
                                                                        02050002
   If dddddd = '' then do                                               02060005
      cy = yyyy - 1                                                     02070002
      d1 = cy * 365                                                     02080002
      d2 = trunc(cy / 4)                                                02090002
      d3 = trunc(cy / 100)                                              02100002
      d4 = trunc(cy / 400)                                              02110002
      dddddd = d1 + d2 - d3 + d4 + ddd - 1                              02120002
      End                                                               02130005
                                                                        02140002
   yyyy = right(yyyy,4,'0')                                             02150003
   yy = right(yyyy,2,'0')                                               02160003
   mm = right(mm,2,'0')                                                 02170003
   dd = right(dd,2,'0')                                                 02180003
                                                                        02190002
   Select                                                               02200005
      When format1 = 'B' then do                                        02210018
         result = dddddd                                                02220002
         End                                                            02230005
                                                                        02240002
      When format1 = 'C' then do                                        02250018
         cy = trunc(yyyy/100)*100                                       02260003
         If cy > 0 then cy = cy - 1                                     02270005
         d1 = cy * 365                                                  02280003
         d2 = trunc(cy / 4)                                             02290003
         d3 = trunc(cy / 100)                                           02300003
         d4 = trunc(cy / 400)                                           02310003
         ddddd = dddddd - d1 - d2 + d3 - d4 + 1                         02320003
         result = ddddd                                                 02330003
         End                                                            02340005
                                                                        02350002
      When format1 = 'D' then do                                        02360018
         result = ddd                                                   02370002
         End                                                            02380005
                                                                        02390002
      When format1 = 'E' then do                                        02400018
         result = dd!!'/'!!mm!!'/'!!yyyy                                02410002
         End                                                            02420005
                                                                        02430002
      When format1 = 'J' then do                                        02440018
         result = yyyy !! right(ddd,3,'0')                              02450003
         End                                                            02460005
                                                                        02470002
      When format1 = 'M' then do              /* MMMM */                02480018
         result = word(Month,mm)                                        02490002
         End                                                            02500005
                                                                        02510002
      When format1 = 'N' then do                                        02520018
         result = dd left(word(Month,mm),3) yyyy                        02530002
         End                                                            02540005
                                                                        02550002
      When format1 = 'O' then do                                        02560018
         result = yyyy!!'/'!!mm!!'/'!!dd                                02570002
         End                                                            02580005
                                                                        02590002
      When format1 = 'S' then do              /* YYYYMMDD */            02600018
         result = yyyy!!mm!!dd                                          02610002
         End                                                            02620005
                                                                        02630002
      When format1 = 'U' then do                                        02640018
         result = mm!!'/'!!dd!!'/'!!yyyy                                02650002
         End                                                            02660005
                                                                        02670002
      When format1 = 'W' then do                                        02680018
         result = word(Weekday,trunc(dddddd//7)+1)                      02690002
         End                                                            02700005
                                                                        02710002
      When format1 = 'H' then do                                        02720018
         l1 = yyyy//19                                                  02730012
         l2 = trunc(yyyy/100)                                           02740012
         l3 = yyyy//100                                                 02750012
         l4 = trunc(l2/4)                                               02760012
         l5 = l2 - (l4 * 4)                                             02770012
         l6 = trunc((l2+8)/25)                                          02780012
         l7 = trunc((l2-l6+1)/3)                                        02790012
         l8 = 19*l1+l2-l4-l7+15                                         02800012
         l8 = l8-trunc(l8/30)*30                                        02810012
         l9 = trunc(l3/4)                                               02820012
         l10 = (l3-l9*4)                                                02830012
         l11 = (32+2*l5+2*l9-l8-l10)                                    02840012
         l11 = (l11-trunc(l11/7)*7)                                     02850012
         l12 = trunc((l1+11*l8+22*l11)/451)                             02860012
         l13 = l8+l11-7*l12+21                                          02870012
         dd = right((l13-trunc(l13/31)*31)+1,2,'0')                     02880014
         mm = right(trunc(l13/31)+3,2,'0')                              02890014
         result = yyyy !! mm !! dd                                      02900012
         End                                                            02910012
                                                                        02920015
      When format1 = 'L' then do                                        02930018
         if DayOfMonth.2 = 29 then result = 'Y'                         02940015
                              Else result = 'N'                         02950015
         End                                                            02960015
                                                                        02970012
      When format1 = 'A' then do                                        02980018
         mm = strip(mm,'L','0')                                         02990016
         result = DayOfMonth.mm                                         03000015
         End                                                            03010015
                                                                        03020015
      Otherwise                                                         03030015
      End                                                               03040015
                                                                        03050015
   End                                                                  03060015
                                                                        03070015
Return result                                                           03080005
                                                                        03090001
