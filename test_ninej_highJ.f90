program test_ninej_highJ
  implicit none

  integer :: a,b,c,d,e,f,g,h,i
  integer :: j, outunit
  real*8 :: ninej
  real*8 :: x

  external ninej

  outunit = 20
  open(unit=outunit, file="ninej_highJ_test.out", status="replace", action="write")

  write(outunit,*) "Testing ninej up to J = 150"
  write(outunit,*) "Columns: a b c d e f g h i ninej"
  write(outunit,*)

  do j = 0, 150, 5

     ! Symmetric valid case
     a = j
     b = j-1
     c = j
     d = j
     e = 1
     f = j
     g = j
     h = j
     i = j

     x = ninej(a,b,c,d,e,f,g,h,i)

     write(outunit,'(9I6,ES25.15)') a,b,c,d,e,f,g,h,i,x

  enddo

  write(outunit,*)
  write(outunit,*) "Additional mixed high-J valid tests"
  write(outunit,*)

  do j = 10, 150, 10

     a = j
     b = j-1
     c = 1

     d = j
     e = j
     f = 2

     g = 0
     h = 1
     i = 1

     !ninej(j12j,j2j,j1j,j12i,j2i,j1i,ll,ll2,ll1)
     x = ninej(a,b,c,d,e,f,g,h,i)

     write(outunit,'(9I6,ES25.15)') a,b,c,d,e,f,g,h,i,x

  enddo

  write(outunit,*)
  write(outunit,*) "Finished ninej high-J test."

  close(outunit)

end program test_ninej_highJ