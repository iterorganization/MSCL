      subroutine lineqn(d,n,nerror)
c
c  version : 14.07.89
c
c=====================================================
c*** solving a system of linear equations with gaussian method
c*** (adapted from besm-6)
c=====================================================
      dimension d(n,*)
c
      n1=n+1
      do 12 k=1,n
c find the line containing the maximum value in the column k
          k1=k+1
          k2=k-1
          r=0.
          do 2 l=k,n
              if(r.ge.abs(d(l,k))) go to 2
    1         lp=l
              r=abs(d(l,k))
    2     continue
          if (r.eq.0.) go to 14
    3     if (lp.le.k) go to 6
c-----------------------------------------------------
c interchange of lines k and lp
c
    4     do 5 j=k,n1
              r=d(k,j)
              d(k,j)=d(lp,j)
              d(lp,j)=r
    5     continue
c annulation of terms in the column k
    6     do 7 j=k1,n1
            d(k,j)=d(k,j)/d(k,k)
    7     continue
          if(k.le.1) go to 10
    8     do 9 i=1,k2
              do j=k1,n1
                  d(i,j)=d(i,j)-d(k,j)*d(i,k)
              end do
    9     continue
          if(k.ge.n) go to 12
   10     do 11 i=k1,n
              do j=k1,n1
                  d(i,j)=d(i,j)-d(k,j)*d(i,k)
              end do
   11     continue
   12 continue
      nerror=0
      do 13 i=1,n
          d(i,1)=d(i,n+1)
   13 continue
      return
c=====================================================
   14 nerror=k
      return
c=====================================================
      end
