GIT_VERSION ?= $(shell git describe --abbrev=4 --dirty --always --tags)

include config/compiler.${OBJECTCODE}

INCLUDE=-Isrc/include

VPATH=src/amd:src/imprt:src/sfun:src/math:src/matr:src/util:src/vect

SRC= qexith.F qrdarg.F qrneon.F sighve.F svhic0.F svhih.F svhihe.F svieh.F svxhht.F impanl.F impchf.F impdc.F impdca.F implin.F impmes.F import.F impset.F rearr.F rearre.F skipit.F autrkn.F bansys.F evalsp.F evlbcs.F evlspl.F gauss.F gauss2.F lineqn.F newmin.F polint.F solsys.F splbcb.F splcfn.F splcfp.F splinv.F stprkn.F zeroin.F mpres.F mtsend.F trictu.F ddawsn.F derf.F erf.F expinv.F rnd1.F urand.F basenm.F ctail.F ctime.F date2.c ifshtd.F lefta.F prihdi.F prihdr.F scheof.F sortia.F upcase.F bfill.F bsend.F lvmaxa.F lvsend.F minmax.F rbsend.F vadd.F valog.F vbias.F vdot.F vexp.F vmin.F vmod.F vmodsq.F vrbias.F vrvrs.F vsend.F vzero.F calcei.F

objs = $(SRC:.F=.o)
OBJS = $(objs:.c=.o)

LIB = $(OBJECTCODE)/libmscl.so
DEST = $(OBJS:%.o=$(OBJECTCODE)/%.o)

$(OBJECTCODE)/%.o : %.F
	${CPP} ${CPPFLAGS} $(INCLUDE) $< ${OBJECTCODE}/$*.f
	${FC} -c ${FFLAGS} -o ${OBJECTCODE}/$*.o ${OBJECTCODE}/$*.f

$(OBJECTCODE)/%.o : %.c
	$(CC) -c -fPIC -o ${OBJECTCODE}/$*.o $<

all: $(LIB)

$(LIB): $(OBJECTCODE)/libmscl.a
	$(FC) -shared -fPIC $(DEST) -o $@

$(OBJECTCODE)/libmscl.a: $(DEST) Makefile
	$(AR) -r $@ $(DEST)

clean:
	rm -rf $(OBJECTCODE)

depend: $(SRC)
	makedepend -f ${OBJECTCODE}/dependencies.${OBJECTCODE} ${INCLUDE} $^
	mv ${OBJECTCODE}/dependencies.${OBJECTCODE} ${OBJECTCODE}/dependencies.${OBJECTCODE}.bak
	sed -e '3,$$s/^/${OBJECTCODE}\//' ${OBJECTCODE}/dependencies.${OBJECTCODE}.bak > ${OBJECTCODE}/dependencies.${OBJECTCODE}

listsrc:
	cd src ; echo " " *.F *.c

tags:
	rm -f TAGS ; etags src/*.F src/*.c src/*/*.F src/*/*.c

$(OBJECTCODE)/import.o : import.F
	${CPP} ${CPPFLAGS} $(INCLUDE) $< $*.f
	${FC} -c ${NFLAGS} -o $*.o $*.f

install: ${OBJECTCODE}/libmscl.a
	cp $(OBJECTCODE)/libmscl.a ${SOLPS_LIB}/libmscl.a
	ranlib ${SOLPS_LIB}/libmscl.a
	mkdir -p ${SOLPS_LIB}/pkgconfig
	sed -e  's@%PREFIX%@${SOLPS_LIB}@g; s/%VERSION%/${GIT_VERSION}/g' src/pkgconfig/mscl.pc.in > ${SOLPS_LIB}/pkgconfig/mscl.pc

${OBJECTCODE}/dependencies.${OBJECTCODE}:
	-mkdir -p ${OBJECTCODE}
	touch ${OBJECTCODE}/dependencies.${OBJECTCODE}

include ${OBJECTCODE}/dependencies.${OBJECTCODE}
