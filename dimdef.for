      SUBROUTINE DIMDEF ( LSIZE, NCHAIN )
      IMPLICIT REAL*8 (A-H, O-Z),  INTEGER*4 (I-N)                              
      DIMENSION  LSIZE(50)
      IF ( NCHAIN  .NE.   0 )   GO TO 2000
      LSIZE( 1)  =     252
      LSIZE( 2)  =     300
      LSIZE( 3)  =     500
      LSIZE( 4)  =      50
      LSIZE( 5)  =    2500
      LSIZE( 6)  =      40
      LSIZE( 7)  =     700
      LSIZE( 8)  =    1750
      LSIZE( 9)  =      75
      LSIZE(10)  =     160
      LSIZE(11)  =      50
      LSIZE(12)  =      50
      LSIZE(13)  =    5000
      LSIZE(14)  =      20
      LSIZE(15)  =    3600
      LSIZE(16)  =      40
      LSIZE(17)  =       4
      LSIZE(18)  =       5
      LSIZE(19)  =    1600
      LSIZE(20)  =     860
      LSIZE(21)  =     100
      LSIZE(22)  =     350
      LSIZE(23)  =    4000
      LSIZE(24)  =       3
      LSIZE(25)  =     400
      LSIZE(26)  =      84
      LSIZE(27)  =      26
      LSIZE(28)  =    7000
      LSIZE(29)  =       1
      LSIZE(30)  =       2
      LSIZE(31)  =      10
      N7 = 31 + 1
      LSIZE(N7)  =     79880
      RETURN
 2000 IF ( NCHAIN  .NE.  20 )   GO TO 2100
      LSIZE( 1)  =      23
      LSIZE( 2)  =    4000
      LSIZE( 3)  =       1
      LSIZE( 4)  =     252
      LSIZE( 5)  =       0
      LSIZE( 6)  =   80000
      LSIZE( 7)  =      29
      LSIZE( 8)  =       1
      RETURN
 2100 IF ( NCHAIN  .NE.  21 )   GO TO 2300
      LSIZE( 1)  =      13
      LSIZE( 2)  =    5000
      RETURN
 2300 IF ( NCHAIN  .NE.  23 )   GO TO  900
      LSIZE( 1)  =      71
      LSIZE( 2)  =     742
      RETURN
  900 IF ( NCHAIN  .NE.   9 )   GO TO 2500
      LSIZE( 1)  =       1
      LSIZE( 2)  =     252
      LSIZE( 3)  =      23
      LSIZE( 4)  =    4000
      LSIZE( 5)  =      52
      LSIZE( 6)  =     200
      LSIZE( 7)  =       4
      LSIZE( 8)  =      50
      RETURN
 2500 IF ( NCHAIN  .NE.  25 )   GO TO 2600
      LSIZE( 1)  =       9
      LSIZE( 2)  =      75
      LSIZE( 3)  =      71
      LSIZE( 4)  =      56
      LSIZE( 5)  =      73
      LSIZE( 6)  =      57
      RETURN
 2600 IF ( NCHAIN  .NE.  26 )   GO TO 2700
      LSIZE( 1)  =       9
      LSIZE( 2)  =      75
      RETURN
 2700 IF ( NCHAIN  .NE.  27 )   GO TO 2800
      LSIZE( 1)  =       9
      LSIZE( 2)  =      75
      RETURN
 2800 IF ( NCHAIN  .NE.  28 )   GO TO 9900
      LSIZE( 1)  =      74
      LSIZE( 2)  =       5
      RETURN
 9900 CONTINUE
      RETURN
      END
