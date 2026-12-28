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
                                                                        00130000
parse upper var arg Environment Function Command                        00140000
                                                                        00150000
select                                                                  00160000
   when Function = 'LOGON' then do                                      00170000
      call POVISEL Environment, Environment                             00180000
      end                                                               00190000
                                                                        00200000
   when Function = 'CMD' then do                                        00210000
      rc = POVISEL(Environment, Environment)                            00220000
      if rc <= 4 then do                                                00230000
         call POVIKEY 'CLEAR'                                           00240000
         call POVITYPE 'HERE', Command                                  00250000
         call POVIKEY 'ENTER'                                           00251002
         call GetScreenImage                                            00260002
         end                                                            00270000
      end                                                               00280000
                                                                        00290000
   when Function = 'KEY' then do                                        00300000
      rc = POVISEL(Environment, Environment)                            00310000
      if rc <= 4 then do                                                00320000
         call POVIKEY Command                                           00330000
         call GetScreenImage                                            00331002
         end                                                            00340002
      end                                                               00350000
                                                                        00360000
   when Function = 'LOGOFF' then do                                     00370000
      end                                                               00380000
                                                                        00390000
   otherwise                                                            00400000
      call INFO "Exec" Src.Exec "does not support function" Function    00410000
   end                                                                  00420000
return                                                                  00430000
                                                                        00440000
                                                                        00450000
GetScreenImage: procedure                                               00460002
                                                                        00470000
   call 'GLBVGET' 'LINE#'                                               00490003
   do i = 1 to line#                                                    00500000
      call 'GLBVGET' 'LINE'i, 'NOTRUNC'                                 00510003
      line = value('LINE'i)                                             00511000
      queue left(line,132)                                              00511601
      end                                                               00511900
   return                                                               00512000
                                                                        00512100
                                                                        00512200
/*%INCLUDE AO$ERROR */                                                  00512300
                                                                        00512400
