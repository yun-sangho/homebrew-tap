class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.24"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.24/hwt-darwin-arm64"
      sha256 "245b9e5c816fbae960397444cb972334a5fabb3aee181592c3648746de9823de"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.24/hwt-darwin-x64"
      sha256 "bdc09aa53c93d66ad25e2aa7aff64dabb848a31e16f9d072f18ec4211f714399"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.24/hwt-linux-arm64"
      sha256 "b404ce6249e36e0ffd5db71d1a15eb5daa48d7c9954b2d7b0b18cb906ba89f48"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.24/hwt-linux-x64"
      sha256 "08a908f45fb8b7dc5697f55aa4b616bdba8f4335dd496b19e6cb90b10b4dbccd"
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
