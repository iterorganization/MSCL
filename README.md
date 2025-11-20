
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


## Contributors

Copyright (c) 1977, 1979, 1983, 1985-1989, 1991-1995, 1997-1998, Kurchatov Institute,
1, Akademika Kurchatova pl., Moscow, 123182, Russia

Copyright (c) 2001, ITER Garching Joint Work Site,
Boltzmannstraße 2, D-85748 Garching, Germany

Copyright (c) 2000, 2010, Max-Planck-Institut für Plasmaphysik,
Boltzmannstraße 2, D-85748 Garching, Germany

Copyright (c) 2010-2012, LSPM, CNRS,
1, place Aristide-Briand, 92195 Meudon Cedex, France

Copyright (c) 2008, 2014-2015, 2017-2025, ITER Organization,
Route de Vinon-sur-Verdon, CS 90 046, 13067 St. Paul Lez Durance Cedex, France

