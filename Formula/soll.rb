class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-d45d48b5"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-d45d48b5/soll-macos-arm64"
    sha256 "25479cc46afe758bdcbfa5b34dc90e6ae3e80ef51cfcfe72258a6105f1a17f9f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-d45d48b5/soll-linux-arm64"
      sha256 "f5b82ac7960d0dd550ef9919a89df40e190da8590e93603f48ef902ff97cdd05"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-d45d48b5/soll-linux-x64"
      sha256 "b9d735469413874ddc2d9df321fedffc9bffd9ed09020cffea896cbdd524d3b2"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
