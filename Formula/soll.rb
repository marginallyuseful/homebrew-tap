class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-ea8eb481"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ea8eb481/soll-macos-arm64"
    sha256 "8ec10fb30e7360ff7347c457a6169ba7b74c8ee9ec16c1c40749420a4ddc2f46"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ea8eb481/soll-linux-arm64"
      sha256 "7e9a990433283dca55853ebe099ed4c7b28dbcb7d052681b95444873bd37b324"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ea8eb481/soll-linux-x64"
      sha256 "9fa22701c434f6556f0197867ab70de606de5e2e5f9bf4a1f6d8b37ebd0ee7aa"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
