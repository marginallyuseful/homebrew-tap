class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-ba9ea91a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ba9ea91a/soll-macos-arm64"
    sha256 "198b8128819db37c9defb6ef861368e451254509189fcc6a70d490aee46258ff"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ba9ea91a/soll-linux-arm64"
      sha256 "fcfb19474537de3b3d57d91d8aa7b7ae8fe3dacc023d0ce963ebd815472b16ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-ba9ea91a/soll-linux-x64"
      sha256 "9e61f1093285e978e68ea828a3d87f6f763572f74bcc8139ae01c88335a2f101"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
