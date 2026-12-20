class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-ebdafdd6"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ebdafdd6/soll-macos-arm64"
    sha256 "3a70cfaffe4d435ed5b88f7ae87f8510d8b47c7dd936d847c547c5d976324016"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ebdafdd6/soll-linux-arm64"
      sha256 "541505723b261a2a6905916132ae241a61ba794fd15457ca6e92048c8bded954"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ebdafdd6/soll-linux-x64"
      sha256 "2009492944f7c34cb55e61613c1eb5cb881f808de32d8f2e23bbf28ad1b75709"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
