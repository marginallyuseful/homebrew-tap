class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-77598bd7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-77598bd7/soll-macos-arm64"
    sha256 "acd7a96dc192ba3c7aa2d4d1463da91e0e6e3df2375ce1c473003fb03d11a001"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-77598bd7/soll-linux-arm64"
      sha256 "b6ace140577d54e9430047949a76591f893a4a1f2f65430f6ffb0b6d3ff78ca7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-77598bd7/soll-linux-x64"
      sha256 "adce1f9864f41c72f48a7b580f649a88d483a03d39de15553ba689b5f1b11236"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
