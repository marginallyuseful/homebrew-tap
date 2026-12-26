class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-4bccb8c4"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-4bccb8c4/soll-macos-arm64"
    sha256 "1b4365b24fac80db1e6df8c0447caf23dbb87f81a55bc8c32b2fad76540904ae"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-4bccb8c4/soll-linux-arm64"
      sha256 "fcc305648b09cdf790c03df2cb78b6226c968cf78d4516a8bf2fa3e8abf46020"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-4bccb8c4/soll-linux-x64"
      sha256 "924dc50f636f3d36f68ab718b466bde7f2b196fde3e32f8d8bee30b15eba5771"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
