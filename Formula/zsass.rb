class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.5.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.3/zsass-v0.5.3-macos-aarch64.tar.gz"
      sha256 "dd5d4c8c7854af5827e1387a389db99cd342ec0f16858813ee8e0f58b7463ae6"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.3/zsass-v0.5.3-macos-x86_64.tar.gz"
      sha256 "921cf8354d9223bbf6cf1ae60a13f5608df3207d0aaafbed04595afbb8923b28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.3/zsass-v0.5.3-linux-aarch64.tar.gz"
      sha256 "f263df35d4c9067c0aa10723d7d6790723a9648d9b7d434f5d7488b71e0642b8"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.3/zsass-v0.5.3-linux-x86_64.tar.gz"
      sha256 "139a5e514febafd41f13557aa004e80c61fe6443c98e31ac3dd21a58c3f4b60c"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
