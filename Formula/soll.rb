class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-31067431"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-31067431/soll-macos-arm64"
    sha256 "4e9ff03f00e8a0978a12dd42fb48a1a340e604c3950b6d228ffa3bb91ef75dc5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-31067431/soll-linux-arm64"
      sha256 "9c14eeeaefc90c6d5dfa295cab2ba4e970cafd56b9d11cc33929b3c6b3b58d98"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-31067431/soll-linux-x64"
      sha256 "f32f05f5d0a3f318fecb2b44e155c85d030a2d0ddde7fb84eb3fc50b4f6fb22f"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
