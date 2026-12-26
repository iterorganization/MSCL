        program test30
c
c*** Regression test for date2: returned date and buffer length
c
        implicit none
        character buf*24, before*8, after*8
        integer date2, irt, nfail
        external date2

        write(*,'(a)') '1..3 # Number of tests in this program'
        nfail = 0
c
c*** date2 gets buf(9:16); the X's on both sides must survive.
c*** The date is taken twice in case midnight passes in between.
c
        buf = repeat('X',24)
        call today(before)
        irt = date2(buf(9:16))
        call today(after)

        if (irt.eq.0) then
          write(*,'(a)') 'ok 1 - date2 returned 0'
        else
          write(*,'(a,i0)') 'not ok 1 - date2 returned ', irt
          nfail = nfail + 1
        end if

        if (buf(9:16).eq.before.or.buf(9:16).eq.after) then
          write(*,'(a)') 'ok 2 - date is ' // buf(9:16)
        else
          write(*,'(a)') 'not ok 2 - date is ' // buf(9:16) //
     &                   ', expected ' // after
          nfail = nfail + 1
        end if

        if (buf(1:8).eq.'XXXXXXXX'.and.buf(17:24).eq.'XXXXXXXX') then
          write(*,'(a)') 'ok 3 - only 8 characters written'
        else
          write(*,'(a)') 'not ok 3 - wrote outside the 8 characters'
          nfail = nfail + 1
        end if

        if (nfail.ne.0) stop 1
        end

        subroutine today(dt)
c
c*** Current local date as dd.mm.yy, without using date2
c
        implicit none
        character dt*8, ymd*8
        intrinsic date_and_time

        call date_and_time(date=ymd)
        dt = ymd(7:8) // '.' // ymd(5:6) // '.' // ymd(3:4)
        return
        end
