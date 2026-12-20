class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-5f9c411a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-5f9c411a/soll-macos-arm64"
    sha256 "d47c7512cf0ec107bb46c4dad1fb99b25f1ed8ff56006883010f0f617ec9776b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-5f9c411a/soll-linux-arm64"
      sha256 "b02a7edf2fe5f021bfd9323d3314b59bc243038c89de2cb6174405cd7b348d09"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-5f9c411a/soll-linux-x64"
      sha256 "5407b2854c080578f5bdd87fa6646566c1540a808a7b2ce44e6b8e490dab32b8"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
