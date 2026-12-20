class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-1d85831b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1d85831b/soll-macos-arm64"
    sha256 "703b896094d1991c5c8fa9c51107ae88d699acece85657a9f3289c86687cae4c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1d85831b/soll-linux-arm64"
      sha256 "2f200b9fa5442a72e3405323131ed7802ea65db470a530de07588d9cf54d2a30"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1d85831b/soll-linux-x64"
      sha256 "6e743655dcda621b98ebcb9aef2c37ac15fad3e664e2c989cfee6c4043de1a99"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
