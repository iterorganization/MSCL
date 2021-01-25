      subroutine impset(nel)
      implicit none
      integer nel
c
c  version : 14.01.87
c
#include "impcom.inc"
c=====================================================
c
      ka=1
      kf=1
      kw=0
      nel=0
      nrpb=0
      nrps=1
      ybrl=.false.
      ybrr=.false.
      yastr=.false.
      exls=.false.
      call bfill(wr,lenw,blnc)
c=====================================================
      end
