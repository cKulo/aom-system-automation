/* Rexx */                                                              00010011
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020011
/*%Copyright All Rights Reserved.  */                                   00030011
/*%Copyright Version 01.14  2005.10.11   18:05:16.907756 */             00031014
/*                                                                      00032011
<help>                                                                  00033011
                                                                        00034011
   Use this REXX EXEC to change the modifiable System Variables.        00035011
                                                                        00036011
   Valid AF/Operator System Variables                                   00037011
                                                                        00038011
      AOASCII                                                           00039011
      AOCONUSE                                                          00040011
      AOCPULIM                                                          00050011
      AOEBCDIC                                                          00060011
      AOMSGLIM                                                          00070011
                                                                        00071011
   Activities:    START                                                 00072011
                                                                        00073011
</help>                                                                 00074011
*/                                                                      00075011
                                                                        00076011
/*%INCLUDE AO$EXC */                                                    00077011
/*%INCLUDE AO$TRACE */                                                  00078011
/*%INCLUDE AO$ARG */                                                    00079011
                                                                        00080011
Parse Upper Var Arg arg1 arg2 .                                         00090011
                                                                        00100011
If arg2 = '.' Then arg2 = ''                                            00110011
activity = space(arg1 arg2)                                             00120011
                                                                        00130011
Select                                                                  00140011
   /*%INCLUDE AO$HELP */                                                00150011
   When activity = 'START' Then Do                                      00160011
                                                                        00170011
      AOASCII = ''                                                      00180014
      AOEBCDIC = ''                                                     00190014
      Call XL "04" "37"  /*       */                                    00248014
      Call XL "05" "2D"  /*       */                                    00248114
      Call XL "06" "2E"  /*       */                                    00248214
      Call XL "07" "2F"  /*       */                                    00248314
      Call XL "08" "16"  /*       */                                    00248414
      Call XL "09" "05"  /*       */                                    00248514
      Call XL "0A" "25"  /*       */                                    00248614
      Call XL "14" "3C"  /*       */                                    00248714
      Call XL "15" "3D"  /*       */                                    00248814
      Call XL "16" "32"  /*       */                                    00248914
      Call XL "17" "26"  /*       */                                    00249014
      Call XL "1A" "3F"  /*       */                                    00249114
      Call XL "1B" "27"  /*       */                                    00249214
      Call XL "20" "40"  /*       */                                    00249314
      Call XL "21" "4F"  /*   !   */                                    00249414
      Call XL "22" "7F"  /*   "   */                                    00249514
      Call XL "23" "7B"  /*   #   */                                    00249614
      Call XL "24" "5B"  /*   $   */                                    00249714
      Call XL "25" "6C"  /*   %   */                                    00249814
      Call XL "26" "50"  /*   &   */                                    00249914
      Call XL "27" "7D"  /*   '   */                                    00250014
      Call XL "28" "4D"  /*   (   */                                    00250114
      Call XL "29" "5D"  /*   )   */                                    00250214
      Call XL "2A" "5C"  /*   *   */                                    00250314
      Call XL "2B" "4E"  /*   +   */                                    00250414
      Call XL "2C" "6B"  /*   ,   */                                    00250514
      Call XL "2D" "60"  /*   -   */                                    00250614
      Call XL "2E" "4B"  /*   .   */                                    00250714
      Call XL "2F" "61"  /*   /   */                                    00250814
      Call XL "30" "F0"  /*   0   */                                    00250914
      Call XL "31" "F1"  /*   1   */                                    00251014
      Call XL "32" "F2"  /*   2   */                                    00251114
      Call XL "33" "F3"  /*   3   */                                    00251214
      Call XL "34" "F4"  /*   4   */                                    00251314
      Call XL "35" "F5"  /*   5   */                                    00251414
      Call XL "36" "F6"  /*   6   */                                    00251514
      Call XL "37" "F7"  /*   7   */                                    00251614
      Call XL "38" "F8"  /*   8   */                                    00251714
      Call XL "39" "F9"  /*   9   */                                    00251814
      Call XL "3A" "7A"  /*   :   */                                    00251914
      Call XL "3B" "5E"  /*   ;   */                                    00252014
      Call XL "3C" "4C"  /*   <   */                                    00252114
      Call XL "3D" "7E"  /*   =   */                                    00252214
      Call XL "3E" "6E"  /*   >   */                                    00252314
      Call XL "3F" "6F"  /*   ?   */                                    00252414
      Call XL "40" "B5"  /*   @   */                                    00252514
      Call XL "41" "C1"  /*   A   */                                    00252614
      Call XL "42" "C2"  /*   B   */                                    00252714
      Call XL "43" "C3"  /*   C   */                                    00252814
      Call XL "44" "C4"  /*   D   */                                    00252914
      Call XL "45" "C5"  /*   E   */                                    00253014
      Call XL "46" "C6"  /*   F   */                                    00253114
      Call XL "47" "C7"  /*   G   */                                    00253214
      Call XL "48" "C8"  /*   H   */                                    00253314
      Call XL "49" "C9"  /*   I   */                                    00253414
      Call XL "4A" "D1"  /*   J   */                                    00253514
      Call XL "4B" "D2"  /*   K   */                                    00253614
      Call XL "4C" "D3"  /*   L   */                                    00253714
      Call XL "4D" "D4"  /*   M   */                                    00253814
      Call XL "4E" "D5"  /*   N   */                                    00253914
      Call XL "4F" "D6"  /*   O   */                                    00254014
      Call XL "50" "D7"  /*   P   */                                    00254114
      Call XL "51" "D8"  /*   Q   */                                    00254214
      Call XL "52" "D9"  /*   R   */                                    00254314
      Call XL "53" "E2"  /*   S   */                                    00254414
      Call XL "54" "E3"  /*   T   */                                    00254514
      Call XL "55" "E4"  /*   U   */                                    00254614
      Call XL "56" "E5"  /*   V   */                                    00254714
      Call XL "57" "E6"  /*   W   */                                    00254814
      Call XL "58" "E7"  /*   X   */                                    00254914
      Call XL "59" "E8"  /*   Y   */                                    00255014
      Call XL "5A" "E9"  /*   Z   */                                    00255114
      Call XL "5B" "63"  /*   [   */                                    00255214
      Call XL "5C" "EC"  /*   \   */                                    00255314
      Call XL "5D" "FC"  /*   ]   */                                    00255414
      Call XL "5E" "5F"  /*   ^   */                                    00255514
      Call XL "5F" "6D"  /*   _   */                                    00255614
      Call XL "60" "79"  /*   `   */                                    00255714
      Call XL "61" "81"  /*   a   */                                    00255814
      Call XL "62" "82"  /*   b   */                                    00255914
      Call XL "63" "83"  /*   c   */                                    00256014
      Call XL "64" "84"  /*   d   */                                    00256114
      Call XL "65" "85"  /*   e   */                                    00256214
      Call XL "66" "86"  /*   f   */                                    00256314
      Call XL "67" "87"  /*   g   */                                    00256414
      Call XL "68" "88"  /*   h   */                                    00256514
      Call XL "69" "89"  /*   i   */                                    00256614
      Call XL "6A" "91"  /*   j   */                                    00256714
      Call XL "6B" "92"  /*   k   */                                    00256814
      Call XL "6C" "93"  /*   l   */                                    00256914
      Call XL "6D" "94"  /*   m   */                                    00257014
      Call XL "6E" "95"  /*   n   */                                    00257114
      Call XL "6F" "96"  /*   o   */                                    00257214
      Call XL "70" "97"  /*   p   */                                    00257314
      Call XL "71" "98"  /*   q   */                                    00257414
      Call XL "72" "99"  /*   r   */                                    00257514
      Call XL "73" "A2"  /*   s   */                                    00257614
      Call XL "74" "A3"  /*   t   */                                    00257714
      Call XL "75" "A4"  /*   u   */                                    00257814
      Call XL "76" "A5"  /*   v   */                                    00257914
      Call XL "77" "A6"  /*   w   */                                    00258014
      Call XL "78" "A7"  /*   x   */                                    00258114
      Call XL "79" "A8"  /*   y   */                                    00258214
      Call XL "7A" "A9"  /*   z   */                                    00258314
      Call XL "7B" "43"  /*   {   */                                    00258414
      Call XL "7C" "BB"  /*   |   */                                    00258514
      Call XL "7D" "DC"  /*   }   */                                    00258614
      Call XL "7E" "59"  /*   ~   */                                    00258714
      Call XL "7F" "07"  /*       */                                    00258814
      Call XL "80" "20"  /*       */                                    00258914
      Call XL "81" "21"  /*       */                                    00259014
      Call XL "82" "22"  /*       */                                    00259114
      Call XL "83" "23"  /*       */                                    00259214
      Call XL "84" "24"  /*       */                                    00259314
      Call XL "85" "15"  /*       */                                    00259414
      Call XL "86" "06"  /*       */                                    00259514
      Call XL "87" "17"  /*       */                                    00259614
      Call XL "88" "28"  /*       */                                    00259714
      Call XL "89" "29"  /*       */                                    00259814
      Call XL "8A" "2A"  /*       */                                    00259914
      Call XL "8B" "4C"  /*   <   */                                    00260014
      Call XL "8C" "2C"  /*       */                                    00260114
      Call XL "8D" "09"  /*       */                                    00260214
      Call XL "8E" "0A"  /*       */                                    00260314
      Call XL "8F" "1B"  /*       */                                    00260414
      Call XL "90" "30"  /*       */                                    00260514
      Call XL "91" "31"  /*       */                                    00260614
      Call XL "92" "1A"  /*       */                                    00260714
      Call XL "93" "33"  /*       */                                    00260814
      Call XL "94" "34"  /*       */                                    00260914
      Call XL "95" "35"  /*       */                                    00261014
      Call XL "96" "36"  /*       */                                    00261114
      Call XL "97" "08"  /*       */                                    00261214
      Call XL "98" "59"  /*   ~   */                                    00261314
      Call XL "99" "39"  /*       */                                    00261414
      Call XL "9A" "3A"  /*       */                                    00261514
      Call XL "9B" "6E"  /*   >   */                                    00261614
      Call XL "9C" "04"  /*       */                                    00261714
      Call XL "9D" "14"  /*       */                                    00261814
      Call XL "9E" "3E"  /*       */                                    00261914
      Call XL "9F" "FF"  /*   ü   */                                    00262014
      Call XL "A0" "41"  /*   ˇ   */                                    00262114
      Call XL "A1" "AA"  /*   ≠   */                                    00262214
      Call XL "A2" "B0"  /*   Ω   */                                    00262314
      Call XL "A3" "B1"  /*   ú   */                                    00262414
      Call XL "A4" "9F"  /*   œ   */                                    00262514
      Call XL "A5" "B2"  /*   æ   */                                    00262614
      Call XL "A6" "CC"  /*   ›   */                                    00262714
      Call XL "A7" "7C"  /*   ı   */                                    00262814
      Call XL "A8" "BD"  /*   ˘   */                                    00262914
      Call XL "A9" "B4"  /*   ∏   */                                    00263014
      Call XL "AA" "9A"  /*   ¶   */                                    00263114
      Call XL "AB" "8A"  /*   Æ   */                                    00263214
      Call XL "AC" "BA"  /*   ™   */                                    00263314
      Call XL "AD" "CA"  /*      */                                    00263414
      Call XL "AE" "AF"  /*   ©   */                                    00263514
      Call XL "AF" "BC"  /*   Ó   */                                    00263614
      Call XL "B0" "90"  /*   ¯   */                                    00263714
      Call XL "B1" "8F"  /*   Ò   */                                    00263814
      Call XL "B2" "EA"  /*   ˝   */                                    00263914
      Call XL "B3" "FA"  /*   ¸   */                                    00264014
      Call XL "B4" "BE"  /*   Ô   */                                    00264114
      Call XL "B5" "A0"  /*   Ê   */                                    00264214
      Call XL "B7" "B3"  /*   ˙   */                                    00264314
      Call XL "B8" "9D"  /*   ˜   */                                    00264414
      Call XL "B9" "DA"  /*   ˚   */                                    00264514
      Call XL "BA" "9B"  /*   ß   */                                    00264614
      Call XL "BB" "8B"  /*   Ø   */                                    00264714
      Call XL "BC" "B7"  /*   ¨   */                                    00264814
      Call XL "BD" "B8"  /*   ´   */                                    00264914
      Call XL "BE" "B9"  /*   Û   */                                    00265014
      Call XL "BF" "AB"  /*   ®   */                                    00265114
      Call XL "C0" "64"  /*   ∑   */                                    00265214
      Call XL "C1" "65"  /*   µ   */                                    00265314
      Call XL "C2" "62"  /*   ∂   */                                    00265414
      Call XL "C3" "66"  /*   «   */                                    00265514
      Call XL "C4" "4A"  /*   é   */                                    00265614
      Call XL "C5" "67"  /*   è   */                                    00265714
      Call XL "C6" "9E"  /*   í   */                                    00265814
      Call XL "C7" "68"  /*   Ä   */                                    00265914
      Call XL "C8" "74"  /*   ‘   */                                    00266014
      Call XL "C9" "71"  /*   ê   */                                    00266114
      Call XL "CA" "72"  /*   “   */                                    00266214
      Call XL "CB" "73"  /*   ”   */                                    00266314
      Call XL "CC" "78"  /*   ﬁ   */                                    00266414
      Call XL "CD" "75"  /*   ÷   */                                    00266514
      Call XL "CE" "76"  /*   ◊   */                                    00266614
      Call XL "CF" "77"  /*   ÿ   */                                    00266714
      Call XL "D0" "AC"  /*   —   */                                    00266814
      Call XL "D1" "69"  /*   •   */                                    00266914
      Call XL "D2" "ED"  /*   „   */                                    00267014
      Call XL "D3" "EE"  /*   ‡   */                                    00267114
      Call XL "D4" "EB"  /*   ‚   */                                    00267214
      Call XL "D5" "EF"  /*   Â   */                                    00267314
      Call XL "D6" "E0"  /*   ô   */                                    00267414
      Call XL "D7" "BF"  /*   û   */                                    00267514
      Call XL "D8" "80"  /*   ù   */                                    00267614
      Call XL "D9" "FD"  /*   Î   */                                    00267714
      Call XL "DA" "FE"  /*   È   */                                    00267814
      Call XL "DB" "FB"  /*   Í   */                                    00267914
      Call XL "DC" "5A"  /*   ö   */                                    00268014
      Call XL "DD" "AD"  /*   Ì   */                                    00268114
      Call XL "DE" "AE"  /*   Ë   */                                    00268214
      Call XL "DF" "A1"  /*   ·   */                                    00268314
      Call XL "E0" "44"  /*   Ö   */                                    00268414
      Call XL "E1" "45"  /*   †   */                                    00268514
      Call XL "E2" "42"  /*   É   */                                    00268614
      Call XL "E3" "46"  /*   ∆   */                                    00268714
      Call XL "E4" "C0"  /*   Ñ   */                                    00268814
      Call XL "E5" "47"  /*   Ü   */                                    00268914
      Call XL "E6" "9C"  /*   ë   */                                    00269014
      Call XL "E7" "48"  /*   á   */                                    00269114
      Call XL "E8" "54"  /*   ä   */                                    00269214
      Call XL "E9" "51"  /*   Ç   */                                    00269314
      Call XL "EA" "52"  /*   à   */                                    00269414
      Call XL "EB" "53"  /*   â   */                                    00269514
      Call XL "EC" "58"  /*   ç   */                                    00269614
      Call XL "ED" "55"  /*   °   */                                    00269714
      Call XL "EE" "56"  /*   å   */                                    00269814
      Call XL "EF" "57"  /*   ã   */                                    00269914
      Call XL "F0" "8C"  /*   –   */                                    00270014
      Call XL "F1" "49"  /*   §   */                                    00270114
      Call XL "F2" "CD"  /*   ï   */                                    00270214
      Call XL "F3" "CE"  /*   ¢   */                                    00270314
      Call XL "F4" "CB"  /*   ì   */                                    00270414
      Call XL "F5" "CF"  /*   ‰   */                                    00270514
      Call XL "F6" "6A"  /*   î   */                                    00270614
      Call XL "F7" "E1"  /*   ˆ   */                                    00270714
      Call XL "F8" "70"  /*   õ   */                                    00270814
      Call XL "F9" "DD"  /*   ó   */                                    00270914
      Call XL "FA" "DE"  /*   £   */                                    00271014
      Call XL "FB" "DB"  /*   ñ   */                                    00271114
      Call XL "FC" "D0"  /*   Å   */                                    00271214
      Call XL "FD" "8D"  /*   Ï   */                                    00271314
      Call XL "FE" "8E"  /*   Á   */                                    00271414
      Call XL "FF" "DF"  /*   ò   */                                    00271514
      RC = SHARVPUT("SYSTEM", "AOASCII")                                00271611
      RC = SHARVPUT("SYSTEM", "AOEBCDIC")                               00271711
      End                                                               00271811
                                                                        00271911
   Otherwise                                                            00272011
   /*%INCLUDE AO$EVENT */                                               00272111
   End                                                                  00272211
                                                                        00272311
/*%INCLUDE AO$INFO */                                                   00272411
Return                                                                  00272511
                                                                        00272611
                                                                        00273011
XL: Procedure Expose AOASCII AOEBCDIC                                   00280011
                                                                        00290011
   Parse Arg ASCII EBCDIC                                               00300011
                                                                        00310011
   AOASCII = AOASCII !! x2c(ASCII)                                      00320011
   AOEBCDIC = AOEBCDIC !! x2c(EBCDIC)                                   00330011
                                                                        00340011
   Return                                                               00350011
                                                                        00360011
                                                                        00370011
/*%INCLUDE AO$ERROR */                                                  00380011
                                                                        00390011
