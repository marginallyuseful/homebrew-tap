class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-b5958ad1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b5958ad1/soll-macos-arm64"
    sha256 "f06a7db08c825394c7d0b9b89c9d8fe366aa99bab93e3bd524a0d8fdf67224d6"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b5958ad1/soll-linux-arm64"
      sha256 "04d34d6ec1ba5564c3922bf71ea279e1b957709569fb06e2c8dae2ef9ba57aec"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b5958ad1/soll-linux-x64"
      sha256 "6a3f613168f181893722ca9ef466168f687cc01f7cc44cfea93b0865ede59bc6"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
