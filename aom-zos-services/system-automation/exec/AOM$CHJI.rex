/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
                                                                        00004000
/*                                                                      00005000
   Function      JES3 Initiator resource check exit.  Scans ASCBs       00006000
                 for JES3 initiators and batch jobs and returns         00007000
                 START or STOP based on the resource status.            00008000
                 This is called by AF/OPERATOR when it needs            00009000
                 to determine the state of the resource                 00010000
                 being managed.                                         00011000
                                                                        00012000
   Operation                                                            00013000
                 If ACTIVE     then return 'START'                      00014000
                 If not ACTIVE then return 'STOP'                       00015000
                                                                        00016000
   Parameters    Resource name                                          00017000
                 Task name                                              00018000
                                                                        00019000
   Returns       START if the resource is active                        00020000
                 STOP  if the resource is inactive                      00030000
                                                                        00040000
*/                                                                      00050000
                                                                        00060000
Do                                                                      00070000
/*%INCLUDE AO$EXC */                                                    00080000
/*%INCLUDE AO$TRACE */                                                  00090000
                                                                        00100000
  True  = (1 == 1)  /* Evaluate Boolean control variables.            */00110000
  False = ^True                                                         00120000
                                                                        00130000
  Process = True  /* False - Terminate processing in this function    */00140000
                  /* True  - Continue  processing in this function    */00150000
                                                                        00160000
  /*                                                                    00170000
   +-------------------------------------------------------------       00180000
   +  Validate program arguments.                                       00190000
   +-------------------------------------------------------------       00200000
  */                                                                    00210000
  If arg() <> 2 then Do                                                 00220000
    Parse source . . ModN .                                             00230000
    Say ModN !! ": Number of parameters invalid."                       00240000
    Process        = False        /* Terminate processing.          */  00250000
    Resource_state = "STOP"       /* Default state.                 */  00260000
    End                                                                 00270000
                                                                        00280000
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
  If Process Then Do                /* If processing is to continue...*/00640000
     Resource_state   = "STOP"                                          00640100
     If length(RxASCB("INIT", "STC")) > 1 Then                          00644300
        Resource_state   = "START"                                      00644400
     If length(RxASCB("*", "JOB")) > 1 Then                             00644500
        Resource_state   = "START"                                      00644600
     End                                                                00644700
                                                                        00644800
  Return Resource_state                                                 00644900
End                                                                     00645000
                                                                        00645100
/*%INCLUDE AO$ERROR */                                                  00646000
