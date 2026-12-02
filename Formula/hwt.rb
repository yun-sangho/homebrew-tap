class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.6/hwt-darwin-arm64"
      sha256 "9c11d1be068390603de1bcfbab515ea0f9d24e765238a95e120d82a50c82ce22"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.6/hwt-darwin-x64"
      sha256 "80aaea54304a6ae359cf4fc3348f8bed1373d3acde131a2bbfae581a66efe910"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.6/hwt-linux-arm64"
      sha256 "8a133a13fbefb32cc92aa2923d3883870bc927a666b9f04af58fcf19d1e7ff9f"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.6/hwt-linux-x64"
      sha256 "0cb2df385c90709e9f62f2b20d506893473d50cffb152840d1684684a85e82f4"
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
