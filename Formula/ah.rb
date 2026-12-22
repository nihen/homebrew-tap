class Ah < Formula
  desc "Agent History - cross-agent session search CLI"
  homepage "https://github.com/nihen/ah"
  version "0.12.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.12.2/ah-darwin-arm64"
      sha256 "065d9476e6fa566630b77191cc473436c9f46f26b28f494d6f04976f0e60d4e4"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.12.2/ah-darwin-x86_64"
      sha256 "80437df1a2fed21220e1e56b7d884c9f8744321b2d7a047601ea105f3885cc10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.12.2/ah-linux-arm64"
      sha256 "53d713c22f5d02ea285a9ac4f6cd40a782640eb49fee1ad7479bcd256ae611a0"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.12.2/ah-linux-x86_64"
      sha256 "4dfb8bb24426469f2b9490fffab6600221c0d3abec8786f6f5e1968a14493cf4"
    end
  end

  def install
    bin.install Dir["ah-*"].first => "ah"
  end

  test do
    assert_match "ah", shell_output("#{bin}/ah --version")
  end
end
