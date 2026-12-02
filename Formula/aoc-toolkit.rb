class AocToolkit < Formula
  desc "Toolkit for solving Advent of Code problems"
  homepage "https://github.com/KyrboForge/aoc-toolkit"
  version "0.1.0-alpha.5"
  if Hardware::CPU.arm?
    url "https://github.com/KyrboForge/aoc-toolkit/releases/download/v0.1.0-alpha.5/aoc-toolkit-v0.1.0-alpha.5-aarch64-apple-darwin.tar.gz"
    sha256 "6d968cae95afb227b42fcc12b402c68ba0b652e344a9bb396dee15f0ea60923e"
  else
    url "https://github.com/KyrboForge/aoc-toolkit/releases/download/v0.1.0-alpha.5/aoc-toolkit-v0.1.0-alpha.5-x86_64-apple-darwin.tar.gz"
    sha256 "e419d65d47e18e4e9399fd97a41a2e1b22243e63cd86c1abc81ce8e8fbb36d21"
  end
  license "MIT"

  depends_on :macos

  def install
    bin.install "aoc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aoc --version")
  end
end
