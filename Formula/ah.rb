class Ah < Formula
  desc "Agent History - cross-agent session search CLI"
  homepage "https://github.com/nihen/ah"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.10.0/ah-darwin-arm64"
      sha256 "eabefab8be7d84da5b74d3e2e7df550f347c2b4adf4c9d78f26fd64dd4f59ba8"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.10.0/ah-darwin-x86_64"
      sha256 "c93781a8640b985edbe396ef3198ea05517ba68d83354fdaa8a1b52b89f91982"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nihen/ah/releases/download/v0.10.0/ah-linux-arm64"
      sha256 "de015d9eca03c7d746cffad3dee3e59796783818b3353a1fede5ba36a9dc0a18"
    end
    on_intel do
      url "https://github.com/nihen/ah/releases/download/v0.10.0/ah-linux-x86_64"
      sha256 "24f99643b9088c36ee8230d0eff70e7f99cc228f08475cef30fa41a6d99e5ab4"
    end
  end

  def install
    bin.install Dir["ah-*"].first => "ah"
  end

  test do
    assert_match "ah", shell_output("#{bin}/ah --version")
  end
end
