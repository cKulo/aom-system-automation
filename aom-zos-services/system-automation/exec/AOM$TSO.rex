/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits.  */               00020000
/*%Copyright All Rights Reserved.  */                                   00030000
                                                                        00040000
                                                                        00050000
/*                                                                      00060000
                                                                        00070000
                                                                        00080000
*/                                                                      00090000
/*%INCLUDE AO$EXC */                                                    00100000
/*%INCLUDE AO$TRACE */                                                  00110000
/*%INCLUDE AO$ARG */                                                    00120000
                                                                        00130005
parse upper var arg Function Command                                    00140004
                                                                        00150000
select                                                                  00200000
   when Function = 'LOGON' then do                                      00210000
      call POVISEL 'TSOA', 'TSOA'                                       00220003
      end                                                               00290000
                                                                        00300000
   when Function = 'CMD' then do                                        00310000
      rc = POVISEL('TSOA', 'TSOA')                                      00310103
      if rc <= 4 then do                                                00330003
         call POVIKEY 'CLEAR'                                           00331000
         call POVITYPE 'HERE', Command                                  00332000
         call PressEnter                                                00332102
         end                                                            00332202
      end                                                               00420000
                                                                        00430000
   when Function = 'KEY' then do                                        00431000
      rc = POVISEL('TSOA', 'TSOA')                                      00432000
      if rc <= 4 then do                                                00433000
         call POVIKEY Command                                           00434000
         end                                                            00437000
      end                                                               00438000
                                                                        00439000
   when Function = 'LOGOFF' then do                                     00440000
      end                                                               00450000
                                                                        00460000
   otherwise                                                            00470000
      call INFO "Exec" Src.Exec "does not support function" Function    00480000
   end                                                                  00490000
return                                                                  00500000
                                                                        00510000
                                                                        00510102
PressEnter: procedure                                                   00511202
                                                                        00511302
   call POVIKEY 'ENTER'                                                 00511402
   call 'GLBVGET' 'LINE#'                                               00511506
   do i = 1 to line#                                                    00511602
      call 'GLBVGET' 'LINE'i, 'NOTRUNC'                                 00511706
      line = value('LINE'i)                                             00511802
      select                                                            00511902
         when line = 'READY' then return                                00512002
         when line = '***' then call PressEnter                         00512102
         otherwise do                                                   00512202
            call 'GLBVGET' 'LINE'i, 'NOTRUNC'                           00512306
            queue left(line,132)                                        00512402
            end                                                         00512502
         end                                                            00512602
      end                                                               00512702
   return                                                               00512802
                                                                        00512902
                                                                        00513002
/*%INCLUDE AO$ERROR */                                                  00520000
                                                                        00530000
