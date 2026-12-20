# Written by judy's release workflow from packaging/homebrew/judy.rb in https://github.com/nullean/judy;
# change it there, not here.
class Judy < Formula
  desc "Measure, judge and improve your Elasticsearch search"
  homepage "https://github.com/nullean/judy"
  version "0.19.0"
  license "MIT"

  on_macos do
    # Developer ID signed and notarized. There is no Intel build.
    depends_on arch: :arm64
    url "https://github.com/nullean/judy/releases/download/0.19.0/judy-0.19.0-osx-arm64.zip"
    sha256 "adeb8917a0074b5be5badae2e490634763c8f9b3ff1f481a83e81f5a356a7b29"
  end

  on_linux do
    on_arm do
      url "https://github.com/nullean/judy/releases/download/0.19.0/judy-0.19.0-linux-arm64.tar.gz"
      sha256 "5285900d90df7d5d452d34f3d3033ed174440c3a64e5b1e51120105b7e29806a"
    end
    on_intel do
      url "https://github.com/nullean/judy/releases/download/0.19.0/judy-0.19.0-linux-x64.tar.gz"
      sha256 "4d37931213ea82e18b6e505c1c04e251d6b81c2795d548116eea1b9a05dff058"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "judy"
  end

  test do
    system bin/"judy", "version"
  end
end
