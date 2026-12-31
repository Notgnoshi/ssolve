lib_LTLIBRARIES = libssolve.la
libssolve_la_SOURCES = \
	src/check.c include/ssolve/check.h \
	src/parse.c include/ssolve/parse.h \
	src/puzzle.c include/ssolve/puzzle.h

AM_CPPFLAGS = -I$(srcdir)/include
AM_CFLAGS = $(WARN_CFLAGS)

bin_PROGRAMS = ssolve
ssolve_SOURCES = main.c
ssolve_LDADD = libssolve.la

check_PROGRAMS = tests/test-stub
tests_test_stub_SOURCES = tests/stub.c
tests_test_stub_LDADD = libssolve.la

TXT_TESTS = \
	tests/cases/check-empty.txt \
	tests/cases/check-easy1.txt \
	tests/cases/check-easy1-with-violation.txt \
	tests/cases/empty.txt \
	tests/cases/invalid-full.txt \
	tests/cases/invalid-rows.txt \
	tests/cases/incomplete-row1.txt \
	tests/cases/incomplete-row2.txt

TESTS = tests/test-stub $(TXT_TESTS)

EXTRA_DIST = LICENSE tests/runner.sh $(wildcard $(srcdir)/tests/cases/*)
TEST_EXTENSIONS = .txt
TXT_LOG_COMPILER = $(srcdir)/tests/runner.sh
CLEANFILES := compile_commands.json $(TXT_TESTS:.txt=.actual)

data/grid/%.txt: data/grid.tar.gz
	tar --directory data/ -xzvf data/grid.tar.gz
data/line/%.txt: data/line.tar.gz
	tar --directory data/ -xzvf data/line.tar.gz
