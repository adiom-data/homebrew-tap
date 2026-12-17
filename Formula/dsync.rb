class Dsync < Formula
  desc "Database migration and synchronization tool"
  homepage "https://adiom.io"
  url "https://github.com/adiom-data/dsync/archive/refs/tags/v0.32.0.tar.gz"
  sha256 "bbe8bcc7bc172c7418f3c09114b64dcd434027b89388f603ffa1888bffd69185"
  license "AGPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/adiom-data/homebrew-tap/releases/download/dsync-0.32.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "4ad5537c2f978f29e5464cbbbce1c979948ca305b7bb56469d3ac3c255e37445"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "ea8b2a0484c36bc90b86658f41027ba034e58a4bd5be775382572b0eef5de6c9"
    sha256 cellar: :any,                 x86_64_linux:  "4b4ee26dc207e4acb985a8b18883e5fab57ca1a115d66cd84e60d865559b9e41"
  end

  depends_on "go" => :build

  def install
    # Standard Homebrew Go build pattern
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    # A simple test to ensure the binary runs
    assert_match "dsync version #{version}", shell_output("#{bin}/dsync --version")
    # Optional: Test a basic help command
    assert_match(/Usage:/i, shell_output("#{bin}/dsync --help"))
  end
end
