class AocToolkit < Formula
  desc "Toolkit for solving Advent of Code problems"
  homepage "https://github.com/KyrboForge/aoc-toolkit"
  if Hardware::CPU.arm?
    url "https://github.com/KyrboForge/aoc-toolkit/releases/download/v0.1.0-beta.1/aoc-toolkit-v0.1.0-beta.1-aarch64-apple-darwin.tar.gz"
    sha256 "319b3f890b29d02bee488687c3739d2fac4f4817b8d5feae978dd46d2c8e5f2f"
  else
    url "https://github.com/KyrboForge/aoc-toolkit/releases/download/v0.1.0-beta.1/aoc-toolkit-v0.1.0-beta.1-x86_64-apple-darwin.tar.gz"
    sha256 "f8ec52eb10c1288fc5585af52509997b0d6ec69783e049c5c2c681fc16a702fe"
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
