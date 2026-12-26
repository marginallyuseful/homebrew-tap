class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-b698ca2f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b698ca2f/soll-macos-arm64"
    sha256 "8207f081693a886f842258b2e11c706df9f23f83ff117b652d2f018eec82acf7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b698ca2f/soll-linux-arm64"
      sha256 "72d4f28167c828bcbb371691b39687004ddcefd3de9e62c17bf7e7a5a523521b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b698ca2f/soll-linux-x64"
      sha256 "fe80fa69f62aedf4a149018ff274aca7155ad68f006aeedeb5727068eb8054c9"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
