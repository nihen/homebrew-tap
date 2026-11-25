class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.4.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.4.3/zsass-v0.4.3-macos-aarch64.tar.gz"
      sha256 "550e616314c5a5cdf62180a8ce682bc1bba02a6c031b6e8fedcd2622c77a3730"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.4.3/zsass-v0.4.3-macos-x86_64.tar.gz"
      sha256 "71eb03378c3072e08055fb30e3ec72dcb2362e6ddee8b4a78f0295ec5a744b5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.4.3/zsass-v0.4.3-linux-aarch64.tar.gz"
      sha256 "9d61e87ea9b1df83bdb91acb31d7ddf993310773e9577cc4a7e2fdc2b677ba4a"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.4.3/zsass-v0.4.3-linux-x86_64.tar.gz"
      sha256 "c52e59ef97c1d5134992dab758a8a8b8d0a4c83ff284597bb2d17b7f3a1d4d96"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
