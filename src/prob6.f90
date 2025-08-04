! Problem 6: "Sum square difference"

program main
    implicit none
    integer sum1, sum2, i
    sum1 = 0
    sum2 = 0
    do i=1,100
        sum1 = sum1 + i**2
    end do
    do i=1,100
        sum2 = sum2 + i
    end do
    sum2 = sum2**2
    print *, sum2-sum1
end program main


