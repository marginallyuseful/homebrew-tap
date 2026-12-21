class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-458be92c"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-458be92c/soll-macos-arm64"
    sha256 "929ddafa70b14e5cdf29a7d2fa3844d42c487452cef98d69c2c52350afe89c8f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-458be92c/soll-linux-arm64"
      sha256 "41831793b74e4832c8035a97e625793de68125436ea37747c9469f1c3c8de5dc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-458be92c/soll-linux-x64"
      sha256 "59eecfbb0c8139c8069fa5794dd7863ef8da72761d8df11a1cd61b465f9063e6"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
