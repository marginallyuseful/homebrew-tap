class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-5f0e264e"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-5f0e264e/soll-macos-arm64"
    sha256 "c567d121ceb671527eee03de9cdd05cfa3842d384433146e4c09826630263f4d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-5f0e264e/soll-linux-arm64"
      sha256 "cfb8aefaeec63d628da29cbb4f24db6e85c57ba9d198ab0c2577c0bc374ad11e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-5f0e264e/soll-linux-x64"
      sha256 "fa6551fa2506fcf47ca2a2085763d459e6833e29818ab722623e847d658571c3"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
