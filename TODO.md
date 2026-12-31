# TODO

## Enhancements

* [x] Clean up repository root
* [x] Upgrade to C23
* [x] clangd on tests/stub.c fails; switch to compile_commands.json over .clangd
* [x] Opt-in developer profile to apply pedantic set of warnings
* [x] Move -D flags to config.h.in (also update .clangd flags)
* [x] Build with both GCC and Clang in CI
* [x] Fix clang-tidy lints and configs (main.c, warnings, C++ rules)
* [x] runner.sh ignores ssolve exit status
* [ ] Build with sanitizers in CI
* [x] tests/stub.c does not link libssolve (i.e., the public library has no unit tests)
* [ ] Headers are not installed
* [ ] Library has no -version-info for setting the soname
* [ ] Refactor public libssolve library API
* [ ] Run abidiff on libssolve in CI
* [ ] Parsing bugs (and maybe fuzz tests?)
* [ ] Fuzzer?
* [ ] Benchmark, profile, and optimize

## Features

* [ ] Find candidates for a given cell
* [ ] Implement easy / fast solve operations
* [ ] Implement multiple solution strategies (naive, dynamic programming, etc)
* [ ] Calculate and output time-to-solve statistics (need to suppress / ignore from tests, or write
      to stderr)
