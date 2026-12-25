class Mmbasic < Formula
  desc "MMBasic interpreter for macOS, ported from MMBasic for Linux"
  homepage "https://github.com/TomSchimana/mmb4m"
  version "0.9.1"
  license :cannot_represent

  on_arm do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.9.1/mmb4m-0.9.1-silicon.zip"
    sha256 "2247903d5d5eece8a3d1d3790fdf5722a52e4d96dc9b823540740d55fe6baaf1"
  end

  on_intel do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.9.1/mmb4m-0.9.1-intel.zip"
    sha256 "52394b7765da7514483ec3f9bc13e3dacb7350329503dae577464ce8325fcd61"
  end

  def install
    bin.install "mmbasic"
    prefix.install "LICENSES.txt" if File.exist?("LICENSES.txt")
  end

  test do
    assert_match "MMBasic for macOS", shell_output("#{bin}/mmbasic -v")
  end
end
