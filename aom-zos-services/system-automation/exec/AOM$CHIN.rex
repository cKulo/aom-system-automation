/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
                                                                        00004000
/*                                                                      00005000
   Function      IPL resource check exit.                               00006000
                 This is called by AF/OPERATOR when it needs to         00009000
                 determine the state of the resource being managed.     00010000
                                                                        00020000
   Operation     Gets RSV Variable AOM.Resource.aosysid.Status.         00030004
                 If START SUCCESS then return 'START'                   00040008
                                  Else return 'STOP'                    00050008
                                                                        00060000
   Parameters    Resource name                                          00070000
                 Task name                                              00080000
                                                                        00090000
   Returns       START if the resource is active                        00100000
                 STOP  if the resource is inactive                      00110000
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
    Parse upper arg ResourceName ., Task .                              00440002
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
    Resource_state = "STOP"                                             00650000
    AOM.Resource.ResourceName.Status = "N/A"                            00660102
    rc = SHARVGET("SYSTEM","AOM.Resource."ResourceName".")              00660207
    if value("AOM.Resource."ResourceName".Status") = 'START SUCCESS',   00660306
    then do                                                             00660406
      Resource_state = "START"                                          00660500
      End                                                               00790000
    End                                                                 00791000
                                                                        00800000
  Return Resource_state                                                 00810000
End                                                                     00820000
                                                                        00830000
/*%INCLUDE AO$ERROR */                                                  00840000
