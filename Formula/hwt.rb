class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.8/hwt-darwin-arm64"
      sha256 "ac7616c0671251b610108b383f1cb5ac72af1ff59faf07d8cef4ce869bceb771"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.8/hwt-darwin-x64"
      sha256 "fcb0be9b67024551fa27f420c7b6cb16f9afd04515465919a23bd65639525482"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.8/hwt-linux-arm64"
      sha256 "52b32112067a3cc2ee2a66814c1dee57f87f1e290da4d2d1ebdfe433d472aee6"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.8/hwt-linux-x64"
      sha256 "9c5cc00fa9978eeaf1a648fa16019ebdbfa45c6ecaab14d1543cb28f496f889f"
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
