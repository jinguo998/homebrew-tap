class AgentSessions < Formula
  desc "TUI dashboard for browsing and resuming AI coding sessions"
  homepage "https://github.com/jinguo998/agent-sessions"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jinguo998/agent-sessions/releases/download/v0.4.0/agent-sessions_v0.4.0_darwin_arm64.tar.gz"
      sha256 "5b0287b6dea3ee24414b430156b3a37565678a582aa4b4aac1591d43ffefebda"
    end

    on_intel do
      url "https://github.com/jinguo998/agent-sessions/releases/download/v0.4.0/agent-sessions_v0.4.0_darwin_amd64.tar.gz"
      sha256 "7c640cd10b3282b8beee66dd611ef06ca2c8b11972f4ff3e7b8391eda2af3bdb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinguo998/agent-sessions/releases/download/v0.4.0/agent-sessions_v0.4.0_linux_arm64.tar.gz"
      sha256 "7bbe384371575717428e7044a2b4252c9c9c1e851f5a0053408be75824345885"
    end

    on_intel do
      url "https://github.com/jinguo998/agent-sessions/releases/download/v0.4.0/agent-sessions_v0.4.0_linux_amd64.tar.gz"
      sha256 "f25679f6cc331527747ab8e338e3dff1714344c80ce3380f1a6b9453492ddf42"
    end
  end

  def install
    bin.install "agent-sessions"
  end

  test do
    assert_match "agent-sessions v#{version}", shell_output("#{bin}/agent-sessions --version")
  end
end
