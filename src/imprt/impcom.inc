      integer nform, maxkey, nnum, lterm, lenw, maxlin
      parameter (nform=4, maxkey=8, nnum=17,
     ,   lterm=5, lenw=255, maxlin=255)
      logical dumanl,immed,nonam,ybrl,ybrr,yastr,
     ,                    exls,erenc,done,fixkey,yline
      character blnc,blnam*(maxkey),
     ,                    fd*12,fe*12,fi*10,fr*8
      integer jmess, mimp, mess, keylen, lfin, lena, mfr
      integer kline, ninp, krpb, krpf, nrpb, nrps, leng,
     ,        nin, lbeg, ka, kf, kw, lim
      integer len(nform)
      character*8 fin,nam,oldnam,promp(2)
      character ln(maxlin)
      character term(lterm)
      character wr(lenw)
      character aform(nform)
      character number(nnum)
      real*4 ww(4)
      parameter (blnc=' ', blnam=' ')
      common/impcon/fin,promp,jmess,mimp,mess,keylen,
     ,                     lfin,lena,mfr,immed,fixkey
      common/impint/ww,nam,oldnam,len,
     ,       lbeg,ka,kf,kw,krpb,krpf,nrpb,nrps,leng,
     ,       nin,ninp,kline,lim,dumanl,nonam,ybrl,
     ,                ybrr,yastr,exls,erenc,done,yline
      common/impchr/aform,number,ln,term,wr,fd,fe,fi,fr
