class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-ccdaa374"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ccdaa374/soll-macos-arm64"
    sha256 "8079c3a27202d8b3d1ef5f49c41d5df6e01b4012ed0fe5120f7af964442e3518"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ccdaa374/soll-linux-arm64"
      sha256 "df9958b6970ce14aed7814c30a15f70a2b955c3d5c62c6bcf9e81005319af4e6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ccdaa374/soll-linux-x64"
      sha256 "43a11b930b90866169f99aa27e833ed7a4113d757b581dda15d3c853b4d7c87b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
