program explore
real :: p(4) = [2.5, 2.1, 2.5, 2.1]
character(len=3) :: str1

write(str1,'(F3.1)')p(2)
!
! now that p(2) has been encoded into a string, we can concatenate the
! string with other strings
!
write(*,*)' After writing p(2) to str1, str1 is : |' // str1 // '|'
!
end program explore
