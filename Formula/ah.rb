class Ah < Formula
  desc "Agent History - cross-agent session search CLI"
  homepage "https://github.com/nihen/ah"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.7.0/ah-darwin-arm64"
      sha256 "4b5814a4e1a5645680eceb4b17b5e8758d724f6f5ce08ea361702c8606bab071"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.7.0/ah-darwin-x86_64"
      sha256 "4e19807725bea945ebcb90859c730dee642a389ce80717fd85035797077a46e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.7.0/ah-linux-arm64"
      sha256 "5792c1ea22751b33abbc2eb1035490071f13db3794423c320ae29396abf3417a"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.7.0/ah-linux-x86_64"
      sha256 "89496e1a995580ed02d1613bb250b4fc922e0f12b207ebb0c6dfe9efeae24a57"
    end
  end

  def install
    bin.install Dir["ah-*"].first => "ah"
  end

  test do
    assert_match "ah", shell_output("#{bin}/ah --version")
  end
end
