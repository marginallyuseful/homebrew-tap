class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-349ad641"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-349ad641/soll-macos-arm64"
    sha256 "d43858ba04648fa94870e63f385693c9399217935bb2a1957de77b5e73f9b767"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-349ad641/soll-linux-arm64"
      sha256 "73539b45dc4ae3c42718a3cc3b92d8ffd1a6c983260991be50a3dc8a147f5cd6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-349ad641/soll-linux-x64"
      sha256 "687b567c141faecdf48167071f43547557e472964d2262a7af0dc2b1e7a44307"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
