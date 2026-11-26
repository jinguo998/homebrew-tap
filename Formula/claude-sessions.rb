class ClaudeSessions < Formula
  desc "TUI dashboard for browsing and resuming AI coding sessions"
  homepage "https://github.com/jinguo998/claude-sessions"

  on_macos do
    on_arm do
      url "https://github.com/jinguo998/claude-sessions/releases/download/v0.2.0/claude-sessions_v0.2.0_darwin_arm64.tar.gz"
      sha256 "32b7e81cf66c8476863f8d4a2be75e04cc678fca7d4b02dd5e168aa9fac1d335"
    end

    on_intel do
      url "https://github.com/jinguo998/claude-sessions/releases/download/v0.2.0/claude-sessions_v0.2.0_darwin_amd64.tar.gz"
      sha256 "eae83ef94babbfea02540d45f8fc87934343a39003b6e3af01db1767e881a747"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinguo998/claude-sessions/releases/download/v0.2.0/claude-sessions_v0.2.0_linux_arm64.tar.gz"
      sha256 "7afe92a67df3172b5c5a09d000f93cd6071c9886d6a7f0066f6dd91d28f67a46"
    end

    on_intel do
      url "https://github.com/jinguo998/claude-sessions/releases/download/v0.2.0/claude-sessions_v0.2.0_linux_amd64.tar.gz"
      sha256 "b0148c8e4a353c32464f847a6351ed295338a6210584b9cec5da3ccc7911973e"
    end
  end

  def install
    bin.install "claude-sessions"
  end

  test do
    assert_match "claude-sessions v#{version}", shell_output("#{bin}/claude-sessions --version")
  end
end
