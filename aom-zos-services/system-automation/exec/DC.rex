/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00040000
                                                                        00050000
                                                                        00060000
*/                                                                      00070000
                                                                        00080000
/*%INCLUDE AO$EXC */                                                    00090000
/*%INCLUDE AO$TRACE */                                                  00100000
                                                                        00120000
  Parse Arg PC +1 APPL (PC) DATA                                        00152000
/*                                                                */    00153000
/* The Data received contains padding characters                  */    00154000
/* We neet to get them back to real data                          */    00155000
/*                                                                */    00156000
Realdata = translate(DATA," '",'-"')                                    00157000
ECHOdata = "Data received:"!!Realdata                                   00158000
                                                                        00159000
/*                                                                */    00159100
/* Send Receipt to application listener                           */    00159200
/*                                                                */    00159300
USRDATA = ECHODATA                                                      00159400
RC = SENDDATA()                                                         00159500
                                                                        00159600
/*                                                                */    00159700
/* Execute the command received                                   */    00159800
/*                                                                */    00159900
                                                                        00160000
/*                                                                */    00161000
/* EXEC XYZ ',testing,the,communication'                          */    00162000
/*                                                                */    00163000
                                                                        00164000
Parse Var realdata type parm1 parm2                                     00165000
                                                                        00165100
If type = 'EXEC' Then Do                                                00166000
   Interpret "RC = "parm1"("parm2")"                                    00168000
   Response = "Comm response:"!!RC                                      00169000
/*                                                                */    00169100
/* Send response from the EXEC                                    */    00169200
/*                                                                */    00169300
   USRDATA = RESPONSE                                                   00169400
   RC = SENDDATA()                                                      00169500
   Exit                                                                 00169600
   End                                                                  00169700
                                                                        00169800
/*                                                                */    00169900
/* OPER 'command With its parms'                                  */    00170000
/* TYPE PARM1                                                     */    00171000
/*      assume option RESP on the oper command                    */    00172000
/*                                                                */    00173000
                                                                        00174000
If type = 'OPER' Then Do                                                00175000
   Parse Var realdata type parm                                         00176000
   "OPER "PARM "RESP"                                                   00177000
                                                                        00178000
   RC = GLBVGET("Line#")                                                00179000
                                                                        00179100
   Do Index = 1 TO Line#                                                00179200
      CurrentLine = "Line"Index                                         00179300
      RC = GLBVGET(CurrentLine)                                         00179400
      USRDATA = value(CurrentLine)                                      00179500
      RC = SENDDATA()                                                   00179600
      End                                                               00179700
                                                                        00179800
   USRDATA = "EOD"                                                      00179900
   RC = SENDDATA()                                                      00180000
   Exit                                                                 00181000
   End                                                                  00182000
                                                                        00183000
/*                                                                */    00184000
/* Other OG/MVS commands such as LINK DISPLAY, WTO, etc.          */    00185000
/*                                                                */    00186000
RC = SYSVGET("AOSUBSYS")                                                00187000
                                                                        00188000
"OPER '"AOSUBSYS REALDATA"' RESP"                                       00189000
                                                                        00189100
RC = GLBVGET("Line#")                                                   00189200
                                                                        00189300
Do Index = 1 TO Line#                                                   00189400
   CurrentLine = "Line"Index                                            00189500
   RC = GLBVGET(CurrentLine)                                            00189600
/*                                                                */    00189700
/* Send response from the EXEC                                    */    00189800
/*                                                                */    00189900
   USRDATA = value(CurrentLine)                                         00190000
   RC = SENDDATA()                                                      00191000
   End                                                                  00192000
                                                                        00193000
USRDATA = "EOD"                                                         00194000
RC = SENDDATA()                                                         00195000
                                                                        00196000
Exit                                                                    00197000
                                                                        00197100
/*                                                                */    00198000
/* Send Data to the Receiver appl                                 */    00199000
/*                                                                */    00199100
SENDDATA:                                                               00199200
                                                                        00199300
   RC = COMSDRCV( appl, USRDATA, "DATARPLY" )                           00199400
   If RC <> 0 Then Say "Error encountered in COMSDRCV, RC = " RC        00199500
   Return RC                                                            00199700
                                                                        00200000
                                                                        06130000
/*%INCLUDE AO$ERROR */                                                  06140000
                                                                        06150000
