      subroutine skipit
      implicit none
c
c  version : 03.04.98 14:03
c
c======================================================================
c*** skips the data corresponding to the current input name
c======================================================================
#include "impcom.inc"
      integer j
      character u*(maxlin)
c======================================================================
      entry scipit
c======================================================================
c
      j=jmess
      jmess=5
      call resima(u)
      jmess=j
c
      end
