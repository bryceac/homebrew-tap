class Kurama < Formula
  desc "Static site generator written in Rust"
  homepage "https://kurama.cc"
  url "https://github.com/bryceac/kurama/archive/refs/tags/v0.7.4.tar.gz"
  sha256 "5d6c8881d8bb0a380017bc2736da59892f7d6feb74a24cfee6ac83346fc70b73"
  license "MIT"

  depends_on "rust" => :build

  # deny_network_access!

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    system bin/"kurama", "--version"
  end
end
