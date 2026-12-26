class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-f3cc8e9f"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f3cc8e9f/soll-macos-arm64"
    sha256 "c735fb71b1a7fde6efc4340fdb2dbee6c6da9b63e51724f4afc22281fbf22a0b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f3cc8e9f/soll-linux-arm64"
      sha256 "64ecb6981c7392d2925033290a46fc5257217de57d6a646f4f0b380ebd69301f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f3cc8e9f/soll-linux-x64"
      sha256 "45737730a5a69a211833e286c543848ef0198fab07e18d22131dc497a98be5c9"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
