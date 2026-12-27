class Openehr < Formula
  desc "openEHR command-line tools for AQL, JSON, archetypes, and the HTTP service"
  homepage "https://openehr-rust.github.io/"
  license any_of: [
    "MIT",
    "Apache-2.0",
    "BSD-3-Clause",
    "GPL-2.0-only",
    "GPL-3.0-only",
    "OGL-UK-3.0",
    "CC-BY-SA-4.0",
  ]

  bottle do
    root_url "https://github.com/openehr-rust/homebrew-tap/releases/download/openehr-0.20.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d459f51bbcc998869edf1dc7da0641556fbc02a071591c0515791e3809e5fa38"
    sha256 cellar: :any_skip_relocation, big_sur:       "8480350da1e7c6f712e40dc2f52688386e93fb2cb0aae9b0dcf539f5e2648433"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "ef93d6126014563a4a90117a658033e6238235764edd6cc85cc18697a4d13d8c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "78099ea55ca1e60c0cc9955c71256c438d08fa9b40bc5a3ec1cbe0e9e991a306"
  end
  on_macos do
    on_arm do
      url "https://github.com/openehr-rust/openehr-rust/releases/download/v0.20.1/openehr-0.20.1-aarch64-apple-darwin.tar.gz"
      sha256 "cb4e7591ee182a647a9a4142d4fe6a3af70ca16b31779f08d6424485e2898962"
    end
    on_intel do
      url "https://github.com/openehr-rust/openehr-rust/releases/download/v0.20.1/openehr-0.20.1-x86_64-apple-darwin.tar.gz"
      sha256 "5d3f7110eff564669018aed517f32cedfa48ab24ac94e395fe5d7fe7969c8737"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/openehr-rust/openehr-rust/releases/download/v0.20.1/openehr-0.20.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b65a4be24608f6a824eee6e05dccc8c2004f34a751b08d6fabcc146b155992f0"
    end
    on_intel do
      url "https://github.com/openehr-rust/openehr-rust/releases/download/v0.20.1/openehr-0.20.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f943fef9e989538057179be409d4f18aaf5f39771cbbd6bd3bdc520b424a2640"
    end
  end

  def install
    bin.install "openehr-aql", "openehr-archetype", "openehr-json", "openehr-server"
  end

  test do
    assert_match "usage: openehr-aql", shell_output("#{bin}/openehr-aql --help")
    assert_match "usage: openehr-archetype", shell_output("#{bin}/openehr-archetype --help")
    assert_match "usage: openehr-json", shell_output("#{bin}/openehr-json --help")
    assert_match version.to_s, shell_output("#{bin}/openehr-server --version")
  end
end
