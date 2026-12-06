class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.13/hwt-darwin-arm64"
      sha256 "c13b4860485d043a5ca74167adb0d965a54ec0db970518cb7c4b0bfe04069a62"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.13/hwt-darwin-x64"
      sha256 "78dd1ea55e09ca4e05efca48222084b47f7a746f69daf2615ec06aaf119fbf23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.13/hwt-linux-arm64"
      sha256 "ece0104c2496cf575d22f16b3b7d8149ee5c57e0b8eca09d1960a610e1d2a7b5"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.13/hwt-linux-x64"
      sha256 "816c83e8ab92fed74b90f418c1379ac79600eda4b545be17602316f173f13f80"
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
