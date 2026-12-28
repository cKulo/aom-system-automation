/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.4  2006.09.19   20:29:43.086829 */              00004000
/*                                                                      00005000
                                                                        00006000
   RXCA7CCI                                                             00007000
                                                                        00008000
   Input:                                                               00009000
     arg1: CA7REXX cmda...;cmdb...;cmdc                                 00009100
                                                                        00009200
   Output:                                                              00009300
     normalized CA7 instance id                                         00009400
                                                                        00009500
*/                                                                      00009600
                                                                        00009700
/*--------------------------------------------------------------*/      00009900
/*                                                              */      00010000
/* Sample CA-7 REXX to invoke CA-7 CCI REXX Interface to        */      00020000
/* pass commands to CA-7 and receive back the output from those */      00030000
/* commands.                                                    */      00040000
/*                                                              */      00050000
/* Syntax :  CA7REXX cmda...;cmdb...;cmdc                       */      00060000
/*                                                              */      00070000
/* Environment Variables :                                      */      00080000
/*                                                              */      00090000
/* ca7_node = CCI Node where CA-7 resides (default= local node) */      00100000
/* ca7_ssct = identifies instance of CA-7 to communicate with.  */      00110000
/*            This is the suffix of the CCI receiver name of    */      00120000
/*            the CA-7 instance.                                */      00130000
/*                                                              */      00140000
/*            The default is the CA-7 instance name (CA71-CA78).*/      00150000
/*            However, this value can be overridden using       */      00160000
/*            either of the following keywords on the SVCNO     */      00170000
/*            statement in the CA-7 init file:                  */      00180000
/*                                                              */      00190000
/*            XTMNAME=                                          */      00200000
/*            RNAME=                                            */      00210000
/*                                                              */      00220000
/*            The CCI receiver name is announced at CA-7        */      00230000
/*            startup with the following message:               */      00240000
/*                                                              */      00250000
/*   CA-7.XTM0 - CCI RECEIVER IS: #NNNNNNNN CA-7 XTM xxxx       */      00260000
/*                                                              */      00270000
/*            Use the receiver name suffix (xxxx) of the        */      00280000
/*            desired instance as the value of this variable.   */      00290000
/*                                                              */      00300000
/* ca7_debug= 4 character string to pass to CA-7 CCI Interface: */      00310000
/*            char 1 : Y = debug trace  (default=N)             */      00320000
/*            char 2 : command separator character (default=;)  */      00330000
/*            char 3 : --- reserved for future use ---          */      00340000
/*            char 4 : --- reserved for future use ---          */      00350000
/*                                                              */      00360000
/* NOTE: If you execute this REXX exec in a TSO/ISPF            */      00370000
/*       environment, the default character separator (;) may   */      00380000
/*       conflict with the TSO/ISPF command separator. If so,   */      00390000
/*       override the default in the ca7_debug variable to a    */      00400000
/*       different character, such as a pound sign (#).         */      00410000
/*--------------------------------------------------------------*/      00420000
parse UPPER arg command                                                 00430000
rslt = cal2x2wa()                                                       00440000
                                                                        00450000
/* ca7_node = 'xxxxxxxx' */                                             00460000
/* ca7_ssct = 'CA71'     */                                             00470000
/* ca7_debug = 'N;  '    */                                             00480000
                                                                        00490000
address CA7 command                                                     00500000
say 'rc =' rc                                                           00510000
x = queued()                                                            00520000
say 'queued() =' x                                                      00530000
do i = 1 to x                                                           00540000
/*  Note that the parse function allows for mixed case     */           00550000
  parse pull line                                                       00560000
  line2 = substr(line,2)    /* strip carriage control char */           00570000
  say line2                                                             00580000
end                                                                     00590000
                                                                        00600000
return                                                                  00610000
