! Problem 7: "10_000st prime"

logical function is_prime(num) result(res)
    implicit none

    integer, intent(in) :: num
    integer :: i
    i = 2

    do while (i*i <= num)
        if (mod(num, i) == 0) then
            res = .false.
            return
        end if
        i = i + 1
    end do
    res = .true.
    return
end function is_prime

program main
    implicit none
    logical is_prime
    integer num, i
    i = 0
    num = 2
    do while(i < 1000001)
        if(is_prime(num)) then
            i = i + 1
            ! print *, i, num
        end if
        num = num + 1
    end do
    print *, i, num
end program main


