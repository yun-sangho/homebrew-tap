class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.9/hwt-darwin-arm64"
      sha256 "3558fbb17ad804507c131d2844f01aee2be2d945ce7faa1a3f1e778ba4c467be"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.9/hwt-darwin-x64"
      sha256 "5d0b24b0ecc3265497935ffd36eeb1a93912494bb0187ef787aa9579683796c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.9/hwt-linux-arm64"
      sha256 "49bfa26f990365422ba59349564ca07b16baa8da7613e266b639544a5beb36c5"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.9/hwt-linux-x64"
      sha256 "8a6201bc6b51a3611fd89462bdbab4932a73831aedd22b55a03db6a68128d694"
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
