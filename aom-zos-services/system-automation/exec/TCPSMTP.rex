/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00021001
/*                                                                      00021101
<help>                                                                  00021201
                                                                        00021301
TCPSMTP                                                                 00021401
                                                                        00021501
Introduction                                                            00021601
                                                                        00021701
   TCP/IP is a set of protocols and applications that allow you to      00021801
   perform certain computer functions in a similar manner independent   00021901
   of the types of computers or networks being used.  When you use      00022001
   TCP/IP, you are using a network of computers to communicate with     00022101
   other users, share data with each other, and share the processing    00022201
   resources of the computers connected to the TCP/IP network.          00022301
                                                                        00022401
Activities and Qualifiers                                               00022501
                                                                        00022601
   INFO                                                                 00022701
                                                                        00022801
                                                                        00024901
Commands                                                                00025001
                                                                        00025101
   Purpose                                                              00025201
                                                                        00025301
   As a privileged user, use the SMSG SMTP command to monitor the status00025401
   of                                                                   00025501
   SMTP.                                                                00025601
                                                                        00025701
                                                                        00025801
   Format                                                               00025901
                                                                        00026001
   >>--SMSG SMTP -+- DEbug----------------!------------------------><   00026101
                  !- EXpiress IP_address -!                             00026301
                  !- NODebug -------------!                             00026401
                  !- NOTrace -------------!                             00026501
                  !- SHutdown ------------!                             00026601
                  !- STOPEXIT ------------!                             00026701
                  !- STARTEXIT -----------!                             00026801
                  !- TRace ---------------!                             00026901
                                                                        00027001
                                                                        00027101
 mfg Kulovits / ITSOC                                                   00027201
                                                                        00027301
</help>                                                                 00027401
*/                                                                      00027501
/*%INCLUDE AO$EXC */                                                    00027601
/*%INCLUDE AO$TRACE */                                                  00027701
/*%INCLUDE AO$ARG */                                                    00027801
                                                                        00027901
Parse Upper Var Arg arg1 arg2 .                                         00028001
                                                                        00028101
If arg2 = '.' Then arg2 = ''                                            00028201
activity = space(arg1 arg2)                                             00028301
                                                                        00028401
Call SYSVGET 'AOSYSID'                                                  00028501
                                                                        00028601
jobname = "TCPIP"                                                       00028701
                                                                        00028801
Select                                                                  00028901
/*%INCLUDE AO$HELP */                                                   00029001
   When activity = 'START' Then Do                                      00029101
      End                                                               00030001
   When activity = 'STOP' Then Do                                       00030701
      End                                                               00032901
                                                                        00033001
   Otherwise                                                            00034101
/*%INCLUDE AO$EVENT */                                                  00034201
   End                                                                  00034301
/*%INCLUDE AO$INFO */                                                   00034401
Return                                                                  00034501
                                                                        00034601
                                                                        00036601
/*%INCLUDE AO$ERROR */                                                  00036701
