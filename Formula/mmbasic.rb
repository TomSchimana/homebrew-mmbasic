class Mmbasic < Formula
  desc "MMBasic interpreter for macOS, ported from MMBasic for Linux"
  homepage "https://github.com/TomSchimana/mmb4m"
  version "0.6.0"
  license :cannot_represent

  on_arm do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.6.0/mmb4m-0.6.0-silicon.zip"
    sha256 "d06c47256e30d7ac23e7cf936e31972abb4a1f52a1f636873b2d27aa23ff4ef9"
  end

  on_intel do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.6.0/mmb4m-0.6.0-intel.zip"
    sha256 "0f9e9ad8091286ecd8f90453a12dadc8e54a24b3331f45485256fa9f88089d2f"
  end

  def install
    bin.install "mmbasic"
    prefix.install "LICENSES.txt" if File.exist?("LICENSES.txt")
  end

  test do
    assert_match "MMBasic for macOS", shell_output("#{bin}/mmbasic -v")
  end
end
