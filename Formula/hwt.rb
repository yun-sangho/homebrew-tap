class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.10/hwt-darwin-arm64"
      sha256 "a0d7ffbf83cb11fec286a72ebd29f6a3b6ae6991c43b45574419743de369a502"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.10/hwt-darwin-x64"
      sha256 "213c7c9cc92d0c0c4e7fa5293189cbad888525e7d9627301ec1aa9b8cc60a51f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.10/hwt-linux-arm64"
      sha256 "31ce36b10affa76f837e599334158f26fd41dcb9b4562bd993e6367cdcd89c22"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.10/hwt-linux-x64"
      sha256 "ae55c134520b9e7fe051a7f500459752026d38998795ea6b4cf3a1cceb02845e"
    end
  end

  def install
    bin.install Dir["hwt-*"].first => "hwt"
  end

  def caveats
    <<~EOS
      hwt needs the Herdr app (herdr-app and hc) running for `hwt new`.
      Give your agents the hwt skill and session-start wiring, then check:

        hwt install all --lang en    # or ko; claude | codex | all
        hwt doctor
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/hwt --version").strip
    assert_match "usage", shell_output("#{bin}/hwt task add --help")
  end
end
