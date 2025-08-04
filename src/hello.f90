program hello
    use iso_fortran_env
    implicit none
    integer(kind=int64) :: i
    ! This is a comment line; it is ignored by the compiler
    print *, 'Hello, World!'
    print *, huge(i)
end program hello
