class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-f39fac8e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f39fac8e/soll-macos-arm64"
    sha256 "cc1266f978a4d8580c395d95aecc9b1a598011a73c36f74315e92e79a283d64c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f39fac8e/soll-linux-arm64"
      sha256 "3f2a9a32e2c967c4925d878105806f8d15f73f665cc3dc1eaac8c109855d1272"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f39fac8e/soll-linux-x64"
      sha256 "cdc3c86c56bf744db8fe1b8373cec38906edf178810a674db68b2a329d08e507"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
