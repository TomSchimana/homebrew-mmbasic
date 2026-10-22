class Mmbasic < Formula
  desc "MMBasic interpreter for macOS, ported from MMBasic for Linux"
  homepage "https://github.com/TomSchimana/mmb4m"
  version "0.2.2"
  license :cannot_represent

  on_arm do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.2.2/mmb4m-0.2.2-silicon.zip"
    sha256 "bed5bc302c7d1f3d258bb984b233cb07fdd5f0c038219db45045f665fe953ad5"
  end

  on_intel do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.2.2/mmb4m-0.2.2-intel.zip"
    sha256 "2d63d478ef873c85372d4be6c765a604b1411255eeaec9484597a01009959477"
  end

  def install
    bin.install "mmbasic"
  end

  test do
    assert_match "MMBasic for macOS", shell_output("#{bin}/mmbasic -v")
  end
end
