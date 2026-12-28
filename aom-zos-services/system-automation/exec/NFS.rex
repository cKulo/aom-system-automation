/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00021000
/*%Copyright Version 01.06  2005.02.02   09:10:05.707972 */             00021106
/*                                                                      00021206
<help>                                                                  00021306
                                                                        00021406
   The network file system server provides transparent access from      00021506
   different client workstations to MVS data sets. It allows access     00021606
   to most file formats available under MVS. A server provides          00021706
   resources to the network service, such as disk storage and file      00021806
   transfer.                                                            00021906
                                                                        00022106
   MODIFY commands available:                                           00022206
                                                                        00022306
     F [NFS.|jobname.]identifier,                                       00022406
                                                                        00022506
         {FREEZE={ON|OFF} }                                             00022606
         {LIST={MOUNTS|DSNAMES} }                                       00022706
         {RELEASE=datasetname[(member)] }                               00022806
         {STATUS }                                                      00022906
         {STOP }                                                        00023006
         {UNMOUNT=name }                                                00023106
                                                                        00023206
   Available activities:                                                00023306
        START                                                           00023406
        STOP                                                            00023506
        STOP   CANCEL                                                   00023606
                                                                        00023706
</help>                                                                 00023806
*/                                                                      00023906
                                                                        00024006
/*%INCLUDE AO$EXC */                                                    00024106
/*%INCLUDE AO$TRACE */                                                  00024206
/*%INCLUDE AO$ARG */                                                    00024306
                                                                        00024406
Parse Upper Var Arg arg1 arg2 .                                         00024506
                                                                        00024606
If arg2 = '.' Then arg2 = ''                                            00024706
activity = space(arg1 arg2)                                             00024806
                                                                        00024906
Select                                                                  00025006
/*%INCLUDE AO$HELP */                                                   00025106
   When activity = 'START' Then Do                                      00025206
      "OPER 'S NFS'"                                                    00025306
      End                                                               00025406
   When activity = 'STOP' Then Do                                       00025506
      "OPER 'P "jobstep('NFS')"'"                                       00025606
      End                                                               00025706
   when activity = 'STOP CANCEL' then do                                00025806
      Call ZCANCEL 'NFS'                                                00025906
      end                                                               00026006
   Otherwise                                                            00026106
/*%INCLUDE AO$EVENT */                                                  00026206
   End                                                                  00026306
                                                                        00026406
If Src.Mode = 'COMMAND' Then Do                                         00026506
/*%INCLUDE AO$INFO */                                                   00026606
   End                                                                  00026706
Return                                                                  00026806
                                                                        00026906
/*%INCLUDE AO$ERROR */                                                  00027006
                                                                        00028000
