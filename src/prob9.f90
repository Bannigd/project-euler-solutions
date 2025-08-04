! Problem 9: "Special Pythogorean Triplet"
! can be solved analytically
program main
    implicit none
    integer :: a, b, c
    do a=3, 1000
        do b=a+1, 1000
            c = 1000 - a - b
            if (a*a + b*b == c*c) then
                print *, a, b, c, a*b*c
            end if
        end do
    end do

end program
