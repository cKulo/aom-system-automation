/* Rexx */                                                              00001001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002001
/*%Copyright All Rights Reserved.  */                                   00003001
/*                                                                      00004001
                                                                        00005001
   ZBETWEEN                                                             00006001
                                                                        00007001
   Tests if current time is in a specified time range.                  00008001
                                                                        00009001
   Input:                                                               00009101
     arg1: Current time                                                 00009201
     arg2: Start time                                                   00009301
     arg3: End time                                                     00009401
                                                                        00009501
   Output:                                                              00010201
                                                                        00010401
     RC    0  Current time is not between start and end time            00010501
           1  Current time is between start and end time                00010601
                                                                        00011101
*/                                                                      00011201
                                                                        00011301
/*%INCLUDE AO$TRACE */                                                  00011501
                                                                        00011601
Parse Arg CurrentTime, StartTime, EndTime                               00011701
                                                                        00011801
/* Current Time is after Start Time and Current Time is before          00012001
   midnight and End Time is after midnight */                           00020001
If StartTime <= CurrentTime &,                                          00030001
   EndTime < StartTime &,                                               00040001
   EndTime < CurrentTime Then Between = 1                               00050001
Else Do                                                                 00061001
   /* Current Time is between Start Time and End Time                   00070001
      and End Time is after midnight */                                 00080001
   If StartTime <= CurrentTime &,                                       00090001
      EndTime > StartTime &,                                            00100001
      EndTime > CurrentTime Then Between = 1                            00110001
   Else Do                                                              00111001
      /* Current Time is after midnight and End Time is after Current   00130001
         Time and Start Time is before midnight */                      00140001
      If StartTime >= CurrentTime &,                                    00150001
         EndTime < StartTime &,                                         00160001
         EndTime > CurrentTime Then Between = 1                         00170001
                               Else Between = 0                         00170101
      End                                                               00171001
   End                                                                  00172001
                                                                        00173001
Return Between                                                          00174001
                                                                        00180000
