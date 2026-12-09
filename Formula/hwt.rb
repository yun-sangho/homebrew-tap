class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.14/hwt-darwin-arm64"
      sha256 "b5f842000155bdf345e12b22aa09b3e38905b6ddafc224dea8d78b690f2d3835"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.14/hwt-darwin-x64"
      sha256 "dd9fdc0c15650a687e2d77350d15595c99775f2a01738058bb1fae32779a7b4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.14/hwt-linux-arm64"
      sha256 "6a3db3404f6f0a7438f192e45e50f2e8e8f037db4148183ce73af30739c3b9bd"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.14/hwt-linux-x64"
      sha256 "3345d7ced083ede28f31e58f94f668e66966843a3ff20bd1536ec8a26ece596e"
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
