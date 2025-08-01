C NLELEM TO NLELEM.F BY HEVIA
C NLELEM TO NLELEM.F BY HEVIA
C NLELEM TO NLELEM.F BY HEVIA
C NLELEM TO NLELEM.F BY HEVIA
C NLELEM TO NLELEM.F BY HEVIA
      SUBROUTINE NLELEM
      IMPLICIT REAL*8 (A-H, O-Z),  INTEGER*4 (I-N)
      COMMON  / C0B047 /   CCHAR (    1 )
      COMMON  / C0B032 /   NONLAD(    1 )
      COMMON  / C0B048 /   VCHAR (    1 )
      COMMON  / C0B034 /   VNONL (    1 )
      COMMON  / C0B108 /   VOLTK (    7 )
      INCLUDE  'dekspy.ins'
      INCLUDE  'sixty4.ins'
      EQUIVALENCE  ( ID4BRK(1), INL ) ! Carry scalar from SOLVNL to here
      EQUIVALENCE  ( ID4BRK(2),  M2 ) ! Carry scalar from SOLVNL to here
      EQUIVALENCE  ( ID4BRK(3),  D4 ) ! Carry scalar from SOLVNL to here
      EQUIVALENCE  ( ID4BRK(5),  D11 ) ! Pass scalar here back to SOLVNL
      EQUIVALENCE  ( ID4BRK(7),  AZM ) ! Pass scalar here back to SOLVNL
      IF ( IPRSUP .GT. 4 )  THEN   ! If diagnostic printout is desired :
      WRITE (LUNIT6, 2914)  NCHAIN, INL, M2
 2914 FORMAT ( ' Top of  NLELEM.  NCHAIN, INL, M2 =', 3I8 )
      WRITE (LUNIT6, *) '                  ISTEP =',  ISTEP
          ENDIF   ! Terminate 5-line block of possible diagnostic output
      IF ( NCHAIN .NE. 3 )  GO TO 6237 ! If not from INNONL, bypass load
      GO TO 9800 ! Done loading ??? so bypass to exit (back to INNONL)
 6237 ICHMIN = NONLAD(INL)     ! Index for 1st  segment of List-10 curve
      AA = CCHAR(ICHMIN+1)  ! Parameter "a" is "x" of (x,y) of 2nd point
      BB = VCHAR(ICHMIN+1)  ! Parameter "b" is "y" of (x,y) of 2nd point
      CC = CCHAR(ICHMIN+2)  ! Parameter "c" is "x" of (x,y) of 3rd point
      IF ( IPRSUP .GT. 5 )  THEN   ! If diagnostic printout is desired :
      WRITE (LUNIT6, 5834)  AA, BB, CC
 5834 FORMAT ( '               AA, BB, CC =',  1P, 3E14.6  )
      WRITE (LUNIT6, *) '               D4 =',  D4
          ENDIF ! Terminate 5-line block of possible diagnostic printout
      D52 = BB * D4         ! Argument of hyperbolic functions = b * PSI
      D54 = BB * AA * COSHZ ( D52 ) + CC ! Evaluate di/d(PSI) for Newton
      IF ( IPRSUP .GT. 5 )         ! If diagnostic printout is desired :
     1 WRITE (LUNIT6, *) '               D52, D54 =',  D52, D54
      AZM = D54 * DELTA2   ! Required  di/dv  =  di/d(PSI)  *  d(PSI)/dv
      D11 = AA * SINH ( D52 ) + CC * D4   ! i = current flow for flux D4
      IF ( IPRSUP .GT. 4 )         ! If diagnostic printout is desired,
     1 WRITE (LUNIT6, 5238)  D11, AZM            ! display "i" and di/dv
 5238 FORMAT ( ' Exit NLELEM.  D11, AZM =',  1P, 2E14.6 )
 9800 RETURN      ! Pass control back to calling module SOLVNL or INNONL
      END
C NLELEM TO NLELEM.F BY HEVIA
C NLELEM TO NLELEM.F BY HEVIA
C NLELEM TO NLELEM.F BY HEVIA
C NLELEM TO NLELEM.F BY HEVIA
C NLELEM TO NLELEM.F BY HEVIA
