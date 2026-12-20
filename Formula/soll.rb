class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-11cbd762"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-11cbd762/soll-macos-arm64"
    sha256 "3c449e5c3e7bbd22217f871c57858ec1cea2139e8f51fb6282d1cbccc598b9a9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-11cbd762/soll-linux-arm64"
      sha256 "1cd8a115ada2e02144e6e431c6677cdb89121161b3b4c692a4c7326397c086f6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-11cbd762/soll-linux-x64"
      sha256 "327ed9f3ef7798281e4b5c63b1fee979ee9dfba2e21fb3394044e7583d5feab5"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
