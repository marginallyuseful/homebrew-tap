class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-021328fc"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-021328fc/soll-macos-arm64"
    sha256 "de3ea7b4e3be31ebbf438a5f3d829ec61f38dc53adf3d1803587f6beaf92cb31"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-021328fc/soll-linux-arm64"
      sha256 "2b3b20a84efbf6d07e7a8587eec6c6fa231af853539c54d8ad71f0814394e88e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-021328fc/soll-linux-x64"
      sha256 "c88da2406d54546660a7f36e17708e80c72a9de1481c62600d695c61441574b2"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
