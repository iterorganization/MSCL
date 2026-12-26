ACLOCAL_AMFLAGS = -I m4

check_PROGRAMS = test10 test20 test30
AM_DEFAULT_SOURCE_EXT = .F

LDADD = $(top_builddir)/src/libmscl.la $(AM_LDFLAGS)

TEST_LOG_DRIVER = env AM_TAP_AWK='$(AWK)' $(SHELL) \
	$(top_srcdir)/build-aux/tap-driver.sh
TESTS = $(check_PROGRAMS)
EXTRA_DIST = $(TESTS:%=%.F)



