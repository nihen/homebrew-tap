class Ah < Formula
  desc "Agent History - cross-agent session search CLI"
  homepage "https://github.com/nihen/ah"
  version "0.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.12.1/ah-darwin-arm64"
      sha256 "1ab6d8bff2c5bf2d27d6d85477eeb61740dfb6020baf3a9a247c982fdfbad8be"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.12.1/ah-darwin-x86_64"
      sha256 "83a64cb037d8dfb4843a1057921e6f776c4f8cc126030c9aa14b866fd4294c71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.12.1/ah-linux-arm64"
      sha256 "859c678e6d7f8a0d34b438ae47c1a66d30800c6d5948ba35f9db1964112fbad9"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.12.1/ah-linux-x86_64"
      sha256 "8c187a48bbdc2b9719f893aab93e4fabddcb7a97322b6e445a66f64526b8f585"
    end
  end

  def install
    bin.install Dir["ah-*"].first => "ah"
  end

  test do
    assert_match "ah", shell_output("#{bin}/ah --version")
  end
end
