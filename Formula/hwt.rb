class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.17/hwt-darwin-arm64"
      sha256 "86d27c86e88f27833da0ce14e0e2514856ffe06e43f7c9e7d68bcda0099c3751"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.17/hwt-darwin-x64"
      sha256 "a939b018dba3da9a17c7162bb8e32bc34e9d88d7fb13c18c8a1a6018eea6b406"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.17/hwt-linux-arm64"
      sha256 "6883592b6d0c9d7ab95deeff8fa04b42082c67c9dbcbb85dd3b606bd8b901082"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.17/hwt-linux-x64"
      sha256 "5685991428c8d2c1cfd0a20c77279e1e0d7f070034178da39f5a97d033d215fa"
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
