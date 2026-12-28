/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
                                                                        00004000
/*                                                                      00005000
   Function      UCB resource check exit.  Issues an "D U,,,..."        00006000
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
    parse var Resource 'UCB' uuuu                                       00641000
    Resource_state = "STOP"                                             00643000
    rc = REDIRECT("line.", "*")                                         00644000
    "OPER 'D U,,,"uuuu",1' RESP"                                        00645000
/*                                                                      00646000
   D U,,,0190,1                                                         00647000
   IEE457I 14.20.52 UNIT STATUS 986                                     00648000
   UNIT TYPE STATUS        VOLSER     VOLSTATE                          00649000
   0190 SCTC A                                                          00650000
*/                                                                      00660100
   parse var line.4 unit type status                                    00660400
   if unit = uuuu then do                                               00660500
      if left(status,1) = 'A' then Resource_state = "START"             00660600
                              else Resource_state = "STOP"              00660700
      end                                                               00660800
   else do                                                              00660900
      Say ModN !! ": Unit '" !! uuuu !! "' is invalid."                 00661000
      Resource_state = "STOP"                                           00661100
      end                                                               00661200
                                                                        00662000
   End                                                                  00663000
                                                                        00664000
  Return Resource_state                                                 00665000
End                                                                     00666000
                                                                        00667000
/*%INCLUDE AO$ERROR */                                                  00668000
