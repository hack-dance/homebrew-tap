class Fclt < Formula
  desc "Build and evolve AI faculties across tools, users, and projects"
  homepage "https://github.com/hack-dance/fclt"
  version "2.35.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hack-dance/fclt/releases/download/v2.35.4/fclt-2.35.4-darwin-arm64"
      sha256 "d3c341c25e6f99cf49d11f90e56f5bd870d4f5d6a83b2c5e2ca80f912ac8f3fd"
    else
      url "https://github.com/hack-dance/fclt/releases/download/v2.35.4/fclt-2.35.4-darwin-x64"
      sha256 "95afed37b74bfae0838e5c462843b7728b30578dd4fce1a1826ea3722c293e38"
    end
  end

  on_linux do
    url "https://github.com/hack-dance/fclt/releases/download/v2.35.4/fclt-2.35.4-linux-x64"
    sha256 "d17f49729d53ae572d553622d4f76c815b2cc32be12859e2f06340417e1caa93"
  end

  def install
    bin.install cached_download => "fclt"
    bin.install_symlink "fclt" => "facult"
  end

  test do
    assert_match "fclt", shell_output("#{bin}/fclt --help")
  end
end
