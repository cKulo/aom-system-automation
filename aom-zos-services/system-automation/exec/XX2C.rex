/* Rexx */                                                              01650101
/*%Copyright Copyright (c)  2005.  Christian Kulovits  */               01650201
/*%Copyright All Rights Reserved.  */                                   01650301
/*%Copyright Version 01.01  2005.03.15   09:58:27.128707 */             01650401
                                                                        01650500
   Parse Arg String                                                     01650600
                                                                        01650700
   Do Forever                                                           01650800
      p = pos('%', String)                                              01650900
      If p = 0 Then Leave                                               01651000
      XX = substr(String, p+1, 2)                                       01651100
      C = a2e(x2c(XX))                                                  01651200
      String = left(String, p-1) !! C !! substr(String, p+3)            01651300
      End                                                               01651400
                                                                        01651500
   Return String                                                        01651600
