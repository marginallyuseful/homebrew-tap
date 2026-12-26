class Soll < Formula
  desc "Static import graph analyzer"
  homepage "https://github.com/marginallyuseful/soll"
  version "soll-0.0.1-6fe836c4"
  license :cannot_represent

  on_macos do
    url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6fe836c4/soll-macos-arm64"
    sha256 "12668421b6e5abab4ff0fa03a51e94205204ef9123af1fc23ee40b68e165b7eb"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6fe836c4/soll-linux-arm64"
      sha256 "686e8797a51cc523955fba9dfae53818ab9d4074892347574a2f5a23ab5a97aa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/marginallyuseful/homebrew-tap/releases/download/soll-0.0.1-6fe836c4/soll-linux-x64"
      sha256 "2f2f428a7624dc8ba65e010b5ca852a1db6b6e341b3d293c902bd8e1ee327409"
    end
  end

  def install
    bin.install Dir.glob("*").first => "soll"
  end

  test do
    system "#{bin}/soll", "--help"
  end
end
