class Ah < Formula
  desc "Agent History - cross-agent session search CLI"
  homepage "https://github.com/nihen/ah"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.8.0/ah-darwin-arm64"
      sha256 "f81383bfae95236303a18c11835f08b78ec3223da1c3abb9eac297677ed3885e"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.8.0/ah-darwin-x86_64"
      sha256 "a6a4f508289dc1e0c9cd84f023a5fd6dd7b3c35e29ddc3f27d2d0e8b7db0def1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.8.0/ah-linux-arm64"
      sha256 "16c766af8bfb3b2e1f14123aae133bdce4832e8ec7051719efa73f7a8f54024b"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.8.0/ah-linux-x86_64"
      sha256 "df7f18ab43c51fb8ac035321d6355c162c241371c5790a4a526969665ac757e2"
    end
  end

  def install
    bin.install Dir["ah-*"].first => "ah"
  end

  test do
    assert_match "ah", shell_output("#{bin}/ah --version")
  end
end
