# Written by .github/scripts/homebrew-formula.sh on each release.
class Archmonitor < Formula
  desc "Architecture fitness checker for many languages"
  homepage "https://github.com/MiestroOnGit/archMonitor"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.9.0/archmonitor-macos-aarch64.tar.gz"
      sha256 "7c32ea35fce0e61a64405685e82007ba3f69bf7ce44841ee01dc89adef5da58e"
    end
    on_intel do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.9.0/archmonitor-macos-x86_64.tar.gz"
      sha256 "1db09918be088f5dce2ba51afeea8dc5ca00507a83322451884e5e0bf996cc36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.9.0/archmonitor-linux-aarch64.tar.gz"
      sha256 "a91d9a509496c92d30d2cf363939a5ce3bc372eac9fba2aa56710e7b6ef8ae02"
    end
    on_intel do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.9.0/archmonitor-linux-x86_64.tar.gz"
      sha256 "0064c366d1458e41f784e4915923931e6a64f8f1136a695870d700cc43820035"
    end
  end

  def install
    bin.install "archmonitor", "cargo-archmonitor"
  end

  test do
    system bin/"archmonitor", "rules"
  end
end
