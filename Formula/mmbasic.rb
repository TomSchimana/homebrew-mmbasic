class Mmbasic < Formula
  desc "MMBasic interpreter for macOS, ported from MMBasic for Linux"
  homepage "https://github.com/TomSchimana/mmb4m"
  version "0.9.0"
  license :cannot_represent

  on_arm do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.9.0/mmb4m-0.9.0-silicon.zip"
    sha256 "958d265d01c048dec0409a6cf650a6ef189f845bbc729acf6bb336c2cd7951ad"
  end

  on_intel do
    url "https://github.com/TomSchimana/mmb4m/releases/download/v0.9.0/mmb4m-0.9.0-intel.zip"
    sha256 "fc72d717b60acfca7b8ed0365f3ac73463aabb70d61f888b59a479d9e8938aac"
  end

  def install
    bin.install "mmbasic"
    prefix.install "LICENSES.txt" if File.exist?("LICENSES.txt")
  end

  test do
    assert_match "MMBasic for macOS", shell_output("#{bin}/mmbasic -v")
  end
end
