class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.1/zsass-v0.5.1-macos-aarch64.tar.gz"
      sha256 "ed574b21e8c03ee2f85897bccb59e136fe3e0c91536815267fcd46424d8a9c9d"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.1/zsass-v0.5.1-macos-x86_64.tar.gz"
      sha256 "ec1ea69f869922759940e523558fe92795e51f99a5480cd1a09c3fb4f5da282d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.1/zsass-v0.5.1-linux-aarch64.tar.gz"
      sha256 "5042653af00269e3eb24881f62fe1108a39ab1a1235b8da997ed28095c5d3e34"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.1/zsass-v0.5.1-linux-x86_64.tar.gz"
      sha256 "4c723557a0455bd57f70027f707b8d4343dec79c66ada41aa726d0b3b3bce3b3"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
