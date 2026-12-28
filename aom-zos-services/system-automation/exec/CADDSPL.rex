/* Rexx */                                                              00010003
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020003
/*%Copyright All Rights Reserved.  */                                   00030003
/*%Copyright Version 01.4  2008.02.21   16:44:09.839423 */              00040003
/*                                                                      00050003
<help>                                                                  00060003
                                                                        00070003
   CADDSPLx                                                             00080003
                                                                        00090003
   CADDSPL is a key component of Unicenter CA-Dispatch r11.             00100003
   Its primary function is to collect user report SYSOUT and            00110003
   MSGCLASS data and store it in a VSAM data repository.                00120003
                                                                        00130003
   Available Activities                                                 00140003
                                                                        00150003
     START                                                              00160003
     STATUS                                                             00170003
     STOP                                                               00180003
                                                                        00190003
   Available Operator Commands                                          00200003
                                                                        00220003
     F SPLx,ADD task [,Class = class]                                   00230003
                     [,Dest = destination]                              00240003
                     [,Action = action]                                 00250003
                     [,Initial = [Dynamic/Start/STop]]                  00260003
     F SPLx,Cancel task                                                 00270003
     F SPLx,CLose [{Free / Immediate }]                                 00280003
     F SPLx,Delete task                                                 00290003
     F SPLx,DIag                                                        00300003
     F SPLx,Free (task [,...])                                          00310003
     F SPLx,Map                                                         00320003
     F SPLx,Quiesce [{ Free / Immediate }]                              00330003
     F SPLx,Reset [,MESsage = ( nnn [,   ])] [,Order] [,Sapi]           00340003
     F SPLx,Resume                                                      00350003
     F SPLx,SET [,Div = (nnnnn [,nnnnnn] [,{CHECKing/NOCHECKing}])]     00360003
                [,Index = nnnnnnnnn ]                                   00380003
                [,Lock = (nbr ] [,time ])]                              00390003
                [,MDWarn = nnn ]                                        00400003
                [,MESsage = (nnn [,   ])]                               00410003
                [,Order = (field1 [, field2 [,   ]])]                   00420003
                [,PFcount = nn ]                                        00430003
                [,PRintline = nnnnn ]                                   00440003
                [,PUrge = ([{ Asynchro/Synchro }] [,{ Clean/Quick }]    00450003
                [,Scan = ([{ SEQuential/SORTed }] [ , nnn ])]           00460003
                [,UPdatbitm = {ON/OFF}]                                 00470003
                [,Util = ([utl1] [,utl2])]                              00480003
                [,WPurge = nnnn ]                                       00490003
     F SPLx,Start (task [,   ] ) [{, INtercept / Sapi }]                00500003
     F SPLx,STATus [,eXtended ] [, Open]                                00510003
     F SPLx,stoP task ,[{ INtercept / Sapi }], [{ Free / Immediate }]   00520003
     F SPLx,STATus [,eXtended ] [, Open]                                00530003
                                                                        00620003
       task ... RPI1, RPI2, RPI3, MSG, ARCH, or sometimes ALL           00621003
                                                                        00622003
     mfg Kulovits/ITSOC                                                 00630003
                                                                        00640003
</help>                                                                 00650003
*/                                                                      00660003
                                                                        00670003
/*%INCLUDE AO$EXC */                                                    00680003
/*%INCLUDE AO$TRACE */                                                  00690003
/*%INCLUDE AO$ARG */                                                    00700003
                                                                        00710003
Parse Upper Var Arg arg1 arg2 arg3 .                                    00720003
                                                                        00730003
If arg2 = '.' Then arg2 = ''                                            00740003
activity = space(arg1 arg2)                                             00750003
                                                                        00760003
Call GLBVGET 'AOSID', 'AOTTYPE', 'AOTEXT', 'AOJNAME'                    00762003
Call SHARVGET "SYSTEM","SYS."                                           00763003
                                                                        00764003
Suffix = arg3                                                           00770003
Src.Resource = Src.Exec''Suffix                                         00780003
JobName = "CADZSAP"Suffix                                               00790003
                                                                        00800003
If AOTTYPE = 'WTO' Then Do                                              00810003
   Select                                                               00830003
      When msgid = 'CADD326E' Then Call StopIdleTaskPovi word(AOTEXT,3) 00840003
      Otherwise                                                         00850003
      End                                                               00860003
   End                                                                  00870003
                                                                        00880003
If AOTTYPE = 'CMD',                                                     00890003
 ! AOTTYPE = 'TOD' Then Do                                              00900003
   Select                                                               00910003
   /*%INCLUDE AO$HELP */                                                00920003
      When activity = 'START' Then Do                                   00930003
         "OPER 'S CADDSPL"Suffix"'"                                     00940003
         End                                                            00950003
                                                                        00960003
      When activity = 'START SUCCESS' Then Do                           00970003
         "TRAP DEL("Src.TrapId"*)"                                      00980003
/*                                                                      00990003
    CADD326E SAPA MSG SAPI interface error (rc=00,rtrn=0020,reas=0028)  01000003
*/                                                                      01010003
         "TRAP ADD("Src.TrapId"CADD326E)",                              01020003
          "WTO('CADD326E *')",                                          01030003
          "JOBNAME("JobName")",                                         01040003
          "ACTION('EX "Src.Exec" ''. . "Suffix"''')",                   01050003
          "LOG",                                                        01060003
          "ENABLE"                                                      01070003
         End                                                            01080003
                                                                        01090003
      When activity = 'STATUS' Then Do                                  01100003
         "OPER 'F SPL"Suffix",STAT X'"                                  01110003
         End                                                            01120003
                                                                        01130003
      When activity = 'STOP' Then Do                                    01140003
         "OPER 'F SPL"Suffix",CLOSE'"                                   01150003
         End                                                            01160003
                                                                        01170003
      Otherwise                                                         01180003
   /*%INCLUDE AO$EVENT */                                               01190003
      End                                                               01200003
   End                                                                  01210003
                                                                        01220003
/*%INCLUDE AO$INFO */                                                   01230003
Return                                                                  01240003
                                                                        01250003
/*%INCLUDE AO$ERROR */                                                  01260003
                                                                        01270003
