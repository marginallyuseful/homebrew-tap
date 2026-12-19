class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-30241f32"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-30241f32/soll-macos-arm64"
    sha256 "85175df00e1e66c7c197a53fa2c7a5f97211a4f1684036425f20488bb5385c69"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-30241f32/soll-linux-arm64"
      sha256 "e32f96e1cc670229c0fee996e7f65ef9fdb75676015feaea111c9007f93011de"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-30241f32/soll-linux-x64"
      sha256 "559149696ca945fba07184839147aff6175b2196f3ada96b9e2ca9189b7e903e"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
