class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-3b345e40"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-3b345e40/soll-macos-arm64"
    sha256 "8a2367f7d1c8186a95eb5ef9b029d9a9eb42a5674af51c04888a4763e401cc3c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-3b345e40/soll-linux-arm64"
      sha256 "f5c56f00038a2b37e225f27121cf36425b2adf719c3618b8c5a71e93e28fbfde"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-3b345e40/soll-linux-x64"
      sha256 "803d8322a2c494acc6916951bbdd73519e96b01124077990af3658e4b9ee0c47"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
