class Mmbasic < Formula
  desc "MMBasic interpreter for macOS, ported from MMBasic for Linux"
  homepage "https://github.com/TomSchimana/mmb4m"
  version "0.3.0"
  license :cannot_represent

  on_arm do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.3.0/mmb4m-0.3.0-silicon.zip"
    sha256 "35f4a1fafacf96d265fb030fdca9281e5734900cd06d9d7da35bef9dc72d01dd"
  end

  on_intel do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.3.0/mmb4m-0.3.0-intel.zip"
    sha256 "7ef5f4ffb482472d077bc002867d706c1252be5cef0c406c0b2f2a657b60c777"
  end

  def install
    bin.install "mmbasic"
  end

  test do
    assert_match "MMBasic for macOS", shell_output("#{bin}/mmbasic -v")
  end
end
