real(kind=8) function ninej(a,b,c,d,e,f,g,h,i)
  use mod_fact
  implicit none

  integer, intent(in) :: a,b,c,d,e,f,g,h,i

  integer :: kap
  integer :: kmn, kmx
  real(kind=8) :: t1, t2, t3
  real(kind=8) :: sixj    
  ninej = 0.0d0

  ! 9j symbol:
  !
  !        | a  b  c |
  !        | d  e  f |
  !        | g  h  i |
  !
  ! Computed by Edmonds contraction over three 6j symbols.

  ! Required row and column triangle conditions
  if (.not. triangle_ok(a,b,c)) return
  if (.not. triangle_ok(d,e,f)) return
  if (.not. triangle_ok(g,h,i)) return

  if (.not. triangle_ok(a,d,g)) return
  if (.not. triangle_ok(b,e,h)) return
  if (.not. triangle_ok(c,f,i)) return

  ! Allowed kappa range from the six 6j triangle constraints
  kmn = max( abs(a-i), abs(h-d), abs(b-f), &
             abs(d-h), abs(a-i), abs(f-b) )

  kmx = min( a+i, h+d, b+f, &
             d+h, a+i, f+b )

  if (kmn > kmx) return

  do kap = kmn, kmx

     t1 = sixj(a,d,g,h,i,kap)
     if (t1 == 0.0d0) cycle

     t2 = sixj(b,e,h,d,kap,f)
     if (t2 == 0.0d0) cycle

     t3 = sixj(c,f,i,kap,a,b)
     if (t3 == 0.0d0) cycle

     ninej = ninej + dble(2*kap + 1) * t1 * t2 * t3

  end do

contains

  logical function triangle_ok(j1,j2,j3)
    implicit none
    integer, intent(in) :: j1,j2,j3

    triangle_ok = (j3 <= j1+j2) .and. (j3 >= abs(j1-j2))
  end function triangle_ok

end function ninej