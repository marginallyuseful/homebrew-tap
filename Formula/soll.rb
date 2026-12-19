class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-1e32631c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1e32631c/soll-macos-arm64"
    sha256 "91404a5045b5799bda5dddca1288a69fc46987c0200185e35c4a83cd7cfa6c41"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1e32631c/soll-linux-arm64"
      sha256 "f967968def64fb64e980703e0c1de154bb722c8771196d45c8491cd8ee2fdbbd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-1e32631c/soll-linux-x64"
      sha256 "9c91cb142b78890a25b947ac5a483eb58169b12b4a4a70f807853955bb6a236e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
