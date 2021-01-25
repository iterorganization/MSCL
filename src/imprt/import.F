      subroutine import(impaux)
      implicit none
c
c  version : 28.05.95 18:19
c
#include "impcom.inc"
      character w*3,bfin*8
      data bfin /'finish'/
c
      call impblk
      if(fin.eq.'12345678') call bsend(bfin,fin,8)
      if(promp(1).eq.'12345678') call bfill(promp,16,' ')
      write (w,700) maxlin
      write (fr,'(a,a3,a)') '(',w,'a1)'
      write (w,700) lenw
      write (fd,'(a,a3,a)') '(bn,d',w,'.0)'
      write (fe,'(a,a3,a)') '(bn,e',w,'.0)'
      write (fi,'(a,a3,a)') '(bn,i',w,')'
  700 format (i3)
c
      erenc=.false.
      ninp=0
      kline=0
c
 10   call implin(nam)
      if(nonam) go to 30
 20   if(nam.eq.fin) go to 40
      done=.false.
      call impaux(nam)
      erenc=erenc.or.dumanl.or.(.not.done)
      if(done) go to 25
      call impmes(6)
      yline = .false.
      go to 10
 25   if(yline) go to 20
      go to 10
c
 30   call impmes(2)
      erenc=.true.
      go to 10
c
 40   call impmes(0)
c
      end
c
c
c=====================================================
      subroutine impblk
      implicit none
c
#include "impcom.inc"
      logical, save :: impblk_init
      data impblk_init /.false./
c
      if(impblk_init) return
      jmess = 2
      mimp = 5
      mess = 6
      keylen = 6
      lfin = 72
      lena = 6
      mfr = 1
      immed = .true.
      fixkey = .false.
      aform = (/'a','d','e','i'/)
      number = (/'1','2','3','4','5','6','7','8',
     ,   '9','0',' ',',','.','+','-','(',')'/)
      term = (/ ' ', ',', '*', '(', ')' /)
      len = (/ 8,8,4,4 /)
      fin = '12345678'
      promp = (/ '12345678', '12345678' /)
      impblk_init = .true.
c=====================================================
      end
