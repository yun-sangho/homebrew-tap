class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.12/hwt-darwin-arm64"
      sha256 "5ad456e7a6aa9e30e4380ba5cf15f53978351b999751c87ed06186584a20c4b8"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.12/hwt-darwin-x64"
      sha256 "9e308765ae91b521850d0a4d9cb1fe8caeec84d4fdf9544d7b4625ed3ae7a53e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.12/hwt-linux-arm64"
      sha256 "8d1f7db6aa0f6a0251fb3f6ef3195d8303bcfefbb1bcaae6cb2181fb35e6846e"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.12/hwt-linux-x64"
      sha256 "e33be7067cfe34b4f3ce95274d15983b5473f3c704e5b1adb0e44aa49dfd133d"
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
