! Problem 4: "Smallest multiple"
! NOTE: one forum post emphasizes that this 
! problem can be solved just by prime factorization.
program main
    implicit none
    integer :: a, b, rem, i, count
    a = 2*3*5*7*11*13*17*19 ! multiple of all prime numbers < 20
    ! a = 2*3*5*7
    b = 10
    rem = a
    count = 0
    do while(.true.)
        do i=11,20
            if (mod(a, i) /= 0) then
                ! print *, a, "not divisible by ", i
                exit
            else
                ! print *, a, "is divisible by ", i
                count = count + 1
            end if
        end do
        if (count == b) then
            exit
        end if
        ! print *, a
        a = a + 2
        count = 0
    end do
    print *, a
end program
