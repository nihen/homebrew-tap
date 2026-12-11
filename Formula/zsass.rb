class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.5.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.8/zsass-v0.5.8-macos-aarch64.tar.gz"
      sha256 "a029e96aecdf55275e7ebaf492f34fd64eafa76212d669ae30ec276998d72a98"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.8/zsass-v0.5.8-macos-x86_64.tar.gz"
      sha256 "a73c59a1876075f7a94c708eb50f50ec4f2552864177859f20e4eb6d79755ba1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.8/zsass-v0.5.8-linux-aarch64.tar.gz"
      sha256 "89dd6bd91af8d85f4bdf8f42a55b538b5231070cff891aeaa1ad7ed3f415d1e9"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.8/zsass-v0.5.8-linux-x86_64.tar.gz"
      sha256 "609c7cb338b9210b5e2a2580cc51f53c4bdf792cca8f5caeb5bf7645bb9afb04"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
