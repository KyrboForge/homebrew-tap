class AocToolkit < Formula
  desc "Toolkit for solving Advent of Code problems"
  homepage "https://github.com/KyrboForge/aoc-toolkit"
  if Hardware::CPU.arm?
    url "https://github.com/KyrboForge/aoc-toolkit/releases/download/v0.1.0-rc.1/aoc-toolkit-v0.1.0-rc.1-aarch64-apple-darwin.tar.gz"
    sha256 "5ba36d087c5ea2f41d40a9b82fce666aaed425f516ada8b2a477b2b2fd0e4fd4"
  else
    url "https://github.com/KyrboForge/aoc-toolkit/releases/download/v0.1.0-rc.1/aoc-toolkit-v0.1.0-rc.1-x86_64-apple-darwin.tar.gz"
    sha256 "be3fccc4d7be077b709279d869b77bb375f482e5dbdf8cc0fac7a06c81eb6738"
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
