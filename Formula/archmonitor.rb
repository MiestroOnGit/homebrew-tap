# Written by .github/scripts/homebrew-formula.sh on each release.
class Archmonitor < Formula
  desc "Architecture fitness checker for many languages"
  homepage "https://github.com/MiestroOnGit/archMonitor"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.3.0/archmonitor-macos-aarch64.tar.gz"
      sha256 "63d3020a00cf250480e2a2fe9c3142c1fe98494c96e7b2c0592d77ea642c284d"
    end
    on_intel do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.3.0/archmonitor-macos-x86_64.tar.gz"
      sha256 "a0b2ea93eaf77a01b141c9c264e91351eae8bdcb0a2d313c84a906354ac72808"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.3.0/archmonitor-linux-aarch64.tar.gz"
      sha256 "299b044cb5eef7ec8ffe87e1423c6043334b1a1e974ae85912a3fbc117126fe4"
    end
    on_intel do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.3.0/archmonitor-linux-x86_64.tar.gz"
      sha256 "34549fc34491944c7e897401dd8d908a881bcb445750cdf28236e8bd29ad4c69"
    end
  end

  def install
    bin.install "archmonitor", "cargo-archmonitor"
  end

  test do
    system bin/"archmonitor", "rules"
  end
end
