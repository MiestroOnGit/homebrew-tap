# Written by .github/scripts/homebrew-formula.sh on each release.
class Archmonitor < Formula
  desc "Architecture fitness checker for many languages"
  homepage "https://github.com/MiestroOnGit/archMonitor"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.8.0/archmonitor-macos-aarch64.tar.gz"
      sha256 "a471189e3c42fa26ac2a7fe6bc3da4ec85701ce3a2bc0e502d034d95c10f473d"
    end
    on_intel do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.8.0/archmonitor-macos-x86_64.tar.gz"
      sha256 "475ba2824ff9f74406ef5af3e6d6c7439e65d956bfb4e2bf6b3bb8f4b8d3799e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.8.0/archmonitor-linux-aarch64.tar.gz"
      sha256 "a9add5187b69367e615679b860a76fcc8df989ab91172f72494e4199b76bddbb"
    end
    on_intel do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.8.0/archmonitor-linux-x86_64.tar.gz"
      sha256 "5169c9b3584fe20afe46cd325c1561c065d626ad4b77caa66abdf4b48e977db1"
    end
  end

  def install
    bin.install "archmonitor", "cargo-archmonitor"
  end

  test do
    system bin/"archmonitor", "rules"
  end
end
