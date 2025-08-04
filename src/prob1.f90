! Problem 1: "Multiples of 3 or 5"

program main
    implicit none

    integer :: sum, i, top
    sum = 0
    top = 1000

    do i=1, top-1
        if (mod(i, 3) == 0) then
            sum = sum + i
        else if (mod(i, 5) == 0) then
            sum = sum + i
        end if
    end do
    print *, 'sum = ', sum
end program
