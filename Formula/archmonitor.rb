# Written by .github/scripts/homebrew-formula.sh on each release.
class Archmonitor < Formula
  desc "Architecture fitness checker for many languages"
  homepage "https://github.com/MiestroOnGit/archMonitor"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.5.0/archmonitor-macos-aarch64.tar.gz"
      sha256 "3a7cb54a5c2a52a90da0948ff41d8d3cf5228c1449dfce7d3d327917ff4b8a1f"
    end
    on_intel do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.5.0/archmonitor-macos-x86_64.tar.gz"
      sha256 "347fcf3a5a955bd56d07e69321172dcef813cf44694a7c6364bb0f47bcc1f29e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.5.0/archmonitor-linux-aarch64.tar.gz"
      sha256 "e43ca6c92f0e73341cd0bac4085f1874e58dec7a1fd802c25f67825a806fe7c9"
    end
    on_intel do
      url "https://github.com/MiestroOnGit/archMonitor/releases/download/v0.5.0/archmonitor-linux-x86_64.tar.gz"
      sha256 "da67e5468a0a2bdfa322d80a0f8fe34505b8d64dc888787c98627b2a902dafb3"
    end
  end

  def install
    bin.install "archmonitor", "cargo-archmonitor"
  end

  test do
    system bin/"archmonitor", "rules"
  end
end
