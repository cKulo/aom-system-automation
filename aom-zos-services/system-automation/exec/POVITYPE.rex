/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.11  2004.07.26   13:31:01.597303 */             00003111
/*                                                                      00004000
                                                                        00005000
   POVITYPE:                                                            00006000
                                                                        00006100
   Enter data on a POVI screen                                          00006200
                                                                        00006300
   Input:                                                               00006400
    arg1      contains                                                  00006500
              'ROW' nn 'COL' nnn                                        00006611
              'FIELD#' nnn                                              00006700
              'HOME'                                                    00006800
              'HERE'                                                    00006900
              'CURSOR' (alias for 'HERE')                               00007000
              (When arg1 is null, the response block is updated)        00007108
    arg2      contains the data                                         00007200
               'VAR' povivar                                            00007311
               data                                                     00007400
    arg3      contains a valid stack_option                             00007500
                                                                        00007600
   row 1 is the top row, col 1 is the leftmost col                      00007700
                                                                        00007800
*/                                                                      00007900
                                                                        00008000
/*%INCLUDE AO$TRACE */                                                  00008100
/*%INCLUDE AO$PARSE */                                                  00008203
                                                                        00009000
                                                                        00010000
Parse Arg Keyword, Data, Option                                         00190011
                                                                        00200003
StackOption = word(zstack(Src.Mode, Option),1)                          00210011
                                                                        00220000
Call 'SYSVGET'('AOPOVITG')                                              00221008
                                                                        00221100
Keyword1 = word(Keyword,1)                                              00330008
Upper Keyword1                                                          00340008
                                                                        00350000
Select;                                                                 00360008
   When Keyword1 = 'ROW'    Then Call TypeRow                           00370011
   When substr(Keyword1,1,6) = 'FIELD#' Then Call TypeField             00380011
   When Keyword1 = 'HOME'   Then Do                                     00390008
      Keyword  = 'FIELD# 1'                                             00400008
      Call TypeField                                                    00410011
      End                                                               00420008
   When Keyword1 = 'HERE'   Then Call TypeCursor                        00430011
   When Keyword1 = 'CURSOR' Then Call TypeCursor                        00440011
   When Keyword1 = ''       Then Nop                                    00450008
   Otherwise Do                                                         00460008
      Say 'POVITYPE: Invalid Keyword "'Keyword1'" - terminated '        00470008
      ExitRC = 8                                                        00480008
      Signal BadExit                                                    00490008
      End                                                               00500008
   End                                                                  00510008
                                                                        00520000
Call "ZRESPBUF" 0, StackOption, 'LINE'                                  00530008
                                                                        00540000
Return RESULT                                                           00550009
                                                                        00560000
/***************************************************************/       00570000
BadExit:                                                                00580008
   If StackOption = 'FUNCTION' Then Return ''                           00590008
                               Else Return ExitRC                       00600008
                                                                        00610000
TypeRow:                                                                00620011
   /* Handle input Keywords like:                      */               00630011
   /*            ROW   rr     COL   cc                 */               00640011
   /*            ROW   rr     COL   cc                 */               00650011
   /* If Keyword VAR is not specified, create a POVI   */               00660011
   /* variable called RrrCccc.                         */               00670011
                                                                        00680011
   Parse Var Keyword .  row Keyword2 col .                              00690011
   /*               ROW rr  COL      ccc         */                     00700011
                                                                        00710011
   If translate(Keyword2) <> 'COL' Then Do                              00730011
      Say 'POVITYPE: Expecting COL Keyword, found:' Keyword2            00740011
      ExitRC = 8                                                        00750011
      Signal BadExit                                                    00760011
      End                                                               00770011
                                                                        00800011
   If 0 = datatype(row,'NUM') Then Do                                   00810011
      Say 'POVITYPE: NonNumeric row number:' row                        00820011
      ExitRC = 8                                                        00830011
      Signal BadExit                                                    00840011
      End                                                               00850011
                                                                        00860011
   If 0 = datatype(col,'NUM') Then Do                                   00870011
      Say 'POVITYPE: NonNumeric col number:' col                        00880011
      ExitRC = 8                                                        00890011
      Signal BadExit                                                    00900011
      End                                                               00910011
                                                                        00920011
   If row > 27 Then mcol = 80                                           00921011
               Else mcol = 132                                          00921111
   If col > 80 Then mrow = 27                                           00922011
               Else mrow = 43                                           00922111
                                                                        00923011
   If row < 1 ! row > mrow Then Do                                      00930011
      Say 'POVITYPE: Row must be between 1 and' mrow,                   00940011
          '"'!! row !! '" is invalid'                                   00950011
      ExitRC = 8                                                        00960011
      Signal BadExit                                                    00970011
      End                                                               00980011
                                                                        00990011
   If col < 1 ! col > mcol Then Do                                      01000011
      Say 'POVITYPE: Col must be between 1 and' mcol,                   01010011
          '"'!! col !! '" is invalid'                                   01020011
      ExitRC = 8                                                        01030011
      Signal BadExit                                                    01040011
      End                                                               01050011
                                                                        01060011
   /* the \TYPE cmd uses (0,0) as origin, people use (1,1) */           01070011
   row = right(row-1,2,'0')                                             01080011
   col = right(col-1,3,'0')                                             01090011
                                                                        01100011
   VarName = SetVarName(Data, 'R' !! row !! 'C' !! col)                 01110011
   "'"AOPOVITG"õTYPE (" !! row !! col !! ")" !! VarName"'"              01261011
                                                                        01270011
   Return                                                               01280011
                                                                        01290000
                                                                        01291000
TypeField:                                                              01300011
   /* Handle input Keywords like:                    */                 01310008
   /*        FIELD# nn,   Var varname                */                 01320011
   /*        FIELD# nn,   data                       */                 01330011
   /* If Keyword VAR is not specified, create a POVI */                 01340011
   /* variable called FLDnnnnn or FLDMnnnn.          */                 01350011
                                                                        01360000
   Parse Upper Var Keyword 'FIELD#' fld .                               01370011
   /*              FIELD#  nn                                */         01380000
   /*              FIELD#nn                                  */         01390000
                                                                        01400000
   If 0 = datatype(fld,'NUM') Then Do                                   01410011
      Say 'POVITYPE: NonNumeric field number:' fld                      01420011
      ExitRC = 8                                                        01430008
      Signal BadExit                                                    01440008
      End                                                               01450008
                                                                        01451000
   If fld >= 0 Then VarName = 'FLD' !! right(fld,5,'0')                 01451111
               Else VarName = 'FLDM' !! right(fld*-1,4,'0')             01451211
   VarName = SetVarName(Data, VarName)                                  01452011
   "'"AOPOVITG"#TYPE (" !! fld !! ")" !! VarName"'"                     01581011
                                                                        01590000
   Return                                                               01600008
                                                                        01610000
                                                                        01611000
TypeCursor:                                                             01620011
   /* Handle input Keywords like:                    */                 01630011
   /*        HERE,        VAR varname                */                 01640011
   /*        HERE,        data                       */                 01650011
   /*        CURSOR can be specified instead of HERE */                 01660011
   /* If Keyword VAR is not specified, create a POVI */                 01670011
   /* variable called HERE                           */                 01680011
                                                                        01690011
   VarName = SetVarName(Data, 'HERE')                                   01731011
   "'"AOPOVITG"TYPE" VarName"'"                                         01861011
                                                                        01870011
   Return                                                               01880011
                                                                        01881011
                                                                        01882011
SetVarName: Procedure                                                   01890011
                                                                        01891011
   Parse Arg Data, VarName                                              01900011
                                                                        01901011
   If translate(word(Data,1)) = 'VAR' Then VarName = word(Data,2)       01911011
                                      Else Call POVIVPUT VarName, Data  01912011
   Return VarName                                                       01940011
                                                                        01950011
