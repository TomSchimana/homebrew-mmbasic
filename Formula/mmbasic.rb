class Mmbasic < Formula
  desc "MMBasic interpreter for macOS, ported from MMBasic for Linux"
  homepage "https://github.com/TomSchimana/mmb4m"
  version "0.7.0"
  license :cannot_represent

  on_arm do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.7.0/mmb4m-0.7.0-silicon.zip"
    sha256 "a6adb0451d789caebe93f09f76a4290f18cc71d38a8d19a039031956c38bfa90"
  end

  on_intel do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.7.0/mmb4m-0.7.0-intel.zip"
    sha256 "53d0ccc7781bd58d4e09ad862640ebb5d71d8cbe7990c0daa680f2ef4c9772c2"
  end

  def install
    bin.install "mmbasic"
    prefix.install "LICENSES.txt" if File.exist?("LICENSES.txt")
  end

  test do
    assert_match "MMBasic for macOS", shell_output("#{bin}/mmbasic -v")
  end
end
