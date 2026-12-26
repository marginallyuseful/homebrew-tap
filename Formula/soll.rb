class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-1e201033"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1e201033/soll-macos-arm64"
    sha256 "94bcf3ada69f0a6b960fd4449e096996b2186ee0f342526e0e0096d52a9401aa"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1e201033/soll-linux-arm64"
      sha256 "53c4ba38f016f1d256fca21fb257f2a6808515687e40a3cd90f23116e9c38f9d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1e201033/soll-linux-x64"
      sha256 "f0350f58109ae44840449e7412ef11ddae7faa4205c756a0bcd6e9005bd5e4ab"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
