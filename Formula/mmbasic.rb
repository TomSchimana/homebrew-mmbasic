class Mmbasic < Formula
  desc "MMBasic interpreter for macOS, ported from MMBasic for Linux"
  homepage "https://github.com/TomSchimana/mmb4m"
  version "0.5.0"
  license :cannot_represent

  on_arm do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.5.0/mmb4m-0.5.0-silicon.zip"
    sha256 "42261c905339e3592e43f900a4fad335c1c688f3e842841996a6b0dd59216980"
  end

  on_intel do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.5.0/mmb4m-0.5.0-intel.zip"
    sha256 "a18bff3466e567849895be5011c9189e1e7002b518a631b466e8dce9699220ad"
  end

  def install
    bin.install "mmbasic"
    prefix.install "LICENSES.txt" if File.exist?("LICENSES.txt")
  end

  test do
    assert_match "MMBasic for macOS", shell_output("#{bin}/mmbasic -v")
  end
end
