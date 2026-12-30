class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.5.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.10/zsass-v0.5.10-macos-aarch64.tar.gz"
      sha256 "02af0c7d09af2b315facd82ad7371951ec8bc465daf136c0cf9fd3b89078050b"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.10/zsass-v0.5.10-macos-x86_64.tar.gz"
      sha256 "4fd61c829a996254352c05781d4544ed18ced8f7b9144c40bdc1292d80ea7954"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.10/zsass-v0.5.10-linux-aarch64.tar.gz"
      sha256 "828fb66f69e7550c58d89570f9dca893204255a7fb60fe68997f91e318229b11"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.10/zsass-v0.5.10-linux-x86_64.tar.gz"
      sha256 "0e754b009eabf062b59b0c5392ebde898a17ddfa148a5014f01e16e6e790a710"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
