class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-dbcf3fce"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-dbcf3fce/soll-macos-arm64"
    sha256 "cf609fd9cd30697b1e3122bd8e0457d192a4f3a16db1ebdb580255d10ea19d43"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-dbcf3fce/soll-linux-arm64"
      sha256 "a9a97a43cbf99ab1195d3987006d2a7f5cc97c01e0258c1d5b32a69f79e9438d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-dbcf3fce/soll-linux-x64"
      sha256 "703412519b851f83fed0018e69d672c6879c5eedab4ce1347289addcf83773f0"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
