AC_PREREQ([2.68])
AC_INIT([MSCL],
   m4_esyscmd([build-aux/git-version-gen --prefix '' .tarball-version]),
   [imas-support@iter.org], [MSCL], [http://imas.iter.org/])

## Add libtool shared library version numbers to the library
## See libtool versioning documentation online and below.
LT_F_VERS_INTERFACE=1
LT_F_VERS_REVISION=0
LT_F_VERS_AGE=0
AC_SUBST(LT_F_VERS_INTERFACE)
AC_SUBST(LT_F_VERS_REVISION)
AC_SUBST(LT_F_VERS_AGE)
## Rules:
## Increment LT_VERS_INTERFACE: If the API changes *at all*.
## Reset LT_VERS_REVISION to 0: If the API changes *at all*.
## Increment LT_VERS_AGE:  If the API changes but no function
##                         signatures are removed or changed.
## Reset LT_VERS_AGE to 0: If any functions are removed from the
##                         API, or their signatures are changed.
##                         This indicates that previous versions
##                         are not necessarily compatible.
## Increment LT_VERS_REVISION: If the source changes but
##                             there are no API changes.

## Expect this file to identify the src dir.
AC_CONFIG_SRCDIR([configure.ac])

## Auxiliary build tools are to found here. (e.g., install-sh, config.sub, config.guess) and M4 files.
AC_CONFIG_MACRO_DIR([m4])
AC_CONFIG_AUX_DIR([build-aux])
AC_REQUIRE_AUX_FILE([tap-driver.sh])
## --enable-maintainer-mode option. AM_MAINTAINER_MODE makes it a bit harder for users to shoot themselves in the foot.
AM_MAINTAINER_MODE

## OBJECTCODE mapping to F77 and FFLAGS etc
## This may fail the configure step...
AS_IF([test "x$OBJECTCODE" != "x"],[
AS_CASE([$OBJECTCODE],
[DECalpha],      [F77=f77;FFLAGS=-O;CPP=/lib/cpp],
[IBMaix],        [F77=xlf;FFLAGS=-O;CPP=/lib/cpp],
[linux.Fujitsu], [F77=f95f;FFLAGS="-O3 -Am -X9 -Kfast,eval -x-";CPP=-/lib/cpp],
[linux.g95],     [CC=cc;CFLAGS="-O3 -fsecond-underscore";F77=g95;FFLAGS="-r8 -O3";CPP="-/lib/cpp -C -P -traditional -ffreestanding"],
[linux.gfortran],[CC=gcc;CFLAGS="-O3 -fsecond-underscore";F77=gfortran;FFLAGS="-O3 -fsecond-underscore";CPP=cpp;CPPFLAGS="-traditional -P";AR=ar],
[linux.ifort64], [CC=icc;CFLAGS="-O3";F77=ifort;FFLAGS="-O3";CPP=cpp;CPPFLAGS="-traditional -P";AR=xiar],
[linux.Intel],   [F77=ifort;FFLAGS=-O;CPP="-/lib/cpp -traditional"],
[linux.Intel64], [F77="f95i -v 9.1";FFLAGS=-O;CPP="-/lib/cpp -traditional"],
[linux.Intel_EM],[F77=ifort;FFLAGS=-O;CPP="-/lib/cpp -traditional"],
[linux.lf95],    [F77=lf95;FFLAGS=-O3;CPP="-/lib/cpp -traditional"],
[linux_nag_f95], [CPP="-/lib/cpp -traditional"],
[linux_pgf90|linux.pgf90|linux_pgf90_GW],
                 [F77=pgf90;FFLAGS=-O;CPP="-/lib/cpp -traditional"],
[SGIirix],       [F77=f77;FFLAGS="-O -nocpp -static";CPP=/lib/cpp],
[SGIirix_64],    [F77=f77;FFLAGS="-64 -O -nocpp -static";CPP=/lib/cpp],
[SGIirix_n32],   [F77=f77;FFLAGS="-O -nocpp -static -n32";CPP=/lib/cpp],
[sun4c],         [F77=f77;FFLAGS=-O;CPP=/lib/cpp],
[sun5],          [F77=f77;FFLAGS=-O;CPP=/usr/ccs/lib/cpp],
[sun5.Fujitsu],  [F77=f90;FFLAGS="-O3 -Ad -Am -X9 -Kfast,gs,V8PLUS,GREG,eval -x-";CPP=/usr/ccs/lib/cpp],
[
 AC_MSG_ERROR([OBJECTCODE was specified but none of the predefined patterns matched])
])
])

AM_INIT_AUTOMAKE([1.6 foreign subdir-objects])

## Use one of the Fortran compilers, set it as default language.
AC_PROG_F77([gfortran ifort pgfortran g95 lf95 f95f f95i f95n pgf90 xlf])
AC_LANG([Fortran 77])
AC_LANG_WERROR
AC_PROG_CC([gcc icc pgcc cc])

## Check which archiving tool to use. This needs to be done before the AM_PROG_LIBTOOL macro.
AS_IF([test "x$AR" = x],[AC_CHECK_PROGS([AR], [ar xar], [:], [$PATH])])
AC_SUBST([AR])
## Export the AR macro so that it will be placed in the libtool file correctly.
export AR

AC_PROG_MAKE_SET
AC_PROG_INSTALL
AC_PATH_PROG([TR], [tr])
AC_PATH_PROG([ETAGS], [etags])

## Create libtool.
LT_PREREQ([2.2])
## dlopen - This will use an improved version of libtool
LT_INIT([dlopen])

## Use pkg-config
PKG_PROG_PKG_CONFIG
PKG_INSTALLDIR

PACKAGE_DESCRIPTION="IMAS MSCL Library"
AC_SUBST([PACKAGE_DESCRIPTION])
## Package libname is used in <libname>.pc, and is equal to lower-case PACKAGE_ NAME
PACKAGE_LIBNAME=`echo $PACKAGE_NAME | $TR [A-Z] [a-z]`
AC_SUBST([PACKAGE_LIBNAME])

## Output files to generate
AC_CONFIG_FILES([Makefile])
AC_CONFIG_FILES([src/Makefile src/mscl.pc])
AC_CONFIG_FILES([tests/Makefile])

AC_OUTPUT

