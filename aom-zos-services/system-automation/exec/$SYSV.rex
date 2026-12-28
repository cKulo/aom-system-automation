/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*%Copyright Version 01.09  2005.10.11   13:59:36.317205 */             00031000
/*                                                                      00040000
<help>                                                                  00041000
                                                                        00042000
   Use this REXX EXEC to change the modifiable System Variables.        00050000
                                                                        00070000
   Valid AF/Operator System Variables                                   00071000
                                                                        00072000
      AOASCII                                                           00073000
      AOCONUSE                                                          00074000
      AOCPULIM                                                          00075000
      AOEBCDIC                                                          00076000
      AOMSGLIM                                                          00077000
                                                                        00079500
   Activities:    START                                                 00080000
                                                                        00081000
</help>                                                                 00082000
*/                                                                      00090000
                                                                        00100000
/*%INCLUDE AO$EXC */                                                    00110000
/*%INCLUDE AO$TRACE */                                                  00120000
/*%INCLUDE AO$ARG */                                                    00130000
                                                                        00140000
Parse Upper Var Arg arg1 arg2 .                                         00150000
                                                                        00160000
If arg2 = '.' Then arg2 = ''                                            00170000
activity = space(arg1 arg2)                                             00180000
                                                                        00190000
Select                                                                  00200000
   /*%INCLUDE AO$HELP */                                                00201000
   When activity = 'START' Then Do                                      00210000
                                                                        00220000
      AOASCII  = "00010203372D2E2F1605250B0C0D0E0F"x !!,                00241200
                 "101112133C3D322618193F271C1D1E1F"x !!,                00241300
                 "404F7F7B5B6C507D4D5D5C4E6B604B61"x !!,                00241400
                 "F0F1F2F3F4F5F6F7F8F97A5E4C7E6E6F"x !!,                00241500
                 "B5C1C2C3C4C5C6C7C8C9D1D2D3D4D5D6"x !!,                00241600
                 "D7D8D9E2E3E4E5E6E7E8E963ECFC5F6D"x !!,                00241700
                 "79818283848586878889919293949596"x !!,                00241800
                 "979899A2A3A4A5A6A7A8A943BBDC5907"x !!,                00241900
                 "202122232415061728292A4C2C090A1B"x !!,                00242000
                 "30311A333435360859393A6E04143EFF"x !!,                00242100
                 "41AAB0B19FB2CC7CBDB49A8ABACAAFBC"x !!,                00242200
                 "908FEAFABEA0B6B39DDA9B8BB7B8B9AB"x !!,                00242300
                 "646562664A679E687471727378757677"x !!,                00242400
                 "AC69EDEEEBEFE0BF80FDFEFB5AADAEA1"x !!,                00242500
                 "44454246C0479C485451525358555657"x !!,                00242600
                 "8C49CDCECBCF6AE170DDDEDBD08D8EDF"x                    00242700
                                                                        00242900
      AOEBCDIC = "000102039C09867F978D8E0B0C0D0E0F"x !!,                00243000
                 "101112139D8508871819928F1C1D1E1F"x !!,                00243100
                 "80818283840A171B88898A8B8C050607"x !!,                00243200
                 "909116939495960498999A9B14159E1A"x !!,                00243300
                 "20A0E2E4E0E1E3E5E7F1A22E3C282B7C"x !!,                00243400
                 "26E9EAEBE8EDEEEFECDF21242A293B5E"x !!,                00243500
                 "2D2FC2C4C0C1C3C5C7D1A62C255F3E3F"x !!,                00243600
                 "F8C9CACBC8CDCECFCC603A2340273D22"x !!,                00243700
                 "D8616263646566676869ABBBF0FDFEB1"x !!,                00243800
                 "B06A6B6C6D6E6F707172AABAE6B8C6A4"x !!,                00243900
                 "B57E737475767778797AA1BFD05BDEAE"x !!,                00244000
                 "ACA3A5B7A9A7B6BCBDBEDDA8AF5DB4D7"x !!,                00244100
                 "7B414243444546474849ADF4F6F2F3F5"x !!,                00244200
                 "7D4A4B4C4D4E4F505152B9FBFCF9FAFF"x !!,                00244300
                 "5C7F535455565758595AB2D4D6D2D3D5"x !!,                00244400
                 "30313233343536373839B3DBDCD9DA9F"x                    00244500
                                                                        00479400
      RC = SYSVPUT("AOASCII")                                           00500000
      RC = SYSVPUT("AOEBCDIC")                                          00510000
      End                                                               00561000
                                                                        00561100
   Otherwise                                                            00561200
   /*%INCLUDE AO$EVENT */                                               00561300
   End                                                                  00561500
                                                                        00561600
/*%INCLUDE AO$INFO */                                                   00561700
Return                                                                  00561800
                                                                        00561900
                                                                        00607600
XL: Procedure Expose AOASCII AOEBCDIC                                   00607700
                                                                        00607800
   Parse Arg ASCII EBCDIC                                               00607900
                                                                        00608000
   AOASCII = AOASCII !! x2c(ASCII)                                      00608100
   AOEBCDIC = AOEBCDIC !! x2c(EBCDIC)                                   00608200
                                                                        00608300
   Return                                                               00608400
                                                                        00608500
                                                                        00608600
/*%INCLUDE AO$ERROR */                                                  00609000
                                                                        00610000
