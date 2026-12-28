/* Rexx */                                                              00010000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020000
/*%Copyright All Rights Reserved.  */                                   00030000
/*                                                                      00040000
   Use this REXX EXEC to define variables in the REXX Shared            00050000
   Variable Pool. A shared variable's value is available to all EXECs   00060000
   running under AF/Operator and is preserved after the EXEC            00070000
   that created it terminates.                                          00080000
                                                                        00090000
   Activities:    START                                                 00100000
                  VPUT                                                  00110000
                  VGET                                                  00120000
                  VDEL                                                  00130000
                  VLIST                                                 00140000
                  TRACE                                                 00150000
*/                                                                      00160000
                                                                        00170000
/*%INCLUDE AO$EXC */                                                    00180000
/*%INCLUDE AO$TRACE */                                                  00190000
/*%INCLUDE AO$ARG */                                                    00200000
                                                                        00210000
parse upper var arg arg1 arg2 .                                         00220000
                                                                        00230000
if arg2 = '.' then arg2 = ''                                            00240000
activity = space(arg1 arg2)                                             00250000
                                                                        00260000
call SYSVGET 'AOSUBSYS'                                                 00270001
call GLBVGET 'AOTEXT', 'AOCONS'                                         00272001
                                                                        00273000
select                                                                  00291300
   when activity = 'START' then do                                      00291400
                                                                        00291500
      "TRAP DEL(AOM$RSVT*)"                                             02240000
                                                                        02250000
      "TRAP ADD(AOM$RSVTLIST)",                                         02446000
       "CMD('"AOSUBSYS" VLIST *CMD')",                                  02447000
       "ACTION('EX AOM$RSVT ''VLIST''')",                               02448000
       "AOTRAP",                                                        02449000
       "LOG",                                                           02450000
       "ENABLE"                                                         02460000
      end                                                               02540000
                                                                        02550000
   when activity = 'VLIST' then do                                      02800000
      parse upper var AOTEXT . "VLIST " variable operands               02810001
/*    "SHOW RSVS ("variable")" operands */                              02820000
      rc = AFSHOW("SHOW RSVS ("variable")" operands)                    02821000
      if rc = 0 then do                                                 02822000
         do i = 1 to AFSHOW.0                                           02822100
            parse var AFSHOW.i 'š' msgid . '=' data                     02822200
            select                                                      02822300
               when msgid = 'AOP0767' then do                           02822400
                  line = '  'data                                       02822500
                  if pos('NODATA',operands) > 0 then say line           02822600
                  end                                                   02822700
               when msgid = 'AOP0768' then do                           02822800
                  if length(line) > 32 then line = left(line,32)'+'     02822900
                  line = overlay(data, line, 36)                        02823000
                  say line                                              02823100
                  queue line                                            02823200
                  end                                                   02823300
               otherwise                                                02823400
               say AFSHOW.i                                             02823500
               queue AFSHOW.i                                           02823600
               end                                                      02823700
            end                                                         02823800
         end                                                            02823900
      say "VLIST completed with rc "rc                                  02824000
      queue "VLIST completed with rc "rc                                02824100
      mlw = 'This is the Label Line Text'                               02824200
      mlw0 = queued()                                                   02824300
      rc = GLBVPUT("mlw", "mlw0")                                       02824400
      do i = 1 to queued()                                              02824500
         interpret "parse pull mlw"i                                    02824600
         rc = GLBVPUT("mlw"i)                                           02824700
         end                                                            02824800
      "MLWTO mlw CONSOLE("AOCONS") MSGID(!AOM000I)"                     02824900
                                                                        02825000
      end                                                               02825100
                                                                        02826000
   otherwise                                                            02873000
      call INFO "Exec" Src.Exec "does not support activity" activity    02874000
   end                                                                  02875000
                                                                        02876000
return                                                                  02877000
                                                                        02878000
/*%INCLUDE AO$ERROR */                                                  02879000
                                                                        02880000
