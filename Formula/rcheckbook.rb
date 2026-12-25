class Rcheckbook < Formula
  desc "CLI checkbook ledger application that can import bcheck and TSV files"
  homepage "https://github.com/bryceac/rcheckbook"
  url "https://github.com/bryceac/rcheckbook/archive/refs/tags/v0.7.2.tar.gz"
  sha256 "4b2a0d3198c031ae90cc0dc00449c03f80b320253402ac4d6c557ec484f6f10b"
  license "MIT"

  depends_on "llvm" => :build
  depends_on "rust" => :build

  # deny_network_access!

  def install
    system "cargo", "install", "--root", prefix, "--path", "."
    man1.install "man/rcheckbook.1"
    man1.install "man/rcheckbook-add.1"
    man1.install "man/rcheckbook-export.1"
    man1.install "man/rcheckbook-import.1"
    man1.install "man/rcheckbook-list.1"
    man1.install "man/rcheckbook-remove.1"
    man1.install "man/rcheckbook-summary.1"
    man1.install "man/rcheckbook-update.1"
  end

  test do
    system bin/"rcheckbook", "--version"
  end
end
