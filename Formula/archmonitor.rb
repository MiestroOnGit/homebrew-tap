# Written by .github/scripts/homebrew-formula.sh on each release.
class Archmonitor < Formula
  desc "Architecture fitness checker for many languages"
  homepage "https://github.com/MiestroOnGit/archMonitor"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.4.0/archmonitor-macos-aarch64.tar.gz"
      sha256 "eddc82ffd020b88a1e19d3559e02050d691563949cfeb6d55203fc81f5dc9a58"
    end
    on_intel do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.4.0/archmonitor-macos-x86_64.tar.gz"
      sha256 "42cdc7719123a9fa10c64e12122faed07bbe528645182bab60eae337507bfd7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.4.0/archmonitor-linux-aarch64.tar.gz"
      sha256 "2a3cbe4fc941fc483d83206e286e584428caf97ba0d57d3ca2de48d044f121c5"
    end
    on_intel do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.4.0/archmonitor-linux-x86_64.tar.gz"
      sha256 "7a57e688a72b25e94f4a9d0054405e607ca0b5c1ad86988178d5e53db3167fbd"
    end
  end

  def install
    bin.install "archmonitor", "cargo-archmonitor"
  end

  test do
    system bin/"archmonitor", "rules"
  end
end
