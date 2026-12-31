class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.5.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.11/zsass-v0.5.11-macos-aarch64.tar.gz"
      sha256 "65f8b2226cf969d83643ccd257033a4e52d1bee011f33253123fd72d3385c02a"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.11/zsass-v0.5.11-macos-x86_64.tar.gz"
      sha256 "a66ad3de0b522d146c0ee71aa7db25a3929edfe6292fbb11c01e8c8b845aa4b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.11/zsass-v0.5.11-linux-aarch64.tar.gz"
      sha256 "8e6bdadbdc08cc9173370ab3ef872674e37e976b0a15eabbdf9750e543210610"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.11/zsass-v0.5.11-linux-x86_64.tar.gz"
      sha256 "e7bb2a60418764c1d1408e6f9c3346fe123bb1edfd9bd9638ed146285f9f7638"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
