# Homebrew tap for the openEHR Rust command-line tools

This tap distributes the [openEHR Rust project](https://github.com/openehr-rust/openehr-rust)'s
AQL, archetype and JSON tools and the HTTP server for Apple Silicon, Intel
Macs, ARM64 Linux and x86-64 Linux.

Install and test all four command-line tools (`openehr-aql`, `openehr-archetype`, `openehr-json`, and `openehr-server`):

```sh
brew install openehr-rust/tap/openehr
brew test openehr-rust/tap/openehr
```

The formula and bottles are generated from signed releases with
[`bin/homebrew-formula`](https://github.com/openehr-rust/openehr-rust/blob/main/bin/homebrew-formula).

openEHR® is the registered trademark of the openEHR Foundation and is used with
the permission of openEHR International. Use of the trademark does not
constitute endorsement of this product by openEHR International or openEHR
Foundation. This project is not affiliated with, endorsed by, or certified by
openEHR International or the openEHR Foundation.
