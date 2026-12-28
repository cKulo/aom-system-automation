/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.7  2006.01.24   18:39:27.622227 */              00003106
                                                                        00004000
/*                                                                      00005000
   Function      VTAM resource check exit.  Issues an "D NET,E,ID=..."  00006000
                 command on the resource name and returns either        00007000
                 START or STOP based on the resource status.            00008000
                 This is called by AF/OPERATOR when it needs to         00009000
                 determine the state of the resource being managed.     00010000
                                                                        00020000
   Operation                                                            00030000
                 If ACTIVE     then return 'START'                      00040000
                 If not ACTIVE then return 'STOP'                       00050000
                                                                        00060000
   Parameters    Resource name                                          00070000
                 Task name                                              00080000
                                                                        00090000
   Returns        START if the resource is active                       00100000
                  STOP  if the resource is inactive                     00110000
                                                                        00120000
*/                                                                      00130000
                                                                        00140000
Do                                                                      00150000
/*%INCLUDE AO$EXC */                                                    00160000
/*%INCLUDE AO$TRACE */                                                  00170000
                                                                        00180000
  True  = (1 == 1)  /* Evaluate Boolean control variables.            */00190000
  False = ^True                                                         00200000
                                                                        00210000
  Process = True  /* False - Terminate processing in this function    */00220000
                  /* True  - Continue  processing in this function    */00230000
                                                                        00240000
  /*                                                                    00250000
   +-------------------------------------------------------------       00260000
   +  Validate program arguments.                                       00270000
   +-------------------------------------------------------------       00280000
  */                                                                    00290000
  If arg() <> 2 then Do                                                 00300000
    Parse source . . ModN .                                             00310000
    Say ModN !! ": Number of parameters invalid."                       00320000
    Process        = False        /* Terminate processing.          */  00330000
    Resource_state = "STOP"       /* Default state.                 */  00340000
    End                                                                 00350000
                                                                        00360000
  If Process then Do                                                    00370000
      /*                                                                00380000
       +---------------------------------------------------------       00390000
       +  Retrieve the resource and task name from program              00400000
       +  arguments.                                                    00410000
       +---------------------------------------------------------       00420000
      */                                                                00430000
    Parse upper arg Resource ., Task .                                  00440000
                                                                        00450000
    Alpha    = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"                             00460000
    Number   = "0123456789"                                             00470000
    National = "õ#$"                                                    00480000
                                                                        00490000
    If Task = 'NET' Then Do                                             00491004
       If left(Resource,4) = 'NET#' Then Resource = substr(Resource,5)  00491104
       If left(Resource,4) = 'NETõ' Then Resource = substr(Resource,5)  00491205
       End                                                              00491305
    Else Do                                                             00491405
       Resource = Task                                                  00492003
       Task = 'NET'                                                     00493003
       End                                                              00494003
    If verify(Task, Alpha !! Number !! National) <> 0,                  00500000
     ! verify(left(Task,1), Alpha !! National) <> 0,                    00510000
     ! length(Task) > 8,                                                00520000
     ! task = "",                                                       00530000
    Then Do                                                             00540003
      Parse source . . ModN .                                           00550000
      Say ModN !! ": Task name '" !! Task !! "' is invalid."            00560000
      Process          = False    /* Terminate processing */            00570000
      Resource_state   = "STOP"   /* Default state */                   00580000
      End                                                               00590000
                                                                        00600000
    Drop Alpha Number National                                          00610000
    End                                                                 00620000
                                                                        00630000
  If Process then do                /* If processing is to continue...*/00640000
    Resource_state = "STOP"                                             00650000
    call SYSVGET('AOSYSID')                                             00660000
    AOM.VTAM.AOSYSID.Status = 'N/A'                                     00660102
    rc =SHARVGET("SYSTEM","AOM.VTAM.")                                  00660201
    if AOM.VTAM.AOSYSID.Status = 'STARTED' then do                      00661001
      rc = REDIRECT("line.", "*")                                       00670001
      "OPER 'RO "aosysid",D "Task",ID="Resource"' RESP"                 00680003
      do j = 1 to line.0 by 1                                           00690001
        parse var line.j msgid text                                     00700001
        select                                                          00710001
                                                                        00720001
          when msgid = 'IST486I' then do                                00730001
            parse var text "STATUS= " status ", DESIRED STATE= " dstatus00740001
            status = left(status,5)                                     00741006
            select                                                      00750001
              when status = 'CONCT' then Resource_state = "START"       00760001
              when status = 'ACTIV' then Resource_state = "START"       00770001
              when status = 'ACT/S' then Resource_state = "START"       00780001
              otherwise                                                 00790001
              Resource_state = "STOP"                                   00800001
              end                                                       00810001
            j = line.0                                                  00820001
            end                                                         00830001
                                                                        00840001
          when msgid = 'IST453I' then do                                00850001
            Resource_state = "STOP"                                     00860001
            j = line.0                                                  00870001
            end                                                         00880001
          otherwise                                                     00890001
          end                                                           00900001
        end                                                             00910001
      end                                                               00911001
                                                                        00920000
    End                                                                 00930000
                                                                        00940000
  Return Resource_state                                                 00950000
End                                                                     00960000
                                                                        00970000
/*%INCLUDE AO$ERROR */                                                  00980000
