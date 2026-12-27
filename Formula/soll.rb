class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-b85a8f40"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b85a8f40/soll-macos-arm64"
    sha256 "9fbf22611c620bd1fb1315399c5dcf2fc1ba0d241b9a5fe6ba2c10c9c53ff9f1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b85a8f40/soll-linux-arm64"
      sha256 "92125ea4f17c61e902e392c98f89a72b7e5d816b331ecb194988e7574dc83e87"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-b85a8f40/soll-linux-x64"
      sha256 "2f7bd5fc727858362913df5bb4e6b4b3b3c628ee32864c3792792152b53ad3ad"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
