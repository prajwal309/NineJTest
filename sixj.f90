logical function triangle(j1,j2,j3)
    implicit none

    integer, intent(in) :: j1,j2,j3

    triangle = .false.

    if (j3 > j1 + j2) return
    if (j3 < abs(j1 - j2)) return

    triangle = .true.

end function triangle



real*8 function logfac(n)
    implicit none

    integer, intent(in) :: n

    if (n < 0) then
       print *, "ERROR: logfac called with n < 0:", n
       stop
    endif

    logfac = log_gamma(dble(n + 1))

end function logfac



real*8 function sixj(a,b,e,d,c,f)

    implicit none

    integer, intent(in) :: a,b,e,d,c,f

    integer :: z, zmin, zmax
    integer :: t1,t2,t3,t4
    integer :: u1,u2,u3

    real*8 :: logdelta, logterm, term, x

    logical :: triangle
    real*8  :: logfac

    x = 0.d0

!----------------------------------------------------------
! Triangle checks
!----------------------------------------------------------

    if (.not. triangle(a,b,e)) then
       sixj = 0.d0
       return
    endif

    if (.not. triangle(d,c,e)) then
       sixj = 0.d0
       return
    endif

    if (.not. triangle(a,c,f)) then
       sixj = 0.d0
       return
    endif

    if (.not. triangle(d,b,f)) then
       sixj = 0.d0
       return
    endif

!----------------------------------------------------------
! Racah summation limits
!----------------------------------------------------------

    t1 = a + b + e
    t2 = d + c + e
    t3 = a + c + f
    t4 = d + b + f

    u1 = a + b + d + c
    u2 = a + e + d + f
    u3 = b + e + c + f

    zmin = max(max(t1,t2),max(t3,t4))
    zmax = min(min(u1,u2),u3)

    if (zmin > zmax) then
       sixj = 0.d0
       return
    endif

!----------------------------------------------------------
! Delta prefactor (logarithmic form)
!----------------------------------------------------------

    logdelta = 0.d0

    logdelta = logdelta + 0.5d0 * ( &
         logfac(a+b-e) + &
         logfac(a-b+e) + &
         logfac(-a+b+e) - &
         logfac(a+b+e+1) )

    logdelta = logdelta + 0.5d0 * ( &
         logfac(d+c-e) + &
         logfac(d-c+e) + &
         logfac(-d+c+e) - &
         logfac(d+c+e+1) )

    logdelta = logdelta + 0.5d0 * ( &
         logfac(a+c-f) + &
         logfac(a-c+f) + &
         logfac(-a+c+f) - &
         logfac(a+c+f+1) )

    logdelta = logdelta + 0.5d0 * ( &
         logfac(d+b-f) + &
         logfac(d-b+f) + &
         logfac(-d+b+f) - &
         logfac(d+b+f+1) )

!----------------------------------------------------------
! Racah summation
!----------------------------------------------------------

    do z = zmin, zmax

       logterm = logfac(z+1) &
            - logfac(z-t1) &
            - logfac(z-t2) &
            - logfac(z-t3) &
            - logfac(z-t4) &
            - logfac(u1-z) &
            - logfac(u2-z) &
            - logfac(u3-z)

       term = exp(logdelta + logterm)

       if (mod(z,2) /= 0) term = -term

       x = x + term

    enddo

    sixj = x

end function sixj