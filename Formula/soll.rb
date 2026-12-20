class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-04f9378c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-04f9378c/soll-macos-arm64"
    sha256 "e81e54998924412c94f5a5315499de0920f6125bc6783cd7c6ed469d89515acb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-04f9378c/soll-linux-arm64"
      sha256 "f9522283c7f2c979c8d9fda0029a17339c96040ad457880ccae8aa955604fd3c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-04f9378c/soll-linux-x64"
      sha256 "55302ead79e9181df3132291250cbceac14d4c9ee078b5257c496abca006920d"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
