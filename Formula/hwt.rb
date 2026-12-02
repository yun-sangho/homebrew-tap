class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.7/hwt-darwin-arm64"
      sha256 "308e15710810923c48cfd0ef5528f1faf6819f420afa6b1fee68fb0a126ea86c"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.7/hwt-darwin-x64"
      sha256 "bd19c00da8294bd71a472a77dc2bfe9fd371af1f6ad35176b9c7caa4f5f81717"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.7/hwt-linux-arm64"
      sha256 "69384cc3940086efeb8b5b79c7902c9c7f646bdc69601b18cd0dc158c0148f24"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.7/hwt-linux-x64"
      sha256 "5df9fb7615e5dcdcd5957d69dc9a8e6383313bfeb32a2c8bf3b38ca81853d172"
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
