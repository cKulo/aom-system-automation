/* Rexx */                                                              00010000
/*%Copyright Copyright (c)  2005.  Christian Kulovits  */               00011000
/*%Copyright All Rights Reserved.  */                                   00012000
/*%Copyright Version 01.05  2005.03.17   12:24:27.731375 */             00013005
Numeric digits 12                                                       00020000
Parse Arg s                                                             00030000
                                                                        00040003
s = e2a(s)                                                              00041005
original_length = length(s)                                             00050000
r = original_length // 64                                               00060000
Select                                                                  00070000
   When r > 56 Then s = s !! '80'x !! copies('00'x, 119 - r )           00080000
   When r < 56 Then s = s !! '80'x !! copies('00'x, 55 - r )            00090000
   When r = 56 Then s = s !! '80'x !! copies('00'x, 63 )                00100000
   Otherwise                                                            00101000
   End                                                                  00110000
                                                                        00120000
s = s''reverse(d2c(original_length*8,8))                                00130005
                                                                        00140000
a ='67452301'x                                                          00150000
b ='efcdab89'x                                                          00160000
c ='98badcfe'x                                                          00170000
d ='10325476'x                                                          00180000
                                                                        00190000
Do i = 0 for length(s)/64                                               00200000
                                                                        00210000
   m.0 = c2d(reverse(substr(s, i*64+1, 4)))                             00220000
   m.1 = c2d(reverse(substr(s, i*64+5, 4)))                             00230000
   m.2 = c2d(reverse(substr(s, i*64+9, 4)))                             00240000
   m.3 = c2d(reverse(substr(s, i*64+13, 4)))                            00250000
   m.4 = c2d(reverse(substr(s, i*64+17, 4)))                            00260000
   m.5 = c2d(reverse(substr(s, i*64+21, 4)))                            00270000
   m.6 = c2d(reverse(substr(s, i*64+25, 4)))                            00280000
   m.7 = c2d(reverse(substr(s, i*64+29, 4)))                            00290000
   m.8 = c2d(reverse(substr(s, i*64+33, 4)))                            00300000
   m.9 = c2d(reverse(substr(s, i*64+37, 4)))                            00310000
   m.10= c2d(reverse(substr(s, i*64+41, 4)))                            00320000
   m.11= c2d(reverse(substr(s, i*64+45, 4)))                            00330000
   m.12= c2d(reverse(substr(s, i*64+49, 4)))                            00340000
   m.13= c2d(reverse(substr(s, i*64+53, 4)))                            00350000
   m.14= c2d(reverse(substr(s, i*64+57, 4)))                            00360000
   m.15= c2d(reverse(substr(s, i*64+61, 4)))                            00370000
                                                                        00380000
   aa = a                                                               00390000
   bb = b                                                               00400000
   cc = c                                                               00410000
   dd = d                                                               00420000
                                                                        00430000
   a = add(b, rlc(c2d(a) + f(b, c, d) + m.0  + 3614090360, 7))          00440000
   d = add(a, rlc(c2d(d) + f(a, b, c) + m.1  + 3905402710,12))          00450000
   c = add(d, rlc(c2d(c) + f(d, a, b) + m.2  +  606105819,17))          00460000
   b = add(c, rlc(c2d(b) + f(c, d, a) + m.3  + 3250441966,22))          00470000
   a = add(b, rlc(c2d(a) + f(b, c, d) + m.4  + 4118548399, 7))          00480000
   d = add(a, rlc(c2d(d) + f(a, b, c) + m.5  + 1200080426,12))          00490000
   c = add(d, rlc(c2d(c) + f(d, a, b) + m.6  + 2821735955,17))          00500000
   b = add(c, rlc(c2d(b) + f(c, d, a) + m.7  + 4249261313,22))          00510000
   a = add(b, rlc(c2d(a) + f(b, c, d) + m.8  + 1770035416, 7))          00520000
   d = add(a, rlc(c2d(d) + f(a, b, c) + m.9  + 2336552879,12))          00530000
   c = add(d, rlc(c2d(c) + f(d, a, b) + m.10 + 4294925233,17))          00540000
   b = add(c, rlc(c2d(b) + f(c, d, a) + m.11 + 2304563134,22))          00550000
   a = add(b, rlc(c2d(a) + f(b, c, d) + m.12 + 1804603682, 7))          00560000
   d = add(a, rlc(c2d(d) + f(a, b, c) + m.13 + 4254626195,12))          00570000
   c = add(d, rlc(c2d(c) + f(d, a, b) + m.14 + 2792965006,17))          00580000
   b = add(c, rlc(c2d(b) + f(c, d, a) + m.15 + 1236535329,22))          00590000
                                                                        00600000
   a = add(b, rlc(c2d(a) + g(b, c, d) + m.1  + 4129170786, 5))          00610001
   d = add(a, rlc(c2d(d) + g(a, b, c) + m.6  + 3225465664, 9))          00620001
   c = add(d, rlc(c2d(c) + g(d, a, b) + m.11 + 643717713,14))           00630000
   b = add(c, rlc(c2d(b) + g(c, d, a) + m.0  + 3921069994,20))          00640001
   a = add(b, rlc(c2d(a) + g(b, c, d) + m.5  + 3593408605, 5))          00650001
   d = add(a, rlc(c2d(d) + g(a, b, c) + m.10 + 38016083, 9))            00660000
   c = add(d, rlc(c2d(c) + g(d, a, b) + m.15 + 3634488961,14))          00670000
   b = add(c, rlc(c2d(b) + g(c, d, a) + m.4  + 3889429448,20))          00680001
   a = add(b, rlc(c2d(a) + g(b, c, d) + m.9  + 568446438, 5))           00690001
   d = add(a, rlc(c2d(d) + g(a, b, c) + m.14 + 3275163606, 9))          00700000
   c = add(d, rlc(c2d(c) + g(d, a, b) + m.3  + 4107603335,14))          00710001
   b = add(c, rlc(c2d(b) + g(c, d, a) + m.8  + 1163531501,20))          00720000
   a = add(b, rlc(c2d(a) + g(b, c, d) + m.13 + 2850285829, 5))          00730000
   d = add(a, rlc(c2d(d) + g(a, b, c) + m.2  + 4243563512, 9))          00740000
   c = add(d, rlc(c2d(c) + g(d, a, b) + m.7  + 1735328473,14))          00750000
   b = add(c, rlc(c2d(b) + g(c, d, a) + m.12 + 2368359562,20))          00760000
                                                                        00770000
   a = add(b, rlc(c2d(a) + h(b, c, d) + m.5  + 4294588738, 4))          00780001
   d = add(a, rlc(c2d(d) + h(a, b, c) + m.8  + 2272392833,11))          00790001
   c = add(d, rlc(c2d(c) + h(d, a, b) + m.11 + 1839030562,16))          00800000
   b = add(c, rlc(c2d(b) + h(c, d, a) + m.14 + 4259657740,23))          00810000
   a = add(b, rlc(c2d(a) + h(b, c, d) + m.1  + 2763975236, 4))          00820001
   d = add(a, rlc(c2d(d) + h(a, b, c) + m.4  + 1272893353,11))          00830001
   c = add(d, rlc(c2d(c) + h(d, a, b) + m.7  + 4139469664,16))          00840001
   b = add(c, rlc(c2d(b) + h(c, d, a) + m.10 + 3200236656,23))          00850000
   a = add(b, rlc(c2d(a) + h(b, c, d) + m.13 + 681279174, 4))           00860000
   d = add(a, rlc(c2d(d) + h(a, b, c) + m.0  + 3936430074,11))          00870001
   c = add(d, rlc(c2d(c) + h(d, a, b) + m.3  + 3572445317,16))          00880001
   b = add(c, rlc(c2d(b) + h(c, d, a) + m.6  + 76029189,23))            00890001
   a = add(b, rlc(c2d(a) + h(b, c, d) + m.9  + 3654602809, 4))          00900001
   d = add(a, rlc(c2d(d) + h(a, b, c) + m.12 + 3873151461,11))          00910000
   c = add(d, rlc(c2d(c) + h(d, a, b) + m.15 + 530742520,16))           00920000
   b = add(c, rlc(c2d(b) + h(c, d, a) + m.2  + 3299628645,23))          00930001
                                                                        00940000
   a = add(b, rlc(c2d(a) + i(b, c, d) + m.0  + 4096336452, 6))          00950001
   d = add(a, rlc(c2d(d) + i(a, b, c) + m.7  + 1126891415,10))          00960001
   c = add(d, rlc(c2d(c) + i(d, a, b) + m.14 + 2878612391,15))          00970000
   b = add(c, rlc(c2d(b) + i(c, d, a) + m.5  + 4237533241,21))          00980001
   a = add(b, rlc(c2d(a) + i(b, c, d) + m.12 + 1700485571, 6))          00990000
   d = add(a, rlc(c2d(d) + i(a, b, c) + m.3  + 2399980690,10))          01000001
   c = add(d, rlc(c2d(c) + i(d, a, b) + m.10 + 4293915773,15))          01010000
   b = add(c, rlc(c2d(b) + i(c, d, a) + m.1  + 2240044497,21))          01020001
   a = add(b, rlc(c2d(a) + i(b, c, d) + m.8  + 1873313359, 6))          01030001
   d = add(a, rlc(c2d(d) + i(a, b, c) + m.15 + 4264355552,10))          01040000
   c = add(d, rlc(c2d(c) + i(d, a, b) + m.6  + 2734768916,15))          01050001
   b = add(c, rlc(c2d(b) + i(c, d, a) + m.13 + 1309151649,21))          01060000
   a = add(b, rlc(c2d(a) + i(b, c, d) + m.4  + 4149444226, 6))          01070001
   d = add(a, rlc(c2d(d) + i(a, b, c) + m.11 + 3174756917,10))          01080000
   c = add(d, rlc(c2d(c) + i(d, a, b) + m.2  + 718787259,15))           01090001
   b = add(c, rlc(c2d(b) + i(c, d, a) + m.9  + 3951481745,21))          01100001
                                                                        01110000
   a = add(aa, a)                                                       01120000
   b = add(bb, b)                                                       01130000
   c = add(cc, c)                                                       01140000
   d = add(dd, d)                                                       01150000
   End                                                                  01160000
                                                                        01170000
Return lower(c2x(reverse(a)) !! ,                                       01180002
             c2x(reverse(b)) !! ,                                       01190002
             c2x(reverse(c)) !! ,                                       01200002
             c2x(reverse(d)))                                           01210002
                                                                        01220000
add: Return d2c(c2d(arg(1)) + c2d(arg(2)),4)                            01230000
not: Return bitxor(arg(1),,'ff'x)                                       01240000
f: Return c2d(bitor(bitand(arg(1),arg(2)),bitand(not(arg(1)),arg(3))))  01250000
g: Return c2d(bitor(bitand(arg(1),arg(3)),bitand(not(arg(3)),arg(2))))  01260000
h: Return c2d(bitxor(bitxor(arg(1),arg(2)),arg(3)))                     01270000
i: Return c2d(bitxor(arg(2),bitor(arg(1),not(arg(3)))))                 01280000
                                                                        01290000
rlc: Procedure                                                          01300000
   Parse Arg real, shift                                                01310000
   bits=x2b(d2x(real,8))                                                01320000
   Return x2c(b2x(substr(bits,1 + shift)substr(bits,1,shift)))          01330000
                                                                        01340000
alphabet: Procedure                                                     01350000
   return 'abcdefghijklmnopqrstuvwxyz'                                  01360000
                                                                        01370000
lower: Procedure                                                        01380000
parse arg s, p, q, pad                                                  01390000
if s = '' then return ''                                                01400000
if arg()=1 then return translate(s,alphabet(),translate(alphabet()))    01410000
if p = '' then p=1                                                      01420000
if q = '' then q=length(s)                                              01430000
if pad = '' then pad = ' '                                              01440000
prefix = substr(s,1,p-1,pad)                                            01450000
suffix = substr(s,1+q)                                                  01460000
low = translate(substr(s,p,q-p+1,pad),alphabet(),translate(alphabet())) 01470000
return prefix''low''suffix                                              01480000
/* test: lower() = '' */                                                01490000
/* test: lower('T')       = 't'       */                                01500000
/* test: lower('Toby123') = 'toby123' */                                01510000
/* test: lower('TOBY123',2) = 'Toby123' */                              01520000
/* test: lower('TOBY123',1,1) = 'tOBY123' */                            01530000
/* test: lower('toby123',1,1) = 'toby123' */                            01540000
/* test: lower('TOBY123',3,4) = 'TOby123' */                            01550000
/* test: lower('TOBY123',3,9) = 'TOby123  ' */                          01560000
/* test: lower('TOBY123',3,9,'.') = 'TOby123..' */                      01570000
                                                                        01580000
/* test: md5('') = "d41d8cd98f00b204e9800998ecf8427e" */                01590000
/* test: md5('message digest')='f96b697d7cb7938d525a2f31aaf161d0'*/     01600000
/* test:                                                                01610000
md5("abcdefghijklmnopqrstuvwxyz")="c3fcd3d76192e4007dfb496cca67e13b"*/  01620000
/* test:                                                                01630000
md5("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789")="d01640000
174ab98d277d9f5a5611c2c9f419d9f"*/                                      01650000
/* test:                                                                01660000
md5("123456789012345678901234567890123456789012345678901234567890123456701670000
8901234567890")="57edf4a22be3c955ac49da2e2107b67a"*/                    01680000
                                                                        01690000
