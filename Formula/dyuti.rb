class Dyuti < Formula
  desc "Display brightness TUI and CLI for macOS (built-in and DDC/CI monitors)"
  homepage "https://github.com/iamppborah/dyuti"
  url "https://github.com/iamppborah/dyuti/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "c713e4a3b0f6e3c44fc2efd2feb768485fbe0cf62dc25cf8cc25154b9f5111c5"
  license "MIT"
  head "https://github.com/iamppborah/dyuti.git", branch: "main"

  depends_on "rust" => :build
  depends_on arch: :arm64
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    # Never touches real displays: help and version only.
    assert_match "Display brightness for macOS", shell_output("#{bin}/dyuti --help")
    assert_match version.to_s, shell_output("#{bin}/dyuti --version")
  end
end
