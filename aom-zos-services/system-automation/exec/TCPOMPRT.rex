/* Rexx */                                                              00010001
/*%Copyright Copyright (c) 1998.  Christian Kulovits  */                00020001
/*%Copyright All Rights Reserved.  */                                   00030001
/*%Copyright Version 01.4  2007.09.04   09:58:57.504217 */              00031003
/*                                                                      00040001
<help>                                                                  00050001
                                                                        00060001
TCPOMPRT                                                                00070001
                                                                        00080001
Introduction                                                            00090001
                                                                        00100001
   OMPROUTE implements the OSPF protocol described in RFC 1583 (OSPF    00110001
   Version 2), the OSPF subagent protocol described in RFC 1850, and    00120001
   the RIP protocols described in RFC 1058 (RIP Version 1) and in RFC   00130001
   1723 (RIP Version 2). It provides an alternative to the static       00140001
   TCP/IP gateway definitions. The MVS host running with OMPROUTE       00150001
   becomes an active OSPF, RIP router, or in a TCP/IP network. Either   00160001
   or both of these routing protocols can be used to dynamically        00170001
   maintain the host routing table.  For example, OMPROUTE can detect   00180001
   when a route is created, is temporarily unavailable, or if a more    00190001
   efficient route exists.  If both OSPF and RIP protocols are used     00200001
   simultaneously, OSPF routes will be preferred over RIP routes to     00210001
   the same destination.                                                00220001
                                                                        00230001
                                                                        00240001
Activities and Qualifiers                                               00250001
                                                                        00260001
   none               This Resource is managed by the TCPIP STC using   00270001
                      the AUTOLOG facility (see SYS1.TCPPARMS(TCPIP) )  00280001
                                                                        00290001
                                                                        00300001
Available Operator Commands                                             00310001
                                                                        00320001
   STOP  TCPOMPRT                                                       00330001
                                                                        00340001
   MODIFY TCPOMPRT,KILL                                                 00350001
                  ,RECONFIG                                             00360001
                  ,ROUTESA= [ ENABLE | DISABLE ]                        00370001
                  ,OSPF,WEIGHT,NAME=name,COST=cost                      00380001
                  ,TRACE= [0|1|2]                                       00390001
                  ,DEBUG= [0|1|2|3|4]                                   00400001
                  ,SADEBUG= [0|1]                                       00410001
                                                                        00420001
   D TCPIP,,OMPRoute,OSPF,LIST,ALL                                      00430001
                               AREAS                                    00440003
                               InterFaceS                               00450001
                               NeighBoRS                                00460001
                               NBMA                                     00470001
                               NeighBoRS                                00471003
                               VLINKS                                   00480003
                                                                        00490001
                                                                        00500001
                               LSA,LSTYPE=ls_type,LSID=lsid,            00510001
                                   ORIGinator=ad_router,AREAID=area_id  00520001
                          AREASUM                                       00530003
                          EXTERNAL                                      00531003
                          DATABASE [,AREAID=area_id]                    00540003
                          DBSIZE                                        00541003
                          InterFace [,NAME=if_name]                     00542003
                          NeighBoR [,IPADDR=ip_addr]                    00543003
                          ROUTERS                                       00544003
                          STATiStic                                     00550003
                                                                        00560001
                     RIP,LIST,ALL                                       00570001
                             ,InterFace                                 00580001
                             ,ACCEPTED                                  00590001
                                                                        00600001
                        ,InterFace [,NAME=if_names]                     00610001
                                                                        00620001
                                                                        00630001
                     RTTABLE [,DEST=ip_addr]                            00640001
                                                                        00650001
                                                                        00660001
 mfg Kulovits / ITSOC                                                   00670002
                                                                        00680001
</help>                                                                 00690001
*/                                                                      00700001
/*%INCLUDE AO$EXC */                                                    00710001
/*%INCLUDE AO$TRACE */                                                  00720001
/*%INCLUDE AO$ARG */                                                    00730001
                                                                        00740001
Parse Upper Var Arg arg1 arg2 .                                         00750001
                                                                        00760001
If arg2 = '.' Then arg2 = ''                                            00770001
activity = space(arg1 arg2)                                             00780001
                                                                        00790001
Select                                                                  00800001
/*%INCLUDE AO$HELP */                                                   00810001
   Otherwise                                                            00820001
/*%INCLUDE AO$EVENT */                                                  00830001
   End                                                                  00840001
/*%INCLUDE AO$INFO */                                                   00850001
Return                                                                  00860001
                                                                        00870001
/*%INCLUDE AO$ERROR */                                                  00880001
                                                                        00890001
