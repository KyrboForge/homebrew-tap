class Binloom < Formula
  desc "Repository-local manager for pinned developer tools"
  homepage "https://github.com/KyrboForge/binloom"
  version "0.4.0"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on :macos

  on_arm do
    url "https://github.com/KyrboForge/binloom/releases/download/v0.4.0/binloom_macos_aarch64.gz"
    sha256 "b8ad0ed5b84229e32800f9a9b853b3a7a4a5ca890bcec62ae02ebec3fe7518c7"
  end
  on_intel do
    url "https://github.com/KyrboForge/binloom/releases/download/v0.4.0/binloom_macos_x86_64.gz"
    sha256 "ba349957a5b791d2247659ef72cfeb5159c5ff3acb10a6466ece353190b75b97"
  end

  def install
    bin.install "binloom"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/binloom --version")
  end
end
