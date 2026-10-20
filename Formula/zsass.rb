class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.4.0/zsass-v0.4.0-macos-aarch64.tar.gz"
      sha256 "df00236643272355a2b1aaec155efe21877e102d7175f5ca6182b4459ef7913b"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.4.0/zsass-v0.4.0-macos-x86_64.tar.gz"
      sha256 "49d50b2805d38cb05f8a27338248b0f72b7821d52820091428b81e4219175b90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.4.0/zsass-v0.4.0-linux-aarch64.tar.gz"
      sha256 "a860a28048f652c8828904ebba54f39c8e2fadd8e237fbfa5ed1adec8e0f2b50"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.4.0/zsass-v0.4.0-linux-x86_64.tar.gz"
      sha256 "f903a8d7fe4c4b96966901e0452062ee0c6e5be1f3ffc9a96778a99a5a119701"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
