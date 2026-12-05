class Mmbasic < Formula
  desc "MMBasic interpreter for macOS, ported from MMBasic for Linux"
  homepage "https://github.com/TomSchimana/mmb4m"
  version "0.2.3"
  license :cannot_represent

  on_arm do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.2.3/mmb4m-0.2.3-silicon.zip"
    sha256 "be39f505c7dd559f95bc21b730c28b9e188254cbe0b37b4161fd9df4933843db"
  end

  on_intel do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.2.3/mmb4m-0.2.3-intel.zip"
    sha256 "ae65c5f92fc05fc546041f37334f9e92636cda96e367b056a1e0649e9add6bae"
  end

  def install
    bin.install "mmbasic"
  end

  test do
    assert_match "MMBasic for macOS", shell_output("#{bin}/mmbasic -v")
  end
end
