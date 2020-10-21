
## TL;DR

```
./bootstrap                 # (re)build ./configure scripts (Autotools required)
./configure --help          # review what the following means:
./configure \
    --prefix=install/path \
    F77=ifort \
    CC=icc                  # build with intel compiler (default is gcc)
make all                    # compile sources
make check                  # test compilation
make install                # copy build objects to install path
make clean                  # clean compilation, not configure scripts
make distclean              # clean as to return to state before bootstrap
```

## Commands in a git repository

Clear out any spurious build products (includes configure script):
```
git clean -fxd
```

Query what version is checked out:
```
git describe
```

Checkout a particular version, e.g. version 1.2.1:
```
git checkout 1.2.1
```

Get new version from upstream:
```
git checkout master 
git pull --ff-only
```

Create a tarball of the current version:
```
./bootstrap         # if ./configure does not exist
./configure         # if Makefile does not exist
make dist           # produces distributable MSCL-x.x.x.tar.gz
```

## Manage sources from a tarball

If sources were obtained as a tarball, there is no git and the version is
predetermined. Query what version it is:
```
cat .tarball-version
cat .version
```

Clear out any spurious build product:
```
./bootstrap         # if ./configure does not exist
./configure         # if Makefile does not exist
make clean          # clean compilation, not configure scripts
make distclean      # cleans everything, return to initial tarball state
```
