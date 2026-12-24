class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-bc0290d4"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-bc0290d4/soll-macos-arm64"
    sha256 "978114c32b3b5457598e0eb1ecf795e5364655c6a90fcef790257339b12f7865"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-bc0290d4/soll-linux-arm64"
      sha256 "d5ff80f911db1f205289eac7dd3004e9abe3c813795dddcc12ba82e182b91ef0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-bc0290d4/soll-linux-x64"
      sha256 "b5b4077d1017bd358a44218a7665cb3327372ef690faa4bdf5c5599a9c3bdd34"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
