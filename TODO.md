# TODO

* [x] Clean up repository root
* [x] Upgrade to C23
* [x] clangd on tests/stub.c fails; switch to compile_commands.json over .clangd
* [x] Opt-in developer profile to apply pedantic set of warnings
* [x] Move -D flags to config.h.in (also update .clangd flags)
* [x] Build with both GCC and Clang in CI
* [x] Fix clang-tidy lints and configs (main.c, warnings, C++ rules)
* [x] runner.sh ignores ssolve exit status
* [ ] Sanitizers
* [x] tests/stub.c does not link libssolve (i.e., the public library has no unit tests)
* [ ] Refactor public libssolve library with a stable ABI I can develop behind (ssolve_verbose_g is
      public, API could use some attention)
* [ ] libssolve API exposes private functions
* [ ] abidiff on libssolve
* [ ] Parsing bugs (and maybe fuzz tests?)
* [ ] Fuzzer?
