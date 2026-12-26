class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-149fcf0f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-149fcf0f/soll-macos-arm64"
    sha256 "e33fe04d8124f6c54c495493f0a1530cc492ed86c66cb2a955641db62e50115f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-149fcf0f/soll-linux-arm64"
      sha256 "97b96124df1d9f5aa6d15e10c66b91a46a60f9f1d577a5e1ea3104be9c6a47e2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-149fcf0f/soll-linux-x64"
      sha256 "05b3d9b68ee935b326b67c9746e777a774c7263a38fc6c804cf29a47eacba8dd"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
