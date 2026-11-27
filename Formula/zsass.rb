class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.0/zsass-v0.5.0-macos-aarch64.tar.gz"
      sha256 "944b3461a04fdc2f729e500fd7a64a0779972ce6f5ee08e7d077810b2b679294"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.0/zsass-v0.5.0-macos-x86_64.tar.gz"
      sha256 "a04ded5a759fcfb9a2b1ae1d067e0f94d5ffeb82bb4e55de36178197cb707493"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.0/zsass-v0.5.0-linux-aarch64.tar.gz"
      sha256 "57f79dab414e381565de94371b7eb030ea425d08f5894845b8989194adce059e"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.0/zsass-v0.5.0-linux-x86_64.tar.gz"
      sha256 "7666183ed7775bc4ab36d0e824859362a8cc881914e57fb6ffb5e84951bf494c"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
