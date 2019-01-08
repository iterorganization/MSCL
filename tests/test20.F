        program test20
#include <../src/imprt/impcom.inc>
        external fcrtst

        immed=.false.
        keylen=8
        mimp=1
        lena=8

        WRITE(*,*)'1..3 # Number of tests in this program'
        WRITE(*,*)'ok 1 - Hello from ' // PACKAGE_STRING

        open(unit=1,file='test.dat')
        CALL import(fcrtst)
        close(1)

        END

        subroutine fcrtst(nam)
        implicit none
        integer nnm
        parameter (nnm=2)
        real*4 rdummy
        character*8 nam, name, nms(nnm)
        integer i, idum
c
c*** List of keywords
        data nms / 'itest','rtest' /
c       
        idum = -1
        rdummy = -666.
        call locase(nam,name,8)
        do i = 1, nnm
          if(name.eq.nms(i)) go to (10,20), i
        end do
        return
c
 10     call resimi(idum)
        if (idum.eq.1234567) then
          write(*,*) 'ok 2 - idum now is ', idum
        else
          write(*,*) 'not ok 2 - idum now is ', idum
        end if
        return
 20     call resime(rdummy)
        if (rdummy.eq.1.234567) then
          write(*,*) 'ok 3 - rdummy now is ', rdummy
        else
          write(*,*) 'not ok 3 - rdummy now is ', rdummy
        end if
        return
        end subroutine fcrtst
