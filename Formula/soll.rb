class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-8e5c394a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-8e5c394a/soll-macos-arm64"
    sha256 "fa0a85186988d1425895f3b6dc710b29058601ae9f3f6f656a208b93835be58d"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-8e5c394a/soll-linux-arm64"
      sha256 "70545b90705731058dc3100e14acdd100495f7324c3568fc5a7386f49e1dcbec"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-8e5c394a/soll-linux-x64"
      sha256 "1355af75269946b2a28d04e8386c95c085e96494c0f4e87a4b9767c5ff467be6"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
