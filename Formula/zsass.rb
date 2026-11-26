class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.4.4/zsass-v0.4.4-macos-aarch64.tar.gz"
      sha256 "d8abf19ed89d25a7d13b4bbde366586e29759e53e839c6411140834cb1905d94"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.4.4/zsass-v0.4.4-macos-x86_64.tar.gz"
      sha256 "a44977452824dc6c9cb0101b1faedfa80b1619bd0bb3a3f941a9b1d508eda11c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.4.4/zsass-v0.4.4-linux-aarch64.tar.gz"
      sha256 "26188255d6b08e6c8268681ba3b536ff9b25b8151046dbd99b792638652da9ae"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.4.4/zsass-v0.4.4-linux-x86_64.tar.gz"
      sha256 "d08620b8c4fa4100fd4ce91ca53245f8ff4af9091abcb34bfc9110c887e06818"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
