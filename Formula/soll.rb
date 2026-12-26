class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-b62d40c9"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b62d40c9/soll-macos-arm64"
    sha256 "d556e83579c259604ffdc5a2261fd9793bdac7d2068ec78b72c973ea05e904aa"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b62d40c9/soll-linux-arm64"
      sha256 "aaeb025ed1511d12d951bc7b82ddcfcb3397e29e27f06c8303a227cdca9ff2fd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b62d40c9/soll-linux-x64"
      sha256 "5d0455b9741749d3c11e0b69f97bf7374702c258c44c32d5457e503d5de28860"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
