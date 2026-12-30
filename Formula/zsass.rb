class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.5.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.9/zsass-v0.5.9-macos-aarch64.tar.gz"
      sha256 "713b81b6e733932a44e073fac19ee2ec7f6fc8c43a759a2a68d7d5f156ab491b"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.9/zsass-v0.5.9-macos-x86_64.tar.gz"
      sha256 "6a9177fed69392eaf54e42e4718b73748bbb008e29fdc4fddc0456ddc18b215f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.9/zsass-v0.5.9-linux-aarch64.tar.gz"
      sha256 "3d00b584198762a9f5e1fd53e39cefc28bd3b90676f4faa8f3d84b7f38a77cfe"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.9/zsass-v0.5.9-linux-x86_64.tar.gz"
      sha256 "f1bd43ff03953962691a87d3083a31ca16ee0ee5dbfb56eb857c508883a50ad6"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
