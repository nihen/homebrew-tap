class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.4.1/zsass-v0.4.1-macos-aarch64.tar.gz"
      sha256 "3bf66483ec67bd782729709957ebba0f71c598580497b18dd0207e016567a697"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.4.1/zsass-v0.4.1-macos-x86_64.tar.gz"
      sha256 "f92ec9b23081c1f567989dbe446759ead974b7238731af261060773d04a091cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.4.1/zsass-v0.4.1-linux-aarch64.tar.gz"
      sha256 "1eff4f700d5ed50959eca42afc05a02104ce1f621013ccb0328b77178611a94d"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.4.1/zsass-v0.4.1-linux-x86_64.tar.gz"
      sha256 "6de984100091588837f1201b7d19eb24316428aa30f95950320014fc354745f0"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
