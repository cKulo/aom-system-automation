/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
                                                                        00004000
/*                                                                      00005000
   Function      MPx resource check exit.  Issues an "D U,,,..."        00006000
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
    If verify(Task, Alpha !! Number !! National) <> 0,                  00500000
     ! verify(left(Task,1), Alpha !! National) <> 0,                    00510000
     ! length(Task) > 8,                                                00520000
     ! task = "",                                                       00530000
    then Do                                                             00540000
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
    select                                                              00641000
       when Task = 'MP1' then do                                        00642002
          uuu.1 ='0192'                                                 00642102
          uuu.2 ='0193'                                                 00642202
          end                                                           00642302
       when Task = 'MP2' then do                                        00642402
          uuu.1 ='0196'                                                 00642502
          uuu.2 ='0197'                                                 00642602
          end                                                           00642702
       otherwise                                                        00643000
       end                                                              00644000
    Resource_state = "STOP"                                             00650000
    rc = REDIRECT("line.", "*")                                         00660100
    "OPER 'D U,,,"uuu.1",2' RESP"                                       00660202
/*                                                                      00660300
   D U,,,0192,2                                                         00660402
   IEE457I 14.20.52 UNIT STATUS 986                                     00660500
   UNIT TYPE STATUS        VOLSER     VOLSTATE                          00660600
   0192 SCTC A-BSY                                                      00660702
   0193 SCTC A-SPD                                                      00660802
*/                                                                      00660900
    do j = 4 to line.0 by 1                                             00661002
      parse var line.j unit type status                                 00661202
      if left(status,1) = 'A' then Resource_state = "START"             00661302
      else do                                                           00661402
        Resource_state = "STOP"                                         00661502
        j = line.0                                                      00661602
        end                                                             00661702
      end                                                               00661802
                                                                        00661902
    End                                                                 00720000
                                                                        00730000
  Return Resource_state                                                 00740000
End                                                                     00750000
                                                                        00760000
/*%INCLUDE AO$ERROR */                                                  00770000
