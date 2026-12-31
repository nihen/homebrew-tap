class Ah < Formula
  desc "Agent History - cross-agent session search CLI"
  homepage "https://github.com/nihen/ah"
  version "0.12.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.12.4/ah-darwin-arm64"
      sha256 "9c43f2a2978c9e890ce03b86d0736d7d80e33b15b8d5c897740ce851639ba7b3"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.12.4/ah-darwin-x86_64"
      sha256 "d23c35acf764133d265237c5c9925802a50495eea47f65d3689eb84b3c4f8e27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.12.4/ah-linux-arm64"
      sha256 "3f19b18f42e6f05319b848f20124b119ce21cca13e43ddc3e49eaef8dd20ccc6"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.12.4/ah-linux-x86_64"
      sha256 "d89d8e7ee2d2d96dd65f5fb6c733be0fd2d6dc20b6b7557b2d7d40db272c59b0"
    end
  end

  def install
    bin.install Dir["ah-*"].first => "ah"
  end

  test do
    assert_match "ah", shell_output("#{bin}/ah --version")
  end
end
