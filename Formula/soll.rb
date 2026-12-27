class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-1cd0b3f0"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1cd0b3f0/soll-macos-arm64"
    sha256 "887d24ef2372a5bf151abf2d7afa89cd438e73824bff4d1770c32753d067ee9c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1cd0b3f0/soll-linux-arm64"
      sha256 "b342b1b0cd5a34d564e18efc960e46f01ab3ba595174954c9da8518a00c03b0e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1cd0b3f0/soll-linux-x64"
      sha256 "cb054bec8d3e08ef908c4e4e945db3cea339ae030d495a082cf93cb79356d31c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
