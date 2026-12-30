class Ah < Formula
  desc "Agent History - cross-agent session search CLI"
  homepage "https://github.com/nihen/ah"
  version "0.12.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.12.3/ah-darwin-arm64"
      sha256 "4228fe386c1dd9a98cc64a03735a7f187767ad549099b27b0d272f0f89a5f692"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.12.3/ah-darwin-x86_64"
      sha256 "1ade015e979fdb31884606078bf7d0651b000c7b6757181963d2b7291a321ea5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.12.3/ah-linux-arm64"
      sha256 "af5215b965147c3532f83f9ca78240ec53c05114fe975aa62d5ee32c6d4f7ea6"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.12.3/ah-linux-x86_64"
      sha256 "427ce87b07e755d41bb172a4ae2efdd436058a2f176630104c0521ecf8d2fe15"
    end
  end

  def install
    bin.install Dir["ah-*"].first => "ah"
  end

  test do
    assert_match "ah", shell_output("#{bin}/ah --version")
  end
end
