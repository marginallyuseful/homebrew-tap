class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-1a35e967"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1a35e967/soll-macos-arm64"
    sha256 "9ec66283e8b9e8b76c01b6021856452a11d7cbc04b38376cfa84fa7d0d0495ef"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1a35e967/soll-linux-arm64"
      sha256 "105ffbab488f47a1f1658fa3d350be0b45c139e26bd9e3dc37455855e7993e34"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1a35e967/soll-linux-x64"
      sha256 "2357bf724b10a5b1324811123a52c721b0c5095ba0688e0117cdbe6d99b78bd0"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
