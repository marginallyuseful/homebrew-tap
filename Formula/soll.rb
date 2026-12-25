class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-f85abbcd"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f85abbcd/soll-macos-arm64"
    sha256 "e71fa57be3d264a9d5e7b1234a80a76776475e92a6ec59c94342c953c1253b12"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f85abbcd/soll-linux-arm64"
      sha256 "9f99ea0316dd96e27b5c6018b17f67bec46c3f3cab383c78aa96e0e91ac5a66e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f85abbcd/soll-linux-x64"
      sha256 "f3121026383b7b6a1e1e4f22f59357a5ae969ccf59662609ab5403c3c446cd1a"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
