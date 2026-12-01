class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.5/hwt-darwin-arm64"
      sha256 "6abdd801c67bd33c07b243304ddb99fbf9c93f8402542774d7782b621ee758b7"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.5/hwt-darwin-x64"
      sha256 "76d0c4306167f829a04111c4cbd6637b06b1c3cb23826aefdf50f63cd8028245"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.5/hwt-linux-arm64"
      sha256 "68c69a503ef8d955df7ca660a328e230e18f914e3b502c5137e18c347720ab41"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.5/hwt-linux-x64"
      sha256 "712597b5249db6aba58d53003c1cb8fa3381346eeacd8c6c1138828313ccfa5e"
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
