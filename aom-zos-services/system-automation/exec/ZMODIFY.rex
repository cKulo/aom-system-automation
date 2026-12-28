/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*%Copyright Version 01.2  2007.06.25   18:10:58.056667 */              00021101
/*                                                                      00021200
                                                                        00021300
   ZMODIFY:                                                             00021400
                                                                        00021500
   Issue Modify Command                                                 00021600
                                                                        00021900
   Input:                                                               00022000
     arg1: Jobname(.identifier)                                         00022100
     arg2: Command                                                      00022200
     arg3: count                                                        00022300
     arg4: waittime                                                     00022400
                                                                        00022500
   Output:                                                              00022600
     none                                                               00022700
*/                                                                      00022800
                                                                        00022900
/*%INCLUDE AO$EXC */                                                    00023000
/*%INCLUDE AO$TRACE */                                                  00023100
                                                                        00023200
If arg(1, 'Exists') Then Do                                             00023300
   Parse Value arg(1) with Jobname '.' Identifier                       00023400
   Select                                                               00023500
      When Jobname = '*' Then Do                                        00023600
         If arg(2, 'Omitted') Then Signal HandleException               00023700
         End                                                            00023800
      Otherwise                                                         00023900
      End                                                               00024000
   End                                                                  00024100
Else Signal HandleException                                             00024200
                                                                        00024300
If arg(3, 'Exists') Then count = arg(3)                                 00024400
                    Else count = 3                                      00024500
                                                                        00026000
If arg(4, 'Exists') Then waitt = arg(4)                                 00026100
                    Else waitt = 5                                      00026200
                                                                        00026300
Do count                                                                00027001
   "WAIT WTO('IEE342I * REJECTED-TASK BUSY')",                          00027101
        "AFTER('OPER ''F "jobstep(jobname)","arg(2)"''')",              00027301
        "SECONDS(5)"                                                    00027401
   RC = GLBVGET('AOCASE')                                               00027501
   If AOCASE = 1 Then Do                                                00027601
      "WAIT SECONDS("waitt")"                                           00027701
      Iterate                                                           00027801
      End                                                               00027901
   Leave                                                                00028001
   End                                                                  00028101
                                                                        00028201
Return                                                                  00028300
                                                                        00028400
/*%INCLUDE AO$ERROR */                                                  00028500
                                                                        00028600
