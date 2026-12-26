class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-c984e9ae"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-c984e9ae/soll-macos-arm64"
    sha256 "56b6b733ead0dfe06d3e717b1c99f95081918e473fd16045963855f29532a050"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-c984e9ae/soll-linux-arm64"
      sha256 "2a5724d5dbe9e15d8805f0528ecfc47fff10a612d03a986e036fe181a7e7b1af"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-c984e9ae/soll-linux-x64"
      sha256 "074f7414a8814005c2d0ec198690c6e5b8f1609e6540009ef9711d1f8c9a921f"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
