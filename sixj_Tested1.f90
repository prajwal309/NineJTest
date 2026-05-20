      real*8 function sixj(a,b,e,d,c,f)
              use mod_fact
      implicit none

      integer, intent(in) :: a,b,e,d,c,f
      integer :: z, zmin, zmax
      integer :: t1,t2,t3,t4
      integer :: u1,u2,u3
      real*8 :: logdelta, logterm, term, x
      real*8 :: zero, half

      zero = 0.d0
      half = 0.5d0
      x = zero

!     Computes Wigner 6j:
!
!             { a  b  e }
!             { d  c  f }
!
!     Argument order is sixj(a,b,e,d,c,f)

!     Triangle checks
      if (e .gt. a+b .or. e .lt. abs(a-b)) goto 100
      if (e .gt. d+c .or. e .lt. abs(d-c)) goto 100
      if (f .gt. a+c .or. f .lt. abs(a-c)) goto 100
      if (f .gt. d+b .or. f .lt. abs(d-b)) goto 100

!     Triangle sums
      t1 = a + b + e
      t2 = d + c + e
      t3 = a + c + f
      t4 = d + b + f

!     Upper combinations
      u1 = a + b + d + c
      u2 = a + e + d + f
      u3 = b + e + c + f

!     Racah summation limits
      zmin = max(t1,t2,t3,t4)
      zmax = min(u1,u2,u3)

      if (zmin .gt. zmax) goto 100

!     log of four Delta factors
      logdelta = zero

!     Delta(a,b,e)
      logdelta = logdelta + half * ( &
           fact(a+b-e) + fact(a-b+e) + fact(-a+b+e) - fact(a+b+e+1) )

!     Delta(d,c,e)
      logdelta = logdelta + half * ( &
           fact(d+c-e) + fact(d-c+e) + fact(-d+c+e) - fact(d+c+e+1) )

!     Delta(a,c,f)
      logdelta = logdelta + half * ( &
           fact(a+c-f) + fact(a-c+f) + fact(-a+c+f) - fact(a+c+f+1) )

!     Delta(d,b,f)
      logdelta = logdelta + half * ( &
           fact(d+b-f) + fact(d-b+f) + fact(-d+b+f) - fact(d+b+f+1) )

!     Racah sum
      do z = zmin, zmax

         logterm = fact(z+1) &
              - fact(z-t1) &
              - fact(z-t2) &
              - fact(z-t3) &
              - fact(z-t4) &
              - fact(u1-z) &
              - fact(u2-z) &
              - fact(u3-z)

         term = dexp(logdelta + logterm)

         if (mod(z,2) .ne. 0) term = -term

         x = x + term

      enddo

100   sixj = x
      return

      end function sixj