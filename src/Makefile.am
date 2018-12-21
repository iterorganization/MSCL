## Libtool version
LT_F_VERS_INTERFACE=@LT_F_VERS_INTERFACE@
LT_F_VERS_REVISION=@LT_F_VERS_REVISION@
LT_F_VERS_AGE=@LT_F_VERS_AGE@
ACLOCAL_AMFLAGS="-I m4"

## src/Makefile.am

## Include src directory
AM_FCFLAGS=@FC_MODFLAG@$(top_builddir)/src/

## This is our main target, the Fortran library
lib_LTLIBRARIES=libmscl.la

## Add libtool numbers to Fortran library
libmscl_la_LDFLAGS=-version-info $(LT_F_VERS_INTERFACE):$(LT_F_VERS_REVISION):$(LT_F_VERS_AGE) $(AM_LDFLAGS)

## These are the sources to Fortran library
libmscl_la_SOURCES=\
    amd/svhic0.F amd/svxhht.F amd/sighve.F amd/svhih.F amd/qrneon.F amd/qrdarg.F amd/qexith.F amd/svieh.F amd/svhihe.F \
    imprt/impmes.F imprt/impdca.F imprt/import.F imprt/impdc.F imprt/impchf.F imprt/impset.F imprt/rearr.F imprt/implin.F imprt/impanl.F imprt/skipit.F imprt/rearre.F \
    math/evlspl.F math/splbcb.F math/zeroin.F math/autrkn.F math/evlbcs.F math/gauss2.F math/evalsp.F math/solsys.F math/polint.F math/bansys.F math/evldrspl.F math/stprkn.F math/newmin.F math/splcfp.F math/splcfn.F math/lineqn.F math/splinv.F math/evldrbcs.F math/gauss.F matr/mpres.F matr/mtsend.F matr/trictu.F \
    sfun/ddawsn.F sfun/calcei.F sfun/rnd1.F sfun/erf.F sfun/derf.F sfun/urand.F sfun/expinv.F \
    util/ctime.F util/lefta.F util/sortia.F util/basenm.F util/upcase.F util/prihdr.F util/ifshtd.F util/prihdi.F util/ctail.F util/scheof.F \
    util/date2.c \
    vect/vrvrs.F vect/vzero.F vect/vmod.F vect/vmin.F vect/bsend.F vect/rbsend.F vect/vexp.F vect/minmax.F vect/bfill.F vect/valog.F vect/vrbias.F vect/vsend.F vect/vadd.F vect/vmodsq.F vect/lvsend.F vect/vdot.F vect/vbias.F vect/lvmaxa.F

## Install pkg-config files
pkgconfig_DATA=mscl.pc

