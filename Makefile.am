ACLOCAL_AMFLAGS = -I m4

SUBDIRS = src tests

# See build-aux/git-version-gen
EXTRA_DIST = $(top_srcdir)/.version
BUILT_SOURCES = $(top_srcdir)/.version
$(top_srcdir)/.version:
	echo $(VERSION) > $@-t && mv $@-t $@
dist-hook:
	echo $(VERSION) > $(distdir)/.tarball-version

EXTRA_DIST += LICENSE.txt
