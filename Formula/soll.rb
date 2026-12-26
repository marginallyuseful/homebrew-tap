class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-1050226e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1050226e/soll-macos-arm64"
    sha256 "7525cbd604e7ada5da51a6e1ab095570df158d4edd223aff09dac3c5b0c51928"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1050226e/soll-linux-arm64"
      sha256 "e646e0d5b84e884aeaeb1a272868702c1f6b699bfe8ad613ed7610bb565e5fed"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1050226e/soll-linux-x64"
      sha256 "64fbcc9094888679e5207ba2c359781de2c73bffb1dfaced51fc0b97308fe482"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
