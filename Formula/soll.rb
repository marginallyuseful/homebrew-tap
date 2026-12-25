class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-0ee0c771"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-0ee0c771/soll-macos-arm64"
    sha256 "217ab9dd53a486fcb37f915bfa346f1814eeee2ef326d0e0f9970ab80ceba1de"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-0ee0c771/soll-linux-arm64"
      sha256 "524b6a4a8074096bfd4a3d5a8708f02e56ba4a14fb3f0fa1527a3e372ba9018b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-0ee0c771/soll-linux-x64"
      sha256 "9cccea19dedfec9f69d63c13b07cf8214221def1886bde2f4ebb657297383e74"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
