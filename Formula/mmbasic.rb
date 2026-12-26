class Mmbasic < Formula
  desc "MMBasic interpreter for macOS, ported from MMBasic for Linux"
  homepage "https://github.com/TomSchimana/mmb4m"
  version "0.9.2"
  license :cannot_represent

  on_arm do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.9.2/mmb4m-0.9.2-macos-arm64.zip"
    sha256 "c9c83b53015eb67144fdf4a62b1b33fb127c8f034e0f6676bc5676fb4e74843e"
  end

  on_intel do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.9.2/mmb4m-0.9.2-macos-x86_64.zip"
    sha256 "e89834e7a3e2218fa65c9b93d9a0a57339d2c0bb60a58d1d09827464ce289a31"
  end

  def install
    bin.install "mmbasic"
    prefix.install "LICENSES.txt" if File.exist?("LICENSES.txt")
  end

  test do
    assert_match "MMBasic for macOS", shell_output("#{bin}/mmbasic -v")
  end
end
