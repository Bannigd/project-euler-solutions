! Problem 10: "Summation of primes"

logical function is_prime(num) result(res)
    use iso_fortran_env
    implicit none

    integer(kind=int64), intent(in) :: num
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
    use iso_fortran_env
    implicit none
    integer(kind=int64) :: i, sum
    logical :: is_prime
    i = 2
    sum = 0
    do while (i < 2000000)
        if( is_prime(i)) then
            sum = sum + i
        end if
        i = i + 1
    end do
    print *, "sum = ", sum
end program
