.DEFAULT_GOAL := all
.PHONY: all check force

ifneq ($(shell command -v bear),)
all check:
	bear --append -- $(MAKE) -f Makefile $@
endif

# Fall back on the pattern rule as a default if bear is not installed
%: force
	@$(MAKE) -f Makefile $@

# Don't recurse and rebuild the GNUmakefile wrapper on each invocation
GNUmakefile: ;
force: ;
