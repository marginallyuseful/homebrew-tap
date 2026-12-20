class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-ea97e5c3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ea97e5c3/soll-macos-arm64"
    sha256 "989ec342a1a3718faff7c4000b8b75b9642952ac268e280522e269eed0f17945"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ea97e5c3/soll-linux-arm64"
      sha256 "ee624144ce349771fa582062ba4a5ed03bbf3a10b148c1903478e34299e0e50e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ea97e5c3/soll-linux-x64"
      sha256 "9f17b14969a68d80e1eb2af539ac5d9275b340435a58f0114dbb81adbb9a2d1b"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
