class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-934781c4"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-934781c4/soll-macos-arm64"
    sha256 "52db7931dd8d598fce9aaa1b145a4d28c59c0bde12d185fc331ea30d02d5b77f"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-934781c4/soll-linux-arm64"
      sha256 "6b06998151be8e853c57f268d01e4f4619174aaeb448947350dd1734e7cb982d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-934781c4/soll-linux-x64"
      sha256 "b928ef295d0fe52e7ddcc2e2a0bc97f199eacf3be416268c80d8f84ef80a06eb"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
