# Makefile for installing CLISP

# -------------- Start of configurable section --------------------

# Linking sets to be installed:
linkingsets = base full

# Directories used by "make install":
# Common base directory for not architecture dependent files.
#podprefix = /usr/local
prefix = /local
# Common base directory for architecture dependent files.
exec_prefix = $(prefix)
# Common base directory for architecture independent files
datadir = $(prefix)/share
# Directory where executables are installed.
bindir = $(exec_prefix)/bin
# Directory where manual pages are installed.
mandir = $(datadir)/man
# Directory where documentation is installed.
docdir = $(datadir)/doc/clisp
# Directory where manual pages in HTML/DVI/PS/PDF format are installed.
htmldir = $(docdir)
dvidir = $(docdir)
psdir = $(docdir)
pdfdir = $(docdir)
libdir = $(exec_prefix)/lib
lisplibdir = $(libdir)/clisp
lexe=.run
# If you have $(exec_prefix) different from $(prefix), and indend to use
# different versions of CLISP on different architectures, replace the
# following line with:  datadir = $(exec_prefix)/share
datadir = $(prefix)/share
localedir = $(datadir)/locale

# Programs used by "make":
CC = cc
CFLAGS = -O

# Programs used by "make install":
INSTALL = cp
INSTALL_PROGRAM = $(INSTALL)
INSTALL_DATA = $(INSTALL)

# -------------- End of configurable section --------------------

SHELL = /bin/sh

all : base/lisp$(lexe) full/lisp$(lexe) clisp

base/lisp$(lexe) :  base/modules.o base/lisp.a base/libnoreadline.a base/libcharset.a base/libavcall.a base/libcallback.a base/gettext.o base/calls.o base/regexi.o base/regex.o base/regexp.dvi
	$(CC) $(CFLAGS)  base/modules.o base/regexi.o base/regex.o base/calls.o -lcrypt -lm base/gettext.o base/lisp.a base/libcharset.a base/libavcall.a base/libcallback.a -ldl -L/home/users/s/sd/sds/top/Linux-i686/lib -lsigsegv -lc -o base/lisp$(lexe)

full/lisp$(lexe) :  full/modules.o full/lisp.a full/libnoreadline.a full/libcharset.a full/libavcall.a full/libcallback.a full/gettext.o full/calls.o full/regexi.o full/regex.o full/regexp.dvi full/rawsock.o full/linux.o
	$(CC) $(CFLAGS)  full/modules.o full/linux.o -lm full/rawsock.o full/regexi.o full/regex.o full/calls.o -lcrypt -lm full/gettext.o full/lisp.a full/libcharset.a full/libavcall.a full/libcallback.a -ldl -L/home/users/s/sd/sds/top/Linux-i686/lib -lsigsegv -lc -o full/lisp$(lexe)

clisp: src/clisp.c
	$(CC) $(CFLAGS) -DLISPLIBDIR='"'`pwd`'"' -DLOCALEDIR='"'`pwd`/locale'"' src/clisp.c -o clisp

install : install-bin install-man install-doc

install-bin : all force
	if [ ! -d $(prefix) ] ; then mkdir $(prefix) ; fi
	if [ ! -d $(exec_prefix) ] ; then mkdir $(exec_prefix) ; fi
	if [ ! -d $(libdir) ] ; then mkdir $(libdir) ; fi
	if [ ! -d $(lisplibdir) ] ; then mkdir $(lisplibdir) ; fi
	tar cf - data | (cd $(lisplibdir) && tar xf -)
	(cd $(lisplibdir) && rm -rf $(linkingsets))
	tar cf - clisp-link linkkit | (cd $(lisplibdir) && tar xf -)
	tar cf - $(linkingsets) | (cd $(lisplibdir) && tar xf -)
	if [ ! -d $(datadir) ] ; then mkdir $(datadir) ; fi
	if [ ! -d $(localedir) ] ; then mkdir $(localedir) ; fi
	(cd locale && tar cf - .) | (cd $(localedir) && tar xf -)
	if [ ! -d $(bindir) ] ; then mkdir $(bindir) ; fi
	$(CC) $(CFLAGS) -DLISPLIBDIR='"$(lisplibdir)"' -DLOCALEDIR='"$(localedir)"' src/clisp.c -o $(bindir)/clisp

install-man : doc/clisp.1 doc/clisp.html force
	if [ ! -d $(prefix) ] ; then mkdir $(prefix) ; fi
	if [ ! -d $(exec_prefix) ] ; then mkdir $(exec_prefix) ; fi
	if [ ! -d $(mandir) ] ; then mkdir $(mandir) ; fi
	if [ ! -d $(mandir)/man1 ] ; then mkdir $(mandir)/man1 ; fi
	if [ ! -d $(exec_prefix)/share ] ; then mkdir $(exec_prefix)/share ; fi
	if [ ! -d $(htmldir) ] ; then mkdir $(htmldir) ; fi
	if [ ! -d $(dvidir) ] ; then mkdir $(dvidir) ; fi
	if [ ! -d $(psdir) ] ; then mkdir $(psdir) ; fi
	if [ ! -d $(pdfdir) ] ; then mkdir $(pdfdir) ; fi
	$(INSTALL_DATA) doc/clisp.1 $(mandir)/man1/clisp.1
	$(INSTALL_DATA) doc/clisp.html $(htmldir)/clisp.html
	$(INSTALL_DATA) doc/clisp.dvi $(dvidir)/clisp.dvi
	$(INSTALL_DATA) doc/clisp.ps $(psdir)/clisp.ps
	$(INSTALL_DATA) doc/clisp.pdf $(pdfdir)/clisp.pdf

install-doc : force
	if [ ! -d $(prefix) ] ; then mkdir $(prefix) ; fi
	if [ ! -d $(exec_prefix) ] ; then mkdir $(exec_prefix) ; fi
	if [ ! -d $(datadir)/doc ] ; then mkdir $(datadir)/doc ; fi
	if [ ! -d $(docdir) ] ; then mkdir $(docdir) ; fi
	tar cf - ANNOUNCE COPYRIGHT GNU-GPL SUMMARY NEWS README README.de README.es MAGIC.add doc | (cd $(docdir) && tar xf -)

uninstall : force
	rm -rf $(lisplibdir)
	(files=`find locale -type f -print`; cd $(localedir) && rm -f $${files})
	rm -f $(bindir)/clisp
	rm -f $(mandir)/man1/clisp.1
	rm -f $(htmldir)/clisp.html
	rm -f $(dvidir)/clisp.dvi
	rm -f $(psdir)/clisp.ps
	rm -f $(pdfdir)/clisp.pdf
	rm -rf $(docdir)

force:

