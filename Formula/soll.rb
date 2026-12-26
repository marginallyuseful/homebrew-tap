class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-08d7f86e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-08d7f86e/soll-macos-arm64"
    sha256 "505b758f4eb2d7875c5af3033f11299a7337f34f4d3895e02f8c138a5ae0c989"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-08d7f86e/soll-linux-arm64"
      sha256 "647ecb831fe15c81ec42661ff40c4878bf35cf3745da2656810bc2a40883e95e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-08d7f86e/soll-linux-x64"
      sha256 "adbc8b3b4d5695b19f06603e8c797ba7c1ec24bd7bec8cb011f560573affc3e4"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
