! Problem 3: "Largest Prime Factor"

integer(kind=int64) function max_factor(num) result (factor)
    use iso_fortran_env
    implicit none

    integer(kind=int64), intent(in) :: num
    integer(kind=int64) :: i
    logical is_prime
    i = int(sqrt(real(num)))

    do while (i > 0)
        if (mod(num, i) == 0) then
            if (is_prime(i)) then
                factor = i
                return
            end if
        end if
        i = i - 1
    end do
end function max_factor

logical function is_prime(num) result(res)
    use iso_fortran_env
    implicit none

    integer(kind=int64), intent(in) :: num
    integer :: i
    i = 2

    do while (i < sqrt(real(num)))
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

    integer(kind=int64) :: prime

    logical :: is_prime
    integer(kind=int64) :: max_factor

    prime = 600851475143

    print *, prime, ' prime? ', is_prime(prime)

    print *, 'max prime factor = ', max_factor(prime)
end program
