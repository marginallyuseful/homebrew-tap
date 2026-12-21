class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-2738c058"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-2738c058/soll-macos-arm64"
    sha256 "23177b5a7837aad4896b2dfd93f6459e6d0e250d5338e4cbd223d398811f5bb9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-2738c058/soll-linux-arm64"
      sha256 "71019406790c3f05cc3beedfc79102e586ea3e93de1cdf354db1752f7bf90866"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-2738c058/soll-linux-x64"
      sha256 "bc37ce3dfa2972b962a4d301562bfe5f3f26df9a6967c07bc15a85bab44a0dbc"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
