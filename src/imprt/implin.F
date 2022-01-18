      subroutine implin(nme)
      implicit none
c
c  version : 12.02.93 19:06
c
#include "impcom.inc"
      integer i
      character nme(maxkey),bbl*8
      data bbl / '        ' /
c=====================================================
c
      if(promp(1).ne.bbl .or. promp(2).ne.bbl)
     - write (mess,700) 'promp(1):',promp(1),
     -                ', promp(2):',promp(2)
  700 format(1x,a,a8,a,a8)
      read (mimp,fr,err=40,end=35) (ln(i),i=1,lfin)
      yline=.true.
      kline=kline+1
      nonam=.true.
      lbeg=1
      do 100 i=1,nnum
      if(ln(1).eq.number(i)) return
 100  continue
c
c*** a new name
c
      call bfill(nam,maxkey,blnc)
      if(fixkey) go to 20
c-----------------------------------------------------
c*** free key format
c
      do 101 i=1,maxkey
      if(ln(i).eq.blnc) go to 30
      nme(lbeg)=ln(i)
      lbeg=lbeg+1
 101  continue
      go to 30
c-----------------------------------------------------
c*** fixed key format
c
 20   call bsend(ln,nam,keylen)
      lbeg=keylen+1
 30   nonam=.false.
      return
c=====================================================
 35   backspace mimp
 40   nam=fin
      nonam=.false.
      return
c=====================================================
      end
