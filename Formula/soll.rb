class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-f5da8b3b"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f5da8b3b/soll-macos-arm64"
    sha256 "797f3a746d417352045e86723b39c8066deb62e868413e6297125dc95f0ce52f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f5da8b3b/soll-linux-arm64"
      sha256 "1fc3411eca5da0f102a231a0c17aad9a596090de5976da02bdc39203fe8237b2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-f5da8b3b/soll-linux-x64"
      sha256 "2c6bdd14d5a3384d16f0255cc9da98921d6c107999d42fe61389fd9adaa48844"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
