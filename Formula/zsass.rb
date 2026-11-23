class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.4.2/zsass-v0.4.2-macos-aarch64.tar.gz"
      sha256 "1cc473cd5bf5f84d6684fd4da462809778fb2eb1c026aff6e76e0a285bfbafc5"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.4.2/zsass-v0.4.2-macos-x86_64.tar.gz"
      sha256 "b6438dee10d110136227ce6ef3da519f92b802cafdf33351fe61390dc5d7ed58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.4.2/zsass-v0.4.2-linux-aarch64.tar.gz"
      sha256 "20143c947ad3092b13eddb2f27489383e4974bc4d0cc2fac1640aa76ef1e356d"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.4.2/zsass-v0.4.2-linux-x86_64.tar.gz"
      sha256 "728cadac638a4e44774d655570b3112d18b63c226802b3a5176b4de09eaf45b2"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
