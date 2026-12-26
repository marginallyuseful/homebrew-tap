class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-a7ebd1c2"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-a7ebd1c2/soll-macos-arm64"
    sha256 "eb17a4d0271134061ea5e1d4c9e4847209bf30ae36c8a6d533396e5f688989da"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-a7ebd1c2/soll-linux-arm64"
      sha256 "1630a39812bc532e741a06bba0d102b1886d64dc1503289f086fbbe40eb9e9e9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-a7ebd1c2/soll-linux-x64"
      sha256 "d91451750bb96684a598add484418578066753450b3c160cbf20dd79114fa261"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
