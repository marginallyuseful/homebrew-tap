class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-767acd28"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-767acd28/soll-macos-arm64"
    sha256 "f02b9945e2c7e2c3e7535ec050627e6eb7c49470cbbdc1d3c0fa82f93ee1f08f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-767acd28/soll-linux-arm64"
      sha256 "7146a2daaf8d0dc67bcc2f38b6fa2082ac5abd55060f9e0f7ef255f90e0d25e5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-767acd28/soll-linux-x64"
      sha256 "e94f64bdbd60471f6bfba78ed18ae27fe54b3a5930092b4e71387fa31217d20c"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
