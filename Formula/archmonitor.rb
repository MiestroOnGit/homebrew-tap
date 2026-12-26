# Written by .github/scripts/homebrew-formula.sh on each release.
class Archmonitor < Formula
  desc "Architecture fitness checker for many languages"
  homepage "https://github.com/MiestroOnGit/archMonitor"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.7.0/archmonitor-macos-aarch64.tar.gz"
      sha256 "0362631d656bd0de8ccaf03dd6e2f97418d2c6d7f0f0159e2c18e5cd0624cc8c"
    end
    on_intel do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.7.0/archmonitor-macos-x86_64.tar.gz"
      sha256 "e1fe326b03a2efc7c65ea00aca6b56c990ad4417c79cd1e822ddd17488350296"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.7.0/archmonitor-linux-aarch64.tar.gz"
      sha256 "8e894f86461e0ff637fcf8ab16f5eaab3ee3cb9ff9e05baa890bd14c5239ac80"
    end
    on_intel do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.7.0/archmonitor-linux-x86_64.tar.gz"
      sha256 "11911fa7f5556d34f3bc8775e54c9e1cb7752d0be88d538b9e86e6d32ad37a0c"
    end
  end

  def install
    bin.install "archmonitor", "cargo-archmonitor"
  end

  test do
    system bin/"archmonitor", "rules"
  end
end
