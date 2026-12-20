class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-ba86d9ae"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ba86d9ae/soll-macos-arm64"
    sha256 "ddab8d84a2780d3de5c66603d96990f56e54716f947d55e76b5a5778fda9fe5e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ba86d9ae/soll-linux-arm64"
      sha256 "4b340ef6e958247378158d613665f8623c81fae864a4768e2c3c69b48d0f95f5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ba86d9ae/soll-linux-x64"
      sha256 "48b45c9cffb9aaebb00e7e7934cf2ebdd0b5c1f2f6c51a099947c2854de70ab9"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
