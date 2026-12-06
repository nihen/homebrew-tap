class Ah < Formula
  desc "Agent History - cross-agent session search CLI"
  homepage "https://github.com/nihen/ah"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.12.0/ah-darwin-arm64"
      sha256 "d505f08f1fd93973918cc0bad4665ce93e199ceb43be5a142a38bbbc435c99f2"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.12.0/ah-darwin-x86_64"
      sha256 "6bfb00fbced9e842157d445503fbd77542972c8b78325ab45b0862ec2ef76774"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.12.0/ah-linux-arm64"
      sha256 "300769ce833a5614fa2a46fa3a7edc2c46956a6ceb12870d7373dbb8a243d186"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.12.0/ah-linux-x86_64"
      sha256 "98d2a1e1d31b792069ff888de982a5b48230af5bb1f220d21510d2845538ae22"
    end
  end

  def install
    bin.install Dir["ah-*"].first => "ah"
  end

  test do
    assert_match "ah", shell_output("#{bin}/ah --version")
  end
end
