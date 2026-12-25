class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-f4892b62"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f4892b62/soll-macos-arm64"
    sha256 "705471ab14ce8f818a456e2190993a7efbb7bbfed099e4ea1b7c049bb02a6bba"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f4892b62/soll-linux-arm64"
      sha256 "e4c07960e2f0a75428aafe42d00a4c02922c18786661bb4e91d5584e4cbb68a6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f4892b62/soll-linux-x64"
      sha256 "d76e7fa4c328324bb0c923e52ee8d7826e963b51da9c76f4b6c93f720dde2f11"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
