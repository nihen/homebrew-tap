class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.2/zsass-v0.5.2-macos-aarch64.tar.gz"
      sha256 "a68768e0732b17eaf0c2b13df57bea1fdac5aed443f87ecd5e90a54997304cc4"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.2/zsass-v0.5.2-macos-x86_64.tar.gz"
      sha256 "c4cab30c1b5b74a3ed3d9149c034c7e507a0a595670545d53b5baa75c0ac54a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.2/zsass-v0.5.2-linux-aarch64.tar.gz"
      sha256 "3459c5cb4fda22624c03a5a159dca9982fdd576cc823e393e225e4b868fc890c"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.2/zsass-v0.5.2-linux-x86_64.tar.gz"
      sha256 "ececb637823a33f4afa952eee13589860a8e3ce5ad65a50400b71916f8aa2bbf"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
