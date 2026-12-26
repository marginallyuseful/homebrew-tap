class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-ba7cc969"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ba7cc969/soll-macos-arm64"
    sha256 "f2efcdcea536c7a4ac436962c5ceab6c17ba075c80fc41ed61a3c4f61cad146a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ba7cc969/soll-linux-arm64"
      sha256 "efd8b7da6b7a8fc47de7d83abc84076ecc05333c4f14f67b696ef652d2ee0ad5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ba7cc969/soll-linux-x64"
      sha256 "5821234849f9fcd940e9ab82f84e99643334d73f22c214aed714b9168eed87a8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
