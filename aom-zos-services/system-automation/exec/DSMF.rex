/* Rexx */                                                              00010002
rc = REDIRECT("line.", "*")                                             00140002
"OPER 'D IPLINFO' RESP"                                                 00150002
do i = 1 to line.0                                                      00160002
   queue line.i                                                         00192402
end                                                                     00192502
