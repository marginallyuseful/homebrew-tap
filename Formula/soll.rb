class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-6e846a78"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6e846a78/soll-macos-arm64"
    sha256 "0667bcd297b4523bc8e0d823f5cc4e29339a58600965d8a572ce3dd8ebc253c7"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6e846a78/soll-linux-arm64"
      sha256 "41aad0eff27080a1b0b509273a839f688d136654337e586c72d39dea5f966b5d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6e846a78/soll-linux-x64"
      sha256 "d3a28f446f08d02aa0c0f783c537efdc391d014ad3178434a0c5a99d019c0373"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
