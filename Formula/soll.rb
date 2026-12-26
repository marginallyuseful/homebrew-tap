class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-52d25860"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-52d25860/soll-macos-arm64"
    sha256 "4ec7be6ced3f8834fb3b7d9f0dd9297057031467737cb416ea4c12f1a514e79c"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-52d25860/soll-linux-arm64"
      sha256 "82e560c00736678db2d1792478bc164444fa6086dc58bf1e6a1ecf16e5b7457f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-52d25860/soll-linux-x64"
      sha256 "51dab891738d067f1e9d5fa3d7acf3df33a19b059902829d599f443377d7ffa3"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
