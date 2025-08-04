! Problem 4: "Largest Palindrome Product"

logical function is_palindrome (num) result (res)
    implicit none
    integer, intent(in) :: num
    integer :: l, i
    character(9) :: num_as_str

    res = .true.
    write (num_as_str, '(I9)') num
    num_as_str = adjustl(num_as_str)
    num_as_str = trim(num_as_str)
    l = len_trim(num_as_str)
    ! print *, 'this is string: [', num_as_str, ']'
    ! print *, 'this is string: [', num_as_str(:l), ']'
    ! print *, 'slice: ', num_as_str(l:l)


    do i=1,l/2
        if (num_as_str(i:i) /= num_as_str(l-i+1:l-i+1)) then
            res = .false.
            return
        endif
    end do

    ! writes all pairs to be checked
    ! write (*,'(a, i1, a)', advance='no') '( '//num_as_str(:l)//' ', l, ' '
    ! do i=1,l/2
    !         write (*,'(a)', advance='no') '['//num_as_str(i:i)//' '//num_as_str(l-i+1:l-i+1)//'] '
    ! end do
    ! write (*,'(a)') ')'

end function is_palindrome

program main
    implicit none
    logical :: is_palindrome, res
    character(len=9) :: num_as_str
    integer :: num, i, j, k, max
    num = 123456789
    max = 0

    do i=1,999
        do j=1,999
            num = i*j
            if (is_palindrome(num) .and. num > max) then
                print *, 'next biggest palindrome ', num, res
                max = num
            endif
        end do
    end do
end program
