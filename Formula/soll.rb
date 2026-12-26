class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-125cdba3"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-125cdba3/soll-macos-arm64"
    sha256 "0ce221dafac3024f8141812d7b9f7107cdda3974dee1db365cf67875976eae8e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-125cdba3/soll-linux-arm64"
      sha256 "bfffea41ef6c3cf719074b5d71507cbc8eef5200a07165a021ad75bd82373fe3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-125cdba3/soll-linux-x64"
      sha256 "370b6d3820c840740045af917bcae1a1f28bd79058b55e86090281e0b999bfd4"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
