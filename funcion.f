C
C THESE SUBROUTINES ARE CALLED FROM FGNMOD. THEY ARE PART OF FGNMOD.F
C THEY ARE SEPARATED IN A INDEPENDENT FILE FUNCION.F TO GENERATE A
C FUNCION.DLL TO SHOW HOW A DLL CAN BE GENERATED AND CALLED FROM MODELS
C
CCCCCC
      FUNCTION finvert(arg)
      IMPLICIT REAL*8 (A-H, O-Z),  INTEGER*4 (I-N)
      DIMENSION  arg(100)
      DIMENSION X(10,10)
      CHARACTER*80 text80  ! Buffer used to assemble messages for output
      CONTINUE !-------------------------------------------------------!
      CONTINUE ! This sample foreign model could be used in a model    !
      CONTINUE ! as follows:                                           !
      CONTINUE !                                                       !
      CONTINUE !   MODEL anyname                                       !
      CONTINUE !   INPUT ...                                           !
      CONTINUE !   VAR a[1..n*n]...                                    !
      CONTINUE !   ...                                                 !
      CONTINUE !   MODEL inver FOREIGN inverse                         !
      CONTINUE !   -- the preceding line declares foreign model        !
      CONTINUE !   "inverse"                                           !
      CONTINUE !   -- "inver" is the local name of the foreign model   !
      CONTINUE !   -- "inverse" is the identifier used for that        !
      CONTINUE !   --  foreign model in the user-modifiable            !
      CONTINUE !   --  MODELS interface routine "fgnmod"               !
      CONTINUE !   ...                                                 !
      CONTINUE !   EXEC                                                !
      CONTINUE !    ...                                                !
      CONTINUE !-------------------------------------------------------!
      text80 = 'Executing model "inverse".'   ! Assemble output mes
c      CALL OUTSIX( text80, 80 )     ! Send text80 (arg 1) to ATP listing
      n=arg(1)
C  COPY VECTOR INTO MATRIX
      K=1
      DO 100 I=1,N
      DO 100 J=1,N
      K=K+1
      X(I,J)=arg(K)
 100  CONTINUE
      DO 1020 K=1,N
         B=1.0/X(K,K)
         X(K,K)=1.0
         DO 1000 I=1,N
 1000    X(I,K)=X(I,K)*B
         DO 1020 I=1,N
            IF(I.NE.K) THEN
               B=X(K,I)
               X(K,I)=0.0
               DO 1010 J=1,N
 1010          X(J,I)=X(J,I)-X(J,K)*B
            ENDIF
 1020 CONTINUE
      K=0
C COPY MATRIX TO OUTPUT VECTOR
      DO I=1,N
      DO J=1,N
      K=K+1
      arg(K)=X(I,J)
      ENDDO
      ENDDO
      FINVERT=N*N
      RETURN
      END
C
C
C
      FUNCTION EGAUSS(arg)
      IMPLICIT REAL*8 (A-H, O-Z),  INTEGER*4 (I-N)
      DIMENSION  arg(100)
      DIMENSION A(10,10),X(10)
      CHARACTER*80 text80  ! Buffer used to assemble messages for output
      CONTINUE !-------------------------------------------------------!
      CONTINUE ! THE FUNCTION CAN BE USED AS FOLLOW:
      CONTINUE !C SOLUTION[1..N+1]:= EGAUSS(N,MATRIX[1..N*N+N])
      CONTINUE !
      CONTINUE !MODEL solve
      CONTINUE !FUNCTION egauss FOREIGN egauss {ixarg:100}
      CONTINUE ! VAR arg[1..12]
      CONTINUE ! VAR x[1..4]
      CONTINUE !EXEC
      CONTINUE !if t=0 then
      CONTINUE ! arg[1]:=1.0
      CONTINUE ! arg[2]:=4.0
      CONTINUE ! arg[3]:=1.0
      CONTINUE ! arg[4]:=1.0
      CONTINUE ! arg[5]:=6.0
      CONTINUE ! arg[6]:=-1.0
      CONTINUE ! arg[7]:=2.0
      CONTINUE ! arg[8]:=-1.0
      CONTINUE ! arg[9]:=2.0
      CONTINUE ! arg[10]:=7.0
      CONTINUE ! arg[11]:=13.0
      CONTINUE ! arg[12]:=5.0
      CONTINUE !endif
      CONTINUE !x[1..4]:=egauss(3,arg[1..12])
      CONTINUE !  write('x',x[1],x[2],x[3],x[4])
      CONTINUE !ENDEXEC
      CONTINUE !ENDMODEL
      CONTINUE !USE solve AS solve
      CONTINUE !ENDUSE
      CONTINUE !ENDMODELS
      CONTINUE !-------------------------------------------------------!
      text80 = 'Executing model "egauss".'   ! Assemble output mes
c      CALL OUTSIX( text80, 80 )     ! Send text80 (arg 1) to ATP listing
      N=ARG(1)
C  COPY VECTOR TO MATRIX
      K=1
      DO I=1,N
      DO J=1,N
      K=K+1
      A(I,J)=ARG(k)
      ENDDO
      ENDDO
      K=N*N+1
      DO I=1,N
      K=K+1
      A(I,N+1)=ARG(K)
      ENDDO
      DO I=1,N
      ENDDO
      M=N+1
      L=N-1
      DO K=1,L
      JJ=K
      BIG=DABS(A(K,K))
      KP1=K+1
      DO I=KP1,N
      AB=DABS(A(I,K))
      IF(BIG.LT.AB)THEN
      BIG=AB
      JJ=I
      ENDIF
      CONTINUE
      ENDDO
      IF(JJ.NE.K)THEN
      DO J=K,M
      TEMP=A(JJ,J)
      A(JJ,J)=A(K,J)
      A(K,J)=TEMP
      ENDDO
      ENDIF
      DO I=KP1,N
      QUOT=A(I,K)/A(K,K)
      DO J=KP1,M
      A(I,J)=A(I,J)-QUOT*A(K,J)
      ENDDO
      ENDDO
      DO I=KP1,N
      A(I,K)=0.0
      ENDDO
      ENDDO
      X(N)=A(N,M)/A(N,N)
      DO NN=1,L
      SUM=0.0
      I=N-NN
      IP1=I+1
      DO J=IP1,N
      SUM=SUM+A(I,J)*X(J)
      ENDDO
      X(I)=(A(I,M)-SUM)/A(I,I)
      ENDDO
      SUM=1.0
      DO I=1,N
      SUM=SUM*A(I,I)
      ENDDO
      DO I=1,N
      ARG(I)=X(I)
      ENDDO
      ARG(N+1)=SUM
      EGAUSS=N+1
      RETURN
      END
CCCCCC
      FUNCTION LOOKUP(arg)
      IMPLICIT REAL*8 (A-H, O-Z),  INTEGER*4 (I-N)
C
C NCMAC  =  MAX. NUMBER OF TABLES
C NPMAX  =  MAX. NUMBER OF POINTS OF TABLES
C
C
      PARAMETER (NCMAX=10)
      PARAMETER (NPMAX=110000)
      DIMENSION T(NCMAX,NPMAX),X(NCMAX,NPMAX),NP(NCMAX)
      DIMENSION arg(2)
      CHARACTER*30 FILE
      CHARACTER*20 BASE
      CHARACTER*6 EXTE
      CHARACTER*2 NUMERO
      LOGICAL SIES
      DATA NP/NCMAX*(-1)/
      SAVE T,X,NP,LB,LE,BASE,EXTE
      CONTINUE !-------------------------------------------------------!
      CONTINUE ! This is a sample user-defined foreign function        !
      CONTINUE !-------------------------------------------------------!
      CONTINUE ! For any foreign function:                             !
      CONTINUE !  - the function can use as many arguments as it       !
      CONTINUE !    expects to receive                                 !
      CONTINUE !  - the function receives its argument in an array     !
      CONTINUE !  - the function loads its output values in            !
      CONTINUE !    the same array                                     !
      CONTINUE !  - the function returns the number of output values   !
      CONTINUE !    as its value                                       !
      CONTINUE !-------------------------------------------------------!
      CONTINUE ! To introduce a foreign function in a simulation:      !
      CONTINUE !   - create a function procedure                       !
      CONTINUE !   - provide access to your functions by modifying     !
      CONTINUE !      the routine fgnfun at the beginning of this file !
      CONTINUE !   - declare and use the foreign function in a model   !
      CONTINUE !      of the simulation                                !
      CONTINUE !-------------------------------------------------------!
      CONTINUE ! This function could be declared in a model as follows:!
      CONTINUE !    FUNCTION myfunc FOREIGN sample_function            !
      CONTINUE !     followed by ixarg:2 inside a pair of brackets     !
      CONTINUE ! which defines the function "myfunc" to be a foreign   !
      CONTINUE ! function where:                                       !
      CONTINUE !  - "myfunc" is the local name of the foreign function !
      CONTINUE !  - "sample_function" is the identifier used for that  !
      CONTINUE !     foreign funcion in the user-modifiable            !
      CONTINUE !     MODELS interface routine "fgnfun"                 !
      CONTINUE !  - "ixarg" is a fixed keyword indicating              !
      CONTINUE !     the argument count                                !
      CONTINUE !-------------------------------------------------------!
      CONTINUE ! This function could be used in a model as follows:    !
      CONTINUE !    a[1..2] := 3*myfunc( 36.3, sqrt(c) )               !
      CONTINUE !-------------------------------------------------------!
      NC=ARG(2)
      IF(NP(NC).EQ.-1)THEN
C      IF(NC.EQ.1)THEN
      CALL GETENV('BASE',BASE)
      CALL GETENV('EXTE',EXTE)
      LB=LEN_TRIM(BASE)
      LE=LEN_TRIM(EXTE)
C      ENDIF
      CLOSE (98)
      WRITE(NUMERO,333)NC
333   FORMAT(I2.2)
      FILE=BASE(1:LB)//NUMERO//'.'//EXTE(1:LE)
      WRITE(*,*)'INITIALIZING LOOKUP TABLE ',NC,' ', FILE
      INQUIRE(FILE=FILE,EXIST=SIES)
      IF(SIES)THEN
      OPEN(UNIT=98,FILE=FILE)
      DO I=1,NPMAX
      READ(98,*,END=9991)T(NC,I),X(NC,I)
      ENDDO
9991  NP(NC)=I-1
      CLOSE (98)
      ELSE
      LX=LEN_TRIM(FILE)
      WRITE(*,9998)FILE(1:LX)
9998  FORMAT('THE FILE ',A," DOESN'T EXIST")
      STOP
      ENDIF
      ENDIF
      TX=ARG(1)
CCCCCC
C
C SIMPLE SEARCH IN A TABLE
C
C      DO I=1,NP(NC)-1
C      IF(TX.GE.T(NC,I).AND.TX.LE.T(NC,I+1))THEN
C      ARG(1)=X(NC,I)+(X(NC,I+1)-X(NC,I))*
C     1               (TX-T(NC,I))/(T(NC,I+1)-T(NC,I))
C      GOTO 8881
C      ENDIF
C      ENDDO
CCCCC
C
C BINARY SEARCH IN A TABLE
C
      N=NP(NC)
      J1=0
      JU=NP(NC)+1
10    IF(JU-J1.GT.1)THEN
      JM=(JU+J1)/2
      IF((T(NC,N).GT.T(NC,1)).EQV.(TX.GE.T(NC,JM)))THEN
      J1=JM
      ELSE
      JU=JM
      ENDIF
      GOTO 10
      ENDIF
      IF(TX.EQ.T(NC,N))THEN
      J=N-1
      ELSE
      J=J1
      ENDIF
8881  CONTINUE
      ARG(1)=X(NC,J)+(X(NC,J+1)-X(NC,J))*
     1               (TX-T(NC,J))/(T(NC,J+1)-T(NC,J))
      RETURN
      END
