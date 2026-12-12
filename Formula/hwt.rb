class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.22/hwt-darwin-arm64"
      sha256 "4f0d63afa90128db1bd42f52490036f4f220009c89b5687705498744875afac0"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.22/hwt-darwin-x64"
      sha256 "55f38b36a6af05ac96a64f08b30422135192e2d02ea0c1ff1e3faedd5522ddfd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.22/hwt-linux-arm64"
      sha256 "776ae0ece81fb4a9ad751f07195306c75bd2a2450eee1649ae1105aa4180416f"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.22/hwt-linux-x64"
      sha256 "8a4557f4c294bca07e87bbebecf3d1a897cfc83f78da8cff0b15ad449d2e70e4"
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
