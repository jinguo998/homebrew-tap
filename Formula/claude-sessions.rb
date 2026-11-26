class ClaudeSessions < Formula
  desc "TUI dashboard for browsing and resuming AI coding sessions"
  homepage "https://github.com/jinguo998/claude-sessions"

  on_macos do
    on_arm do
      url "https://github.com/jinguo998/claude-sessions/releases/download/v0.3.0/claude-sessions_v0.3.0_darwin_arm64.tar.gz"
      sha256 "bba474c62b4a21a6ed8684219ade4ed094d62d5816b8137db097cce21e33a751"
    end

    on_intel do
      url "https://github.com/jinguo998/claude-sessions/releases/download/v0.3.0/claude-sessions_v0.3.0_darwin_amd64.tar.gz"
      sha256 "762f20965bcafcf1f01948e8b08119114b2535f26d32021a768cecf49ae87509"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinguo998/claude-sessions/releases/download/v0.3.0/claude-sessions_v0.3.0_linux_arm64.tar.gz"
      sha256 "f95363bedbab68676b3cb64729271b6f6dfb1318b3c0d0c26ad0e8778ee51fd7"
    end

    on_intel do
      url "https://github.com/jinguo998/claude-sessions/releases/download/v0.3.0/claude-sessions_v0.3.0_linux_amd64.tar.gz"
      sha256 "bd893890e1bd21b2b1addb81007b390b1ff2dcc4f2c7d9d6c811e78c676ecd43"
    end
  end

  def install
    bin.install "claude-sessions"
  end

  test do
    assert_match "claude-sessions v#{version}", shell_output("#{bin}/claude-sessions --version")
  end
end
