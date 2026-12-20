class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-a9137ab2"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-a9137ab2/soll-macos-arm64"
    sha256 "a03a05fe835c2b4ec0cbd661c94737681cd7263d4604908629638568039972e5"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-a9137ab2/soll-linux-arm64"
      sha256 "75cedece50b9c18bca889b93caed1857de8ecc1c9b2775ad76681e33d14372bb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-a9137ab2/soll-linux-x64"
      sha256 "57f91a7c0cf423d8bb88e346e9860c5ff3fcabc462f924a5f28b652fdc1b097e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
