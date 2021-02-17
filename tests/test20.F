        program test20
#include <../src/imprt/impcom.inc>
        real*4 rdummy, rarray(4,3)
        real*8 ddummy, darray(4,3)
        integer idum, iarray(3)
        character*8 cdummy, list(4)
        common /test_data/ ddummy, darray, rdummy, rarray,
     ,                     idum  , iarray, cdummy, list
        logical is_equal_real, is_equal_dble
        external is_equal_real, is_equal_dble
        external fcrtst

        WRITE(*,*)'1..9 # Number of tests in this program'
        WRITE(*,*)'ok 1 - Hello from ' // PACKAGE_STRING

        mfr = 1
        lfin = 72
        keylen=8
        lena=8
        fixkey=.false.
        fin = repeat(' ',8)
        promp(1) = repeat(' ',8)
        promp(2) = repeat(' ',8)
        len = (/ 8, 8, 4, 4/)
        aform = (/'a','d','e','i'/)
        term = (/ ' ', ',', '*', '(', ')' /)
        number = (/'1','2','3','4','5','6','7','8',
     ,   '9','0',' ',',','.','+','-','(',')'/)

        jmess = 0
        mimp = 1
        idum = -1
        immed = .false.
        rdummy = -666.
        ddummy = -666.d0
        cdummy = 'NOT SET'
        open(unit=mimp,file='test.dat',err=90)
        CALL import(fcrtst)
        close(mimp)
        if (idum.eq.0.or.idum.eq.-1) then
          write(*,*) 'not ok 2 - idum now is ', idum
          error stop
        end if
        if (is_equal_real(rdummy,0.e0).or.
     &      is_equal_real(rdummy,-666.e0)) then
          write(*,*) 'not ok 3 - rdummy now is ', rdummy
          error stop
        end if
        if (is_equal_dble(ddummy,0.d0).or.
     &      is_equal_dble(ddummy,-666.d0)) then
          write(*,*) 'not ok 4 - ddummy now is ', ddummy
          error stop
        end if
        if (cdummy.eq.' '.or.cdummy.eq.'NOT SET') then
          write(*,*) 'not ok 5 - cdummy now is ', trim(cdummy)
          error stop
        end if
        goto 100
 90     error stop 'Did not open test.dat'
100     continue
        END

        subroutine fcrtst(unm)
        implicit none
#include <../src/imprt/impcom.inc>
        integer nnm
        parameter (nnm=8)
        real*4 rdummy, rarray(4,3)
        real*8 ddummy, darray(4,3)
        character*8 unm, name, nms(nnm), list(4)
        character*12 cdummy
        integer i, j, idum, iarray(3), isame
        common /test_data/ ddummy, darray, rdummy, rarray,
     ,                     idum  , iarray, cdummy, list
        logical is_equal_real, is_equal_dble
        external is_equal_real, is_equal_dble
c
c*** List of keywords
        data nms / 'itest   ','rtest   ','dtest   ','ctest   ',
     ,             'iarray  ','rarray  ','darray  ','list    '/
c       
        call locase(unm,name,8)
        do i = 1, nnm
          if(name.eq.nms(i))
     .     go to (10,20,30,40,50,60,70,80), i
        end do
        call scipit
        return
c
 10     call resimi(idum)
        if (idum.eq.1234567) then
          write(*,*) 'ok 2 - idum now is ', idum
        else
          write(*,*) 'not ok 2 - idum now is ', idum
          error stop
        end if
        return
 20     call resime(rdummy)
        if (is_equal_real(rdummy,1.234567e0)) then
          write(*,*) 'ok 3 - rdummy now is ', rdummy
        else
          write(*,*) 'not ok 3 - rdummy now is ', rdummy
          error stop
        end if
        return
 30     call resimd(ddummy)
        if (is_equal_dble(ddummy,1.234567d0)) then
          write(*,*) 'ok 4 - ddummy now is ', ddummy
        else
          write(*,*) 'not ok 4 - ddummy now is ', ddummy
          error stop
        end if
 40     lena=12
        call resima(cdummy)
        lena=8
        if (cdummy(1:4).eq.'TEST') then
          write(*,*) 'ok 5 - cdummy now is ', trim(cdummy)
        else
          write(*,*) 'not ok 5 - cdummy now is ', trim(cdummy)
          error stop
        end if
        return
 50     call rearri(iarray,3,i)
        if (i.ne.3) then
          write(*,*) 'not ok 6 - iarray size is ', i
          error stop
        end if
        if (iarray(1).ne.1.or.iarray(2).ne.2.or.iarray(3).ne.3) then
          write(*,*) 'not ok 6 - iarray is ', (iarray(i),i=1,3)
          error stop
        end if
        return
 60     call rearre(rarray,3*4,i)
        if (i.ne.12) then
          write(*,*) 'not ok 7 - rarray dimension is ', i
          error stop
        end if
        write(*,*) ((rarray(i,j),i=1,4),j=1,3)
        return
 70     call rearrd(darray,3*4,i)
        if (i.ne.12) then
          write(*,*) 'not ok 8 - darray dimension is ', i
          error stop
        end if
        write(*,*) ((darray(i,j),i=1,4),j=1,3)
        return
 80     call rearra(list,4,i)
        if (i.ne.4) then
          write(*,*) 'not ok 9 - list dimension is ', i
          error stop
        end if
        write(*,'(4(1x,a))') (trim(list(i)),i=1,4)
        return
        end subroutine fcrtst

        logical function is_equal_real(a,b)
        implicit none
        real*4 a, b
        real*4 small
        intrinsic epsilon

        small = 2.e0*epsilon(1.0e0)
        if (a.ne.0.e0.and.b.ne.0.e0) then
          is_equal_real = abs((abs(a)-abs(b))/(abs(a)+abs(b))).le.small
        else
          is_equal_real = a.eq.0.e0.and.b.eq.0.e0
        end if
        return
        end function

        logical function is_equal_dble(a,b)
        implicit none
        real*8 a, b
        real*8 small
        intrinsic epsilon

        small = 2.d0*epsilon(1.0d0)
        if (a.ne.0.d0.and.b.ne.0.d0) then
          is_equal_dble = abs((abs(a)-abs(b))/(abs(a)+abs(b))).le.small
        else
          is_equal_dble = a.eq.0.d0.and.b.eq.0.d0
        end if
        return
        end function
