class Ah < Formula
  desc "Agent History - cross-agent session search CLI"
  homepage "https://github.com/nihen/ah"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.11.0/ah-darwin-arm64"
      sha256 "17561fd80b19c241068e2e3ba27c9c1385a7b09e5979c750e832d613a6b64d16"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.11.0/ah-darwin-x86_64"
      sha256 "9393bebfb130bba17a269653c2f913529def50854fddb25def892b9add23c85b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.11.0/ah-linux-arm64"
      sha256 "8cf42eaa60c3b6d0396473878df44520d5b4d9c7af4b0e0e18f9ed2d0ff9ec17"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.11.0/ah-linux-x86_64"
      sha256 "85b3abf66b89fa8532b0599985bda52ae36ee5b0ea0d87ede862df5f2d4d6e8f"
    end
  end

  def install
    bin.install Dir["ah-*"].first => "ah"
  end

  test do
    assert_match "ah", shell_output("#{bin}/ah --version")
  end
end
