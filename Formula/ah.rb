class Ah < Formula
  desc "Agent History - cross-agent session search CLI"
  homepage "https://github.com/nihen/ah"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.9.0/ah-darwin-arm64"
      sha256 "7d620c589e7c1046ad9c916e68fd70d10d3f7cf7b5eb6ca0f2794e6758f7da37"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.9.0/ah-darwin-x86_64"
      sha256 "ecd06157c43484007adccc5f0623d9d7bea83e213c60785b6b4de0dc47a44e97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.9.0/ah-linux-arm64"
      sha256 "ce4f01021b36c7954b14a220258c51765ee2b44e4568bff4ffb8fd98822841e0"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.9.0/ah-linux-x86_64"
      sha256 "8b039fbb8c2618791b678a99187d48bde7d8b37dc0220f5b35456fd6aec94ebd"
    end
  end

  def install
    bin.install Dir["ah-*"].first => "ah"
  end

  test do
    assert_match "ah", shell_output("#{bin}/ah --version")
  end
end
