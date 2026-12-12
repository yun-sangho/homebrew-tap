class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.23/hwt-darwin-arm64"
      sha256 "5f83914e6ba17fffa8fd29b229f990cd7d8ba184249728649eb9f306879e4278"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.23/hwt-darwin-x64"
      sha256 "865e9e8f4843faf978370e11303c9c343b113d80a147f985b370ee47cf15b0ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.23/hwt-linux-arm64"
      sha256 "0498ab61a55cc1bef97c979c0c8be7208117226ebbde2e27efb42d9ebe53ae45"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.23/hwt-linux-x64"
      sha256 "8d1f27674fde64226785321e615a7199a901233ec76e8aabc922a50f4f07a7de"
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
