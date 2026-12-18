# Written by silk's release workflow from packaging/homebrew/silk.rb in https://github.com/nullean/silk;
# change it there, not here.
class Silk < Formula
  desc "Evaluate MCP servers and agent skills against real agent CLIs"
  homepage "https://github.com/nullean/silk"
  version "0.8.1"
  license "MIT"

  on_macos do
    # Developer ID signed and notarized. There is no Intel build.
    depends_on arch: :arm64
    url "https://github.com/nullean/silk/releases/download/0.8.1/silk-0.8.1-osx-arm64.zip"
    sha256 "b742021fe117738602c272385bc031827cdcfd32aa325cb08c335065b042b8d6"
  end

  on_linux do
    on_arm do
      url "https://github.com/nullean/silk/releases/download/0.8.1/silk-0.8.1-linux-arm64.tar.gz"
      sha256 "04876ea850c89692e8723a0d52ffcc600b21cf69096473898b16bb012eceb4af"
    end
    on_intel do
      url "https://github.com/nullean/silk/releases/download/0.8.1/silk-0.8.1-linux-x64.tar.gz"
      sha256 "4875e65e759a5514301f89813cbee50393898456feba85d6b6782f82bdb615c5"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "silk"
  end

  test do
    system bin/"silk", "version"
  end
end
