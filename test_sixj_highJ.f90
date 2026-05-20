program test_sixj_highJ
  implicit none

  integer :: a,b,c,d,e,f
  integer :: j, outunit
  real*8 :: sixj
  real*8 :: x

  external sixj

  outunit = 20
  open(unit=outunit, file="sixj_highJ_test.out", status="replace", action="write")

  write(outunit,*) "Testing sixj up to J = 150"
  write(outunit,*) "Function call: sixj(a,b,e,d,c,f)"
  write(outunit,*) "Symbol: { a b e ; d c f }"
  write(outunit,*) "Columns: a b e d c f sixj"
  write(outunit,*)

  ! ---------------------------------------------------------
  ! Case 1: similar to your SymPy test
  ! sixj(a,b,e,d,c,f)
  ! ---------------------------------------------------------
  write(outunit,*) "Case 1: high-J with b=c=1"
  write(outunit,*)

  do j = 0, 150, 5

     a = j
     b = 1
     e = j

     d = j
     c = 1
     f = j

     x = sixj(a,b,e,d,c,f)

     write(outunit,'(6I6,ES25.15)') a,b,e,d,c,f,x

  enddo

  write(outunit,*)
  write(outunit,*) "Case 2: mixed high-J tests"
  write(outunit,*)

  do j = 10, 150, 10

     a = j
     b = j - 1
     e = 1

     d = j
     c = j
     f = 2

     x = sixj(a,b,e,d,c,f)

     write(outunit,'(6I6,ES25.15)') a,b,e,d,c,f,x

  enddo

  write(outunit,*)
  write(outunit,*) "Case 3: near-boundary high-J tests"
  write(outunit,*)

  do j = 20, 150, 10

     a = j
     b = j
     e = 2*j - 2

     d = j
     c = j
     f = 2

     x = sixj(a,b,e,d,c,f)

     write(outunit,'(6I6,ES25.15)') a,b,e,d,c,f,x

  enddo

  write(outunit,*)
  write(outunit,*) "Finished sixj high-J test."

  close(outunit)

end program test_sixj_highJ