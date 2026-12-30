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
    root_url "https://github.com/openehr-rust/homebrew-tap/releases/download/openehr-0.21.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "3431c997bb33530843fb9ff340c58e977067641d8d92d412f879c30d8ff63af5"
    sha256 cellar: :any_skip_relocation, big_sur:       "9b5be76b8b76969554d734bb1427e69dd859b6f7fd545a1fef7f8976cf27c765"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "44054216eff82ed4b3f4d1a38bf3ac474c45db105e0ff0948bc84bfff15535a8"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "916195433d775a69060d84b01f97e5b9ef9f7852463c1a78229b3d9516704e7e"
  end
  on_macos do
    on_arm do
      url "https://github.com/openehr-rust/openehr-rust/releases/download/v0.21.0/openehr-0.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "4b483e874a2c58f3fe5351c3690ede8c1f0e122bc5eada968dcaaed934b29ac7"
    end
    on_intel do
      url "https://github.com/openehr-rust/openehr-rust/releases/download/v0.21.0/openehr-0.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "36f57b9c9a1272a5d7100a6a512b28990a3c3eec99c735f6bb4e0b1be9533f0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/openehr-rust/openehr-rust/releases/download/v0.21.0/openehr-0.21.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2c0660f9ea170c03ca5656f5b2937a820037ef61930aaf08ff8e653708ad0992"
    end
    on_intel do
      url "https://github.com/openehr-rust/openehr-rust/releases/download/v0.21.0/openehr-0.21.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6037a07a12b3d33e09baaa7104d5d303252ea2beb7e1ec2cb4da5d025850ff29"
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
