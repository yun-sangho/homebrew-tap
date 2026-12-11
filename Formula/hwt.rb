class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.21"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.21/hwt-darwin-arm64"
      sha256 "a9d9b8c987d9bdd9d04bb3c54459768398bd3a628958e5cd505e753fcce280ab"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.21/hwt-darwin-x64"
      sha256 "a7d797d309692a538ab6ea9bf4dcd3356b79286fe8d98bc93deaafb5338b739e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.21/hwt-linux-arm64"
      sha256 "b5a4157a5b6276a96fcabe3418c0b995546718185516536ea75ba890fba751b3"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.21/hwt-linux-x64"
      sha256 "983e70936e733564b71a23f3981233ba1f419027bf387b3e21f77e8957fdc711"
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
