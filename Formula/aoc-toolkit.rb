class AocToolkit < Formula
  desc "Toolkit for solving Advent of Code problems"
  homepage "https://github.com/KyrboForge/aoc-toolkit"
  version "0.1.0-alpha.4"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/KyrboForge/aoc-toolkit/releases/download/v0.1.0-alpha.4/aoc-toolkit-v0.1.0-alpha.4-aarch64-apple-darwin.tar.gz"
    sha256 "0d7c277d929cc8a3bc7c15aa5220e1cc138ef70139933cd97c7a194bc099c1b3"
  end
  on_intel do
    url "https://github.com/KyrboForge/aoc-toolkit/releases/download/v0.1.0-alpha.4/aoc-toolkit-v0.1.0-alpha.4-x86_64-apple-darwin.tar.gz"
    sha256 "5413c2bd97d652af593301c8a1bb64442e2085d488390878166fcaafdbd61b90"
  end

  def install
    bin.install "aoc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aoc --version")
  end
end
