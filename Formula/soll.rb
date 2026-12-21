class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-1b3ae33d"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1b3ae33d/soll-macos-arm64"
    sha256 "a555f82c13ab226fdd427eb2c4c81071447927c3fda296f2e5f1bea7851b85c1"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1b3ae33d/soll-linux-arm64"
      sha256 "717cf5f6be74ca08e9059361e30e704cb3230a78f405cf468cb9fee01817b092"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1b3ae33d/soll-linux-x64"
      sha256 "423d1193af818aff5d766f30f9553e78ce17f035470b0296e46a85be8efd81cd"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
