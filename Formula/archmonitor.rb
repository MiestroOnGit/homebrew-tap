# Written by .github/scripts/homebrew-formula.sh on each release.
class Archmonitor < Formula
  desc "Architecture fitness checker for many languages"
  homepage "https://github.com/MiestroOnGit/archMonitor"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.6.0/archmonitor-macos-aarch64.tar.gz"
      sha256 "3a20b333ac524359b9fd92571077ed84582e7b5145c0a5e0b106560a98c453c1"
    end
    on_intel do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.6.0/archmonitor-macos-x86_64.tar.gz"
      sha256 "4bd69a510aa149c7a9edb0b717929be8e1b72ad9e2fb2cb6de8b6f72c41a75b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.6.0/archmonitor-linux-aarch64.tar.gz"
      sha256 "ebbce164380acaf255e49be831ab47e9914e6445a7f8f282218552db11646844"
    end
    on_intel do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.6.0/archmonitor-linux-x86_64.tar.gz"
      sha256 "70724de6ba0bffd5eda3752b65adeca77e5a07900f2f00da05450f125d7e471c"
    end
  end

  def install
    bin.install "archmonitor", "cargo-archmonitor"
  end

  test do
    system bin/"archmonitor", "rules"
  end
end
