/* REXX */
/*********************************************************************/
/*                                                                   */
/*                                                                   */
/*                      Candle   Corporation                         */
/*                       Copyright (C) 1997-2002                     */
/*                             U.S.A.                                */
/*      All Rights Reserved. Use permissible by license only.        */
/*                                                                   */
/*                     OG/MVS SENUREXX Files                         */
/*                                                                   */
/*    These SENUREXX files serve as models or reference sources for  */
/*    the design and implementation of OG/MVS REXX execs. As they    */
/*    were developed by a variety of users, they may need            */
/*    modification and thorough testing in your environment.         */
/*                                                                   */
/*********************************************************************/
/*                                                                   */
/*                                                                   */
/*   NAME        KOGDFACT                       STATUS    SENUREXX   */
/*                                                                   */
/*   SITE        Candle Corporation             CREATED   96/03/25   */
/*                                                                   */
/*   AUTHOR      Candle Corporation                                  */
/*                                                                   */
/*   FUNCTION                                                        */
/*           Default action exec, for Situation trap table           */
/*           entries which specify or default to SCRIPT=*            */
/*                                                                   */
/*   OPERATION                                                       */
/*           Issue informational WTO command example.                */
/*           Show arguments passed to this exec.                     */
/*           This default example shows an execution path which      */
/*           varies depending on the name of the Situation which     */
/*           has fired (assuming default argument values).           */
/*                                                                   */
/*   PARAMETERS                                                      */
/*           Six default arguments are passed to this exec ONLY      */
/*           when NO ARGn= values are specified in the trap table:   */
/*                                                                   */
/*             ARG1=sitname                                          */
/*             ARG2=timestamp                                        */
/*             ARG3=prestate                                         */
/*             ARG4=currstate                                        */
/*             ARG5=node                                             */
/*             ARG6=threshold                                        */
/*                                                                   */
/*   RET CODES                                                       */
/*           Always returns 0                                        */
/*                                                                   */
/*   EXEC BY     N/A                                                 */
/*                                                                   */
/*   EXECUTES    N/A                                                 */
/*                                                                   */
/*   SYSTEM      OG/MVS                                              */
/*                                                                   */
/*   NOTES                                                           */
/*                                                                   */
/*********************************************************************/
/*                          Change Log                               */
/*                                                                   */
/*   Date    Init.                    Description                    */
/* ---------+-----+------------------------------------------------- */
/* 96/03/25 ! TKH !Created.    QOG2465 Initial release.              */
/*********************************************************************/

/*  Show special processing when first argument is for situation     */
/*  named TestSituation                                              */

If Arg(1) = 'TestSituation' Then
  status=KOGWTACT("KOGDFACT test processing for", Arg(1))
Else
  Address afhost "WTO 'KOGDFACT entered' "

/*  Show each argument that was passed to this default exec          */

Do i=1 to Arg()
  Say 'KOGDFACT ARG'i'='Arg(i)
End

Return 0
