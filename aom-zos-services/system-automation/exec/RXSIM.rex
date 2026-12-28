/* Rexx */                                                              00001000
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00002000
/*%Copyright All Rights Reserved.  */                                   00003000
/*%Copyright Version 01.3  2008.05.19   20:44:15.530106 */              00004000
/*                                                                      00005000
                                                                        00006000
   RXSIM:                                                               00007000
                                                                        00008000
*/                                                                      00019000
                                                                        00019100
/*%INCLUDE AO$EXC */                                                    00019200
/*%INCLUDE AO$TRACE */                                                  00019300
                                                                        00019400
Parse upper arg sim                                                     00019500
Call SetEMCSimCodes                                                     00019700
                                                                        00019800
sim = '0'right(sim,3)                                                   00019900
say emc.sim                                                             00020000
Return                                                                  00020100
                                                                        00020200
SetEMCSimCodes:                                                         00020300
EMC. = 'n/a'                                                            00020400
/* EMC                                                                  00020500
   HIGH PRIORITY */                                                     00021000
EMC.04EC="Over Temperature"                                             00030000
                                                                        00031000
/* MEDIUM PRIORITY */                                                   00040000
EMC.0452="(RA) Trace has been triggered in the other box (SRDF)"        00060000
EMC.0454="(SRDF) Device has been placed in adaptive copy",              00070000
         "write pending mode"                                           00080000
EMC.0460="Dynamic Spare Invoked"                                        00090000
EMC.0463="One of the DA dual initiators went into IMPL MONITOR mode."   00100000
EMC.0465="The resynch process between the MI and M2 has",               00120000
         "started. see 0461."                                           00130000
EMC.04D9="Automatic battery test failed"                                00140000
EMC.0473="An RDF R1 or local mirror device is not ready."               00150000
EMC.0474="A device has become write disabled."                          00160000
EMC.0475="A RDF R2 device is not ready."                                00170000
EMC.04EB="High temperature"                                             00180000
                                                                        00181000
/* LOW PRIORITY */                                                      00190000
EMC.0461="(CA/EA) The MI has successfully resynched with its",          00210000
         "mirror. This usually occurs after a drive replacement",       00220000
         "or in an RDF environment, is posted after the Symmetrix has", 00221000
         "successfully resynched with its remote mirror.",              00222000
         "(RDF) May be due to RDF R2 counters = FFFFFFFF."              00250000
EMC.0462="The M2 has successfully resynched with its mirror."           00260000
EMC.0464="Migration completed for all migration devices"                00270000
EMC.0467="Service processor shutdown !?!?! lt. FLA"                     00271000
EMC.0470="Temperature problem."                                         00280000
EMC.0471="Battery high charge. Most likely a bad battery."              00290000
EMC.0472="The Symmetrix has encountered a power related error."         00300000
EMC.0476="The PC failed to communicate with the DA after specified",    00310000
         "time."                                                        00320000
EMC.0477="The PC failed to call home successfully."                     00330000
EMC.0478="EEPROM cannot be written to, normally seen during",           00340000
         "microcode loads. Do not load code if error is present.",      00350000
         "The director needs to be replaced"                            00351000
EMC.0479="Environmental Cable Missing"                                  00370000
EMC.047A="AC line problems detected."                                   00380000
EMC.047B="High charge missing after 2 minutes after power up or",       00390000
         "Director plugged in without system power up or a clock",      00400000
         "inconsistency"                                                00401000
EMC.047C="Latched alarms present."                                      00410000
EMC.047D="A link failure was detected."                                 00420000
EMC.047E="The link has been re-established after failure (047D)."       00430000
EMC.047F="The PC called home successfully."                             00440000
EMC.0480="Unable to set bits in shared GENCON- I register."             00450000
EMC.04D0="RS232 and Ethernet Dir are different"                         00460000
EMC.04D1="Symmremote connected"                                         00470000
EMC.04D2="Symmremote rejected"                                          00480000
EMC.04D3="Illegal Flexfilter"                                           00490000
EMC.04D4="Symmremote disconnected"                                      00500000
EMC.04D7="Abnormal end to last runs"                                    00510000
EMC.04D8="Excessive Symmwin memory usage"                               00520000
EMC.04DA="The task has an exception"                                    00530000
EMC.04F0="RS232 and Ethernet Dir are different"                         00540000
EMC.04E0="No communication"                                             00550000
EMC.04E1="Failed reading buffer"                                        00560000
EMC.04E2="Error record mismatch"                                        00570000
EMC.04E3="Error record time mismatch"                                   00580000
EMC.04E4="Too many alarms"                                              00590000
EMC.04E5="Failed query MII"                                             00600000
EMC.04E6="MII director not equal to the local director"                 00610000
EMC.04E7="Failed reading an environmental sensor"                       00620000
EMC.04E8="Bad/unrecognized EPO card"                                    00630000
EMC.04E9="ENV reading outside of limits"                                00640000
EMC.04EA="ENV file missing/bad"                                         00650000
EMC.04ED="PC disk full"                                                 00660000
EMC.04EE="Smoke detector Malfunction"                                   00670000
EMC.04EF="PC related problem"                                           00680000
                                                                        00690000
/*                                                                      00700000
Below are the messages generated by Symmwin. If they are checked off in 00710000
the "notify the operator" column then they actually post on the         00720000
channels. If they are checked in the "Dial home upon" column they are   00730000
injected into errsfile.log for call home unless filtered. */            00740000
                                                                        00760000
                                                                        00770000
EMC.0475="RDF device not ready"                                         00780000
EMC.04EB="Temperature"                                                  00790000
EMC.4B6C="DMA Address Error"                                            00800000
EMC.EC3D="Escon hang (could loose Escon path or RDF link)"              00810000
EMC.EC85="R1/R2 CRC error"                                              00820000
EMC.EE90="Mismatch of IMPL- bin between global memory an EEPROM"        00830000
Return                                                                  00831000
                                                                        00840000
/*%INCLUDE AO$ERROR */                                                  00850000
                                                                        00860000
