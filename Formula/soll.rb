class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-c760cba3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-c760cba3/soll-macos-arm64"
    sha256 "6bbc5070320d7d05bdbc33681f5ffc69ea1cf10e15e58d70cd8af94f4484587d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-c760cba3/soll-linux-arm64"
      sha256 "9bcf692b945234298851cbb2f66bc25aa1ce217c6fd530e7063ad094a248565b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-c760cba3/soll-linux-x64"
      sha256 "ca473211b496b7a2c600394c55229334c7b386e044cb61f347366aa9b4f7e0e0"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
