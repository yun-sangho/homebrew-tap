class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.18"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.18/hwt-darwin-arm64"
      sha256 "35947d6612b1c99b014f52bbc778c02a329c1cb5495b5210a816004896ce48d9"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.18/hwt-darwin-x64"
      sha256 "3e967aa53e2c8aefed33dc3d2730d66819130a92344d88133c7650a15b6162a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.18/hwt-linux-arm64"
      sha256 "b3a843a840a5d648aa70421000386c9846dcde45a3d24ce6936fb614d8fb44ac"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.18/hwt-linux-x64"
      sha256 "5eda1324d3d56155156851aad0122d099e4ea6b9390a5ccbd83ffe38c29e19c1"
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
