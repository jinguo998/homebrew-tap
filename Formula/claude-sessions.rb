class ClaudeSessions < Formula
  desc "TUI dashboard for browsing and resuming AI coding sessions"
  homepage "https://github.com/jinguo998/claude-sessions"

  on_macos do
    on_arm do
      url "https://github.com/jinguo998/claude-sessions/releases/download/v0.1.0/claude-sessions_v0.1.0_darwin_arm64.tar.gz"
      sha256 "8614347f9022e109113e80039b1e9a007da18ed8f5dce9cfdc06ad0bb40d12a9"
    end

    on_intel do
      url "https://github.com/jinguo998/claude-sessions/releases/download/v0.1.0/claude-sessions_v0.1.0_darwin_amd64.tar.gz"
      sha256 "4a7b50f9dfbe53cd5f72f8e29553b665f6e236e119189f85e6133406a641a9d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jinguo998/claude-sessions/releases/download/v0.1.0/claude-sessions_v0.1.0_linux_arm64.tar.gz"
      sha256 "434d1db034c3d51e784d5c4ca3df1326e4dbd61be807f18a8431e7387d84a404"
    end

    on_intel do
      url "https://github.com/jinguo998/claude-sessions/releases/download/v0.1.0/claude-sessions_v0.1.0_linux_amd64.tar.gz"
      sha256 "e593fd769c74816f1d2bc73ebc4be4985b281effbe72e025a2cd47b2709ac51e"
    end
  end

  def install
    bin.install "claude-sessions"
  end

  test do
    assert_match "claude-sessions v#{version}", shell_output("#{bin}/claude-sessions --version")
  end
end
