/* Rexx */                                                              00010007
/*%Copyright Copyright (c) 2002.  Christian Kulovits  */                00020007
/*%Copyright All Rights Reserved.  */                                   00030007
/*                                                                      00040007
<help>                                                                  00050007
                                                                        00060007
   External CICS Interface                                              00070007
                                                                        00080007
</help>                                                                 00090007
                                                                        00100007
*/                                                                      00110007
/*%INCLUDE AO$EXC */                                                    00120008
/*%INCLUDE AO$TRACE */                                                  00121008
                                                                        00130007
If Src.Mode = 'COMMAND' Then Do                                         00130108
/*%INCLUDE AO$arg */                                                    00130208
   Parse Var Arg CID CMD                                                00130308
   Option = ''                                                          00130608
   End                                                                  00130708
Else Parse Arg CID, CMD, Option                                         00130808
                                                                        00130907
Numeric digits 10                                                       00140007
TCB      = c2d(storage(21C,4))                                          00150007
TIOT     = c2d(storage(d2x(TCB+12),4))                                  00151007
                                                                        00152007
Glb.TIOCNJOB = storage(d2x(TIOT+0),8)                                   00153007
Glb.TIOCPSTN = storage(d2x(TIOT+8),8)                                   00154007
Glb.TIOCJSTN = storage(d2x(TIOT+16),8)                                  00155007
                                                                        00156007
StackOption = word(zstack(Src.Mode,Option),1)                           00158008
                                                                        00159008
RXDPLTRACE = 'OFF'                                                      00160007
Call PerformEXCI CID, CMD                                               00180008
                                                                        00180108
Parse Var RESULT RC .                                                   00181008
Select                                                                  00190008
   When pos('FIFO',StackOption) > 0 Then Do                             00191008
      Queue RESULT                                                      00196008
      Return RC                                                         00198008
      End                                                               00199008
                                                                        00199108
   When pos('LIFO',StackOption) > 0 Then Do                             00199208
      Push RESULT                                                       00199708
      Return RC                                                         00199908
      End                                                               00200008
                                                                        00200108
   When pos('COMMAND',StackOption) > 0 Then Do                          00200208
      Say RESULT                                                        00200708
      Return RC                                                         00200908
      End                                                               00201008
                                                                        00201108
   When pos('FUNCTION',StackOption) > 0 Then Do                         00201208
      Return RESULT                                                     00202408
      End                                                               00202508
                                                                        00202608
   When pos('NONE',StackOption) > 0 Then Do                             00202708
      Parse Var RESULT RC .                                             00202808
      Return RC                                                         00202908
      End                                                               00203008
                                                                        00203108
   Otherwise Return 0                                                   00203208
   End                                                                  00203308
                                                                        00204007
                                                                        00210007
PerformEXCI:                                                            00220007
                                                                        00230007
   Parse Upper Arg CICSid, Command, Option                              00250007
   Trx = word(Command,1)                                                00260007
                                                                        00270007
   rcc = RXDPL('INIT')                                                  00280007
                                                                        00290007
   Drop cs.                                                             00300007
   cs.applid = CICSid                                                   00310007
   cs.prog = 'AOMEXCI'                                                  00320007
   cs.tran = 'CSMI'                                                     00330007
   cs.userid = userid()                                                 00340007
                                                                        00350007
   Drop in.                                                             00540007
   in.1 = ''                                                            00550007
   in.1 = overlay(Glb.TIOCNJOB, in.1, 1)                                00560007
   in.1 = overlay(Glb.TIOCPSTN, in.1, 9)                                00570007
   in.1 = overlay(Glb.TIOCJSTN, in.1, 17)                               00580007
   in.1 = overlay(copies('00'x,16), in.1, 25)                           00590007
   in.1 = overlay(Command, in.1, 43)                                    00600007
   in.1 = overlay(d2c(length(Command),2), in.1, 41)                     00610007
   in.0 = length(in.1)                                                  00620007
                                                                        00630007
   Drop out.                                                            00640007
   out.0 = 32500                                                        00650007
                                                                        00660007
   rcc = RXDPL('LINK', 'cs.', 'in.', 'out.')                            00670007
                                                                        00680007
   out.0 = out.0                                                        00681008
   in.0 = in.0                                                          00682008
   If symbol('out.DIDFLOW') = 'LIT' Then Do                             00690007
      out.DIDFLOW = 'N'                                                 00700007
      Parse Var rcc out.AC .                                            00710007
      out.RESP = 'n/a'                                                  00720007
      out.RESP2 = 'n/a'                                                 00730007
      out.ABEND = 'n/a'                                                 00740007
      out.MSG = ''                                                      00750007
      End                                                               00760007
                                                                        00770007
   If out.DIDFLOW = 'Y' Then Do                                         00780007
      If Trx = "APPLID" Then Do                                         00790007
         Parse Var out.1 l +2 SYSID,                                    00790107
                           +8 SMFID,                                    00790207
                           +4 SYSLVL,                                   00790307
                           +6 CICSJOB,                                  00790407
                           +8 CICSAPPL,                                 00790507
                           +8 CICSID,                                   00790607
                           +4 CICSLVL                                   00790707
                           +6 .                                         00790807
         MAXCC = 0                                                      00791007
         fResult = SYSID SMFID SYSLVL CICSJOB CICSAPPL CICSID CICSLVL   00791107
         End                                                            00792007
      Else Do                                                           00800007
         If left(out.1,length(in.1)) = in.1 Then Do                     00800207
            fResult = 0 0 2 '1515'x 0 0 2 '1515'x                       00800307
            MAXCC = 12                                                  00800407
            End                                                         00800607
         Else Do                                                        00800707
            Parse Var out.1 sf1 3 sf2 5 sf3 7 .                         00801007
            TR.Length = c2d(sf1)-6                                      00801107
            TR.MsgCount = c2d(sf2)                                      00801207
            TR.Severity = c2d(sf3)                                      00801307
            TR.Msgs = substr(substr(out.1,7,TR.Length),2)               00801407
            fResult = TR.Severity                                       00801707
            fResult = fResult TR.MsgCount                               00801807
            fResult = fResult TR.Length TR.Msgs                         00801907
                                                                        00802607
            If TR.Severity < 12 Then Do                                 00802707
               out.1 = substr(out.1,TR.Length+1)                        00802807
               Parse Var out.1 sf1 3 sf2 5 sf3 7 .                      00802907
               EX.Length = c2d(sf1)-6                                   00803007
               EX.ResourceCount = c2d(sf2)                              00803107
               EX.ErrorCode = c2d(sf3)                                  00803207
               EX.Msgs = substr(substr(out.1,7,EX.Length),2)            00803307
               If EX.ErrorCode > 0 Then EX.Severity = 8                 00803407
                                   Else EX.Severity = 0                 00803507
               fResult = EX.Severity                                    00803607
               fResult = fResult EX.ResourceCount                       00803707
               fResult = fResult EX.Length EX.Msgs                      00803807
               MAXCC = max(TR.Severity, EX.Severity)                    00804407
               End                                                      00804507
            Else MAXCC = TR.Severity                                    00804607
            End                                                         00804707
         End                                                            00804807
      End                                                               00804907
   Else Do /* out.DIDFLOW = 'N' */                                      00805007
      fResult = out.DIDFLOW out.AC,                                     00805107
                out.RESP out.RESP2 out.ABEND,                           00805207
                out.MSG rcc                                             00805307
      If out.AC = RXDPL.NO_CICS Then MAXCC = 4                          00805407
                                Else MAXCC = 16                         00805507
      End                                                               00806007
                                                                        00807007
   rcc = RXDPL('TERM')                                                  00808007
   Return MAXCC fResult                                                 00809007
                                                                        00809107
/*%INCLUDE AO$ERROR */                                                  03750007
