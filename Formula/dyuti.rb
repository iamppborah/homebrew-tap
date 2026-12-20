class Dyuti < Formula
  desc "Display brightness TUI and CLI for macOS (built-in and DDC/CI monitors)"
  homepage "https://github.com/iamppborah/dyuti"
  url "https://github.com/iamppborah/dyuti/releases/download/v0.1.0/dyuti-v0.1.0-aarch64-apple-darwin.tar.gz"
  version "0.1.0"
  sha256 "be8c4e40823cb8f5789f7b746b0dea6ffe283280bfbdf1ee0b59ba3f3e2b9f2b"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    bin.install "dyuti"
  end

  test do
    # Never touches real displays: help and version only.
    assert_match "Display brightness for macOS", shell_output("#{bin}/dyuti --help")
    assert_match version.to_s, shell_output("#{bin}/dyuti --version")
  end
end
