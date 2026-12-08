class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.5.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.6/zsass-v0.5.6-macos-aarch64.tar.gz"
      sha256 "3d4107a8285fddc93027080602bc1c12e5af164e0bb546ab5027e26b30a09cb3"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.6/zsass-v0.5.6-macos-x86_64.tar.gz"
      sha256 "56a36229a0ecd60583b7c9a87dfeb2a40a0b78285e8a7289d81eae81062b9987"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.6/zsass-v0.5.6-linux-aarch64.tar.gz"
      sha256 "af61451f9f20b9a98d5615916cc16a1da4a26ceabea273eeca596740cdb09ef4"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.6/zsass-v0.5.6-linux-x86_64.tar.gz"
      sha256 "e2030fbd9642e423e454c12ccda1a9cd2c74366826c932333801ba8dd1823231"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
