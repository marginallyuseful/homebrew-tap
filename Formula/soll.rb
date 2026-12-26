class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-ec0bb9f6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ec0bb9f6/soll-macos-arm64"
    sha256 "38debb0bfc9b8d3e5dfc642fcf03603f143ec50b2ac78a68c8c246809f0b75e6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ec0bb9f6/soll-linux-arm64"
      sha256 "e0fdf189a1dbe5a944e9eee280af6ac86cb87290b1e5256c9f0c77dd4ed0756c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ec0bb9f6/soll-linux-x64"
      sha256 "d2a11ee320cebe3fe67a6b1472fcbab06a93d71638c568bf3f5f77a3f68c5314"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
