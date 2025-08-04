! Problem 2: "Even Fibonacci Numbers"

program main
    implicit none

    integer :: i, a1, a2, n, tmp, max, sum
    a1 = 1
    a2 = 2
    max = 4000000
    sum = 0

    do while (a1 < max)
        if (mod(a1, 2) == 0) then
            sum = sum + a1
            print *, 'even ', a1
        else
            print *, 'odd  ', a1
        end if
        tmp = a1 + a2
        a1 = a2
        a2 = tmp
    end do
    print *, 'sum  ', sum
end program
