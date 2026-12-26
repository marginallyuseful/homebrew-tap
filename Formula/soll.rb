class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-3284c6c5"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-3284c6c5/soll-macos-arm64"
    sha256 "bc3cd89e6b9fa1e68ee0cb2d3c4b0eb81fddfb2b4d9c07235cbcdfc080c1aa27"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-3284c6c5/soll-linux-arm64"
      sha256 "b6ef23669290dbf5a37b71e17c2d8125e5b3e2c98ec85b6d6436c4204b7a560d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-3284c6c5/soll-linux-x64"
      sha256 "0b0d556b68eb03ffe93d7a9346bc8167325b1025df289ef71527518c39f6e78b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
