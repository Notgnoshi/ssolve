# Autoconf 2.73 can easily check ac_prog_cc_stdc!=c23, but 2.72 is what ubuntu-latest currently has
# available :(
AC_PREREQ([2.72])
AC_INIT([ssolve],[0.1])
AC_CONFIG_AUX_DIR([build-aux])
AC_CONFIG_HEADERS([config.h])
AM_INIT_AUTOMAKE([foreign subdir-objects no-define])
AC_LANG([C])
AC_PROG_CC

CC="$CC -std=c23"
AC_MSG_CHECKING([whether $CC can compile ISO C23])
AC_COMPILE_IFELSE(
    [AC_LANG_SOURCE([[
        #if __STDC_VERSION__ < 202311L
        #error "not C23"
        #endif
    ]])],
    [AC_MSG_RESULT([yes])],
    [AC_MSG_RESULT([no])
     AC_MSG_ERROR([-std=c23 support is required])]
)

m4_include([pedantry.ac])

LT_INIT
AC_CONFIG_LINKS([GNUmakefile:compdb.mk])
AC_CONFIG_FILES(Makefile)
AC_OUTPUT
