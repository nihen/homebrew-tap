class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.5.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.4/zsass-v0.5.4-macos-aarch64.tar.gz"
      sha256 "9b0ace50e5c2cbb1939fefddf9a5a562e55b0fe627a9195cb1b318296458d963"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.4/zsass-v0.5.4-macos-x86_64.tar.gz"
      sha256 "75902df61704ae04cdc4a8efc8b25e0785270266e20d668a7aa23d7580b4c590"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.4/zsass-v0.5.4-linux-aarch64.tar.gz"
      sha256 "ae86e6075f23d9060326dc0da95a5cb45b7f96a139d22794c5325ed034209636"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.4/zsass-v0.5.4-linux-x86_64.tar.gz"
      sha256 "fbebc3c6ecec85a136479513a9dc9ea3cb3d3f8902c95309f395632fd13a109b"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
