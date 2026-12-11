class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.20"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.20/hwt-darwin-arm64"
      sha256 "5dda4803b35ee5166d634ac59fa069e732ea3f159d2485e38940caa5c1aa42f0"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.20/hwt-darwin-x64"
      sha256 "681b0c9b561e98e110a8ef9da80b4e4ac2ad924cfc6fbfc9a74056d7248cf1b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.20/hwt-linux-arm64"
      sha256 "89192fd091e00a580451549c8b6d83c6235c7fd7425bcbed8a38ba72146d773f"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.20/hwt-linux-x64"
      sha256 "2d2efb0e87fbd2b6916c4b697fc445dfaabbb81a4a678bff7617ffe74cae2f26"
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
