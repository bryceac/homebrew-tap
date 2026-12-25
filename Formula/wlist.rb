class Wlist < Formula
  desc "CLI wishlist program that can be used to create a wishlist in HTML"
  homepage "https://github.com/bryceac/wlist"
  url "https://github.com/bryceac/wlist/archive/refs/tags/v0.3.3.tar.gz"
  sha256 "bb1b311e691b1fcb589179fa74c5be17756933d21ce6ed0bd545bebb7485d3a9"
  license "MIT"

  depends_on "llvm" => :build
  depends_on "rust" => :build

  # deny_network_access!

  def install
    system "cargo", "install", "--root", prefix, "--path", "."
    man1.install "man/wlist.1"
    man1.install "man/wlist-add.1"
    man1.install "man/wlist-delete.1"
    man1.install "man/wlist-export.1"
    man1.install "man/wlist-import.1"
    man1.install "man/wlist-show.1"
    man1.install "man/wlist-update.1"
  end

  test do
    system bin/"wlist", "--version"
  end
end
