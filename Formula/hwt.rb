class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.16/hwt-darwin-arm64"
      sha256 "9da9cdde0f86d331c002449cba98005f5eb0e34aa6fb46d8f4a09801e9225c56"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.16/hwt-darwin-x64"
      sha256 "f72873d429e463ac80420281bc09ae29e9962b6f73c59f5326bfaebeb01fd957"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.16/hwt-linux-arm64"
      sha256 "b753b5c08fb25adf4f09da8f04bcf8b751b9d2ea0b596992fb5b2a516e8a5b45"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.16/hwt-linux-x64"
      sha256 "42e1a870fbd2e9023ed81ac9eb78da92a1d77e211bf8dbb576cbb29df8acec82"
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
