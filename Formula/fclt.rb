class Fclt < Formula
  desc "Build and evolve AI faculties across tools, users, and projects"
  homepage "https://github.com/hack-dance/fclt"
  version "2.35.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hack-dance/fclt/releases/download/v2.35.2/fclt-2.35.2-darwin-arm64"
      sha256 "50166f90a5836482728096482ff578a65cf7594e8b49aa576b920c1fc1e8dd9e"
    else
      url "https://github.com/hack-dance/fclt/releases/download/v2.35.2/fclt-2.35.2-darwin-x64"
      sha256 "3186eb62f575a77ccf64a88f5490b2f1021a4fd029d775d229ff81e9daeaf232"
    end
  end

  on_linux do
    url "https://github.com/hack-dance/fclt/releases/download/v2.35.2/fclt-2.35.2-linux-x64"
    sha256 "ec1886d2a4914a0424bd1bc1ad5557e0fdb8c2512c7050e433ad383450f593a1"
  end

  def install
    bin.install cached_download => "fclt"
    bin.install_symlink "fclt" => "facult"
  end

  test do
    assert_match "fclt", shell_output("#{bin}/fclt --help")
  end
end
