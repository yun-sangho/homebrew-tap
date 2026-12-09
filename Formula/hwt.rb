class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.15/hwt-darwin-arm64"
      sha256 "1591989b0f763cb74dffee78f648ad4a4b036c6678201f927b21e1cf213cf17c"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.15/hwt-darwin-x64"
      sha256 "847b099a7d7ff63c0e6a030581663ed004140fbc6386af131b489d14aa0725a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.15/hwt-linux-arm64"
      sha256 "91777805c022212a2151b610dd1d1e903a12c74a2afd79ea7eb22a9fff4b308b"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.15/hwt-linux-x64"
      sha256 "a7f585c14b738f801c4e6fb4ba19990a182725dde8ab01aedb181eb4675fde5c"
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
