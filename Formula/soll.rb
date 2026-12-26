class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-aaabf6c7"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-aaabf6c7/soll-macos-arm64"
    sha256 "52de3c294001573aa3d314f472fe349d8cc1d3c616b71038bee15b9607e96fc9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-aaabf6c7/soll-linux-arm64"
      sha256 "371f7fe646fec2b75c9a9d7c4d0b86ad2374c954924c3744c2b00d5e2fb5e561"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-aaabf6c7/soll-linux-x64"
      sha256 "16fedf1f189d2e50604e8e318a4a850e28c13f01053c8b12ff329bea6afd0b32"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
