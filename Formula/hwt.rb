class Hwt < Formula
  desc "Git worktrees as Herdr spaces, with a ledger for parallel coding agents"
  homepage "https://github.com/yun-sangho/hwt"
  version "0.4.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.11/hwt-darwin-arm64"
      sha256 "66c8831a731d81d3fdcc31f933c12e15edf9b69e5cc0024be185dbc18686e021"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.11/hwt-darwin-x64"
      sha256 "a19e9bd787b0811af6907ae1686db739e77d63da963735a4ece8b272bc4d36de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.11/hwt-linux-arm64"
      sha256 "35c4875405122bdf994f7a5b9ea9005ed77f21b882f44fa62766ffa6892550f0"
    end
    on_intel do
      url "https://github.com/yun-sangho/hwt/releases/download/v0.4.11/hwt-linux-x64"
      sha256 "cc60769ec2eac5bb087a4dc54c62d2a344973cc94269553f30ec1e36b24488da"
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
