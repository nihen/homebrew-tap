class Zsass < Formula
  desc "Sass compiler implemented in Zig"
  homepage "https://github.com/nihen/zsass"
  version "0.5.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.7/zsass-v0.5.7-macos-aarch64.tar.gz"
      sha256 "ba6b467b86439e2c897834a9bba659b707c7f1cd1f406d1e94c8643bc61b8e0a"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.7/zsass-v0.5.7-macos-x86_64.tar.gz"
      sha256 "cf7f65401e3aea8f46218de8fcf9c05044c9d22e539eeaff537d170314a46fb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/zsass/releases/download/v0.5.7/zsass-v0.5.7-linux-aarch64.tar.gz"
      sha256 "9d5264144358245d1a98f112ea2f902c08ab3a792b280f12383925f1d361d3b3"
    end
    on_intel do
      url "https://github.com/nihen/zsass/releases/download/v0.5.7/zsass-v0.5.7-linux-x86_64.tar.gz"
      sha256 "e5b335be5cede00e72b4c01bbc968b5a29db40b33eade77c977bb67a316f6732"
    end
  end

  def install
    bin.install "zsass"
  end

  test do
    assert_match "zsass #{version}", shell_output("#{bin}/zsass --version").strip
  end
end
