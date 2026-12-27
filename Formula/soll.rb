class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-114298c3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-114298c3/soll-macos-arm64"
    sha256 "8f4a70ae2d57c027cfff4a9a588a4c1494205dad39c663f1c2b4280c438e760a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-114298c3/soll-linux-arm64"
      sha256 "d9925a656fdac822be2c439b8589780e78126bf175c1b8875d8b489b22329fa9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-114298c3/soll-linux-x64"
      sha256 "8e260ee4422ef9b220ce7d518ac4dee4694a2a3426f61bd544e7f505f50e0304"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
