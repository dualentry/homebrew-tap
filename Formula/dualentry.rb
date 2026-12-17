class Dualentry < Formula
  desc "DualEntry accounting CLI"
  homepage "https://github.com/dualentry/dualentry-cli"
  version "0.1.23"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dualentry/dualentry-cli/releases/download/v0.1.23/dualentry-macos-arm64.tar.gz"
      sha256 "b486fe214770d019a60374b3e1a5a8a0afc1bc7a0a38be3d462e54a7c96bb272"
    else
      url "https://github.com/dualentry/dualentry-cli/releases/download/v0.1.23/dualentry-macos-x86_64.tar.gz"
      sha256 "64973ed6cbaf11680ee14a8fd2862da8a13bfed7d6330cd018b3dcaa326c3c80"
    end
  end

  on_linux do
    url "https://github.com/dualentry/dualentry-cli/releases/download/v0.1.23/dualentry-linux-x86_64.tar.gz"
    sha256 "7c2dc8f6bd073c1d07d98331d1fa5ea572af9605537f4cf4b8b7e1f553d953e3"
  end

  def install
    libexec.install "dualentry"
    libexec.install "_internal"
    bin.install_symlink libexec/"dualentry"
  end

  test do
    assert_match "dualentry-cli", shell_output("#{bin}/dualentry --version")
  end
end
