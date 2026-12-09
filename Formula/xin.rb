class Xin < Formula
  desc "Agent-first JMAP CLI (Fastmail-first)"
  homepage "https://github.com/onevcat/xin"
  url "https://github.com/onevcat/xin/archive/refs/tags/v0.1.4.tar.gz"
  sha256 "4826086226fb07d3ff1d5d9725b0fd439bd2faed8912af701c9414a8aac25169"
  license "MIT"

  bottle do
    root_url "https://github.com/onevcat/homebrew-tap/releases/download/xin-0.1.4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "f91aae5b0d49bba98ecbf8b5504c48814d8d6e75801b9260946057fce293daab"
    sha256 cellar: :any,                 x86_64_linux: "95a88f3094edffdd6ec615ddcff1efa65fd67842b3e4fb80b3729d13fd1a06e9"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "xin", shell_output("#{bin}/xin --help")
  end
end
