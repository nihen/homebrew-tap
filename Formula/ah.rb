class Ah < Formula
  desc "Agent History - cross-agent session search CLI"
  homepage "https://github.com/nihen/ah"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.10.1/ah-darwin-arm64"
      sha256 "71a305000fb735dd5135c914ad6743342b56ff3c81ef9f560eed092205c905c8"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.10.1/ah-darwin-x86_64"
      sha256 "7cc1d8b7e5d1f9c74a28c5b2f6f5a64dfd55a5763e0125162854547327266727"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.10.1/ah-linux-arm64"
      sha256 "7471ece2f4e927e23b778de929687f970ad9b2454aa3afbf7417693cc029115f"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.10.1/ah-linux-x86_64"
      sha256 "cad22e879227431603e652d61d96acf8f98b4f9e8ba2cd47a922dfa8b37c12e2"
    end
  end

  def install
    bin.install Dir["ah-*"].first => "ah"
  end

  test do
    assert_match "ah", shell_output("#{bin}/ah --version")
  end
end
