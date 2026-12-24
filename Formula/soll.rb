class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-a8d1cd4a"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-a8d1cd4a/soll-macos-arm64"
    sha256 "fa8ab59e4d412994525c111dbebcedf13f5f9e90af41925d303a58b59dced504"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-a8d1cd4a/soll-linux-arm64"
      sha256 "a11a06026b9947d2a4f32785e73f8342e3fd9fccd2c96c2f21f1dc4a96dc5f55"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-a8d1cd4a/soll-linux-x64"
      sha256 "0f3d6b0f4c4c3d8e11c4ec32013766be318a52962502383b9f69d2f19a1e1304"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
