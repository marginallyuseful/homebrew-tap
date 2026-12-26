class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-0b08868e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-0b08868e/soll-macos-arm64"
    sha256 "647747149fd1712104809a0fb8bd71d18d8fc0af5642741bb13e2b89baf05eb5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-0b08868e/soll-linux-arm64"
      sha256 "bad6e5bce967707ed287a02046569049589625705528f0a0acf350c8a2863561"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-0b08868e/soll-linux-x64"
      sha256 "fd2e58a5a2e101d417886abf37c128123bc4660c2950cec4607e0c908fa61135"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
