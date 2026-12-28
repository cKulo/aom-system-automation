/* Rexx */                                                              00001001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002001
/*%Copyright All Rights Reserved.  */                                   00003001
/*%Copyright Version 01.13  2008.09.16   14:13:58.337676 */             00003112
                                                                        00004004
/*                                                                      00005001
   Function      Notification routine.                                  00006001
                                                                        00009001
   Operation                                                            00010001
                                                                        00040001
   Parameters                                                           00050001
                                                                        00070001
   Returns                                                              00080001
                                                                        00100001
*/                                                                      00110001
                                                                        00120001
Do                                                                      00130006
/*%INCLUDE AO$EXC */                                                    00140001
/*%INCLUDE AO$TRACE */                                                  00150001
                                                                        00160001
   /*                                                                   00737001
    ------------------------------------------------------------        00738001
    Extract the trap parameters passed to us.                           00739001
    ------------------------------------------------------------        00739101
    We must "unwrap" the parameters returned to us.                     00739201
    The first character in the parameter string is a unique             00739301
    delimeter.                                                          00739401
    ------------------------------------------------------------        00739501
   */                                                                   00739601
   Parse Value KAORRAPI("GetParms"),                                    00739706
          With API_RC Parameters                                        00739806
                                                                        00739901
   If API_RC = 0 Then Do        /* Trap parameters are available. */    00740006
      Parse Var Parameters delim 2, /* Extract the delimiter char */    00743006
            0   (delim) Profile,    /* Use it to Parse the data   */    00744006
                (delim) Resource,                                       00745001
                (delim) Group,                                          00746001
                (delim) WTO_Text,                                       00747001
                (delim) User_Parm,                                      00748001
                (delim) .                                               00749001
                                                                        00749101
      If Group = "" Then Group = "ONCALL-MVS"                           00749906
                                                                        00754001
      Tt = 'eMail('Group'), SMS('Group')'                               00755009
      Cc = ''                                                           00756001
      Subject = 'RCF Recovery Error:  Profile 'Profile,                 00756106
                '  Resource 'Resource                                   00756205
                                                                        00757001
      Queue 'Issued by 'Src.Exec                                        00758006
      Queue ' '                                                         00760006
      Queue 'Profile         :' Profile                                 00762006
      Queue 'Resource        :' Resource                                00763006
      Queue 'Group           :' Group                                   00764006
      Queue 'WTO Text        :' WTO_Text                                00765006
      Queue 'User Parameter  :' User_Parm                               00766006
                                                                        00767001
      Call aom$smtp '',,                                                00769106
                    Tt,,                                                00769201
                    Cc,,                                                00769301
                    '',,                                                00769412
                    subject,,                                           00769511
                    'Queue'                                             00769611
                                                                        00769711
      RC = aom$sms(Group Subject)                                       00769810
      End                                                               00785006
                                                                        00786001
   Return API_RC                                                        00787006
                                                                        00788001
End                                                                     00789006
                                                                        00789101
/*%INCLUDE AO$ERROR */                                                  01260001
