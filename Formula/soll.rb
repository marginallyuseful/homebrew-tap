class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-a17cb6e1"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-a17cb6e1/soll-macos-arm64"
    sha256 "878daa637f1275bc52dfe0c55975d871a725cbb293dc1ff3e36cdcd383fb217b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-a17cb6e1/soll-linux-arm64"
      sha256 "634e3572b2fb4dd473b394580f9983e44390b7ac4949b7a8e1b6545f5d2c403b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-a17cb6e1/soll-linux-x64"
      sha256 "a0f304d1e7523a5e5d14ea35ee34a4af64197dcf0af450aff2ea3f7743ec81a2"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
