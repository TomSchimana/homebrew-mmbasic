class Mmbasic < Formula
  desc "MMBasic interpreter for macOS, ported from MMBasic for Linux"
  homepage "https://github.com/TomSchimana/mmb4m"
  version "0.3.1"
  license :cannot_represent

  on_arm do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.3.1/mmb4m-0.3.1-silicon.zip"
    sha256 "8c8578050379fd44a09993c94f2816e7c137c6e2ca8eede15919c4a69e9636f8"
  end

  on_intel do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.3.1/mmb4m-0.3.1-intel.zip"
    sha256 "1a1efb8afe2ab345e8bd524b14b500662d6004da1774a0c463533b85c4aa565a"
  end

  def install
    bin.install "mmbasic"
  end

  test do
    assert_match "MMBasic for macOS", shell_output("#{bin}/mmbasic -v")
  end
end
