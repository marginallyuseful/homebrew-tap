class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-72ffa82d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-72ffa82d/soll-macos-arm64"
    sha256 "9711c86c8a33c6c6fc31c81a8b6c3e7d758626cfd010874d0957455ad4efbc92"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-72ffa82d/soll-linux-arm64"
      sha256 "0df10778ea239d456fd23d95fec5aa127056b980d8de4fd746404a31fed2ea23"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-72ffa82d/soll-linux-x64"
      sha256 "016cce1b94835adeec1a369110ea6a0935a4e850f7089e9cdc821e36bdaebc96"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
