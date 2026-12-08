class Fclt < Formula
  desc "Build and evolve AI faculties across tools, users, and projects"
  homepage "https://github.com/hack-dance/fclt"
  version "2.35.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hack-dance/fclt/releases/download/v2.35.3/fclt-2.35.3-darwin-arm64"
      sha256 "290b89e9ee03628fcd96c0d7c789b07dd5e36a2227b20dac454863bdd2026e60"
    else
      url "https://github.com/hack-dance/fclt/releases/download/v2.35.3/fclt-2.35.3-darwin-x64"
      sha256 "2fb65da56ee7de426b7a9bab5d4aa2c07df0ad3dec4f313e2e48d741dd2a85ed"
    end
  end

  on_linux do
    url "https://github.com/hack-dance/fclt/releases/download/v2.35.3/fclt-2.35.3-linux-x64"
    sha256 "26bef14001ea9944db15661812524705697e60e8c83d71ce39ded3fe679aa3e9"
  end

  def install
    bin.install cached_download => "fclt"
    bin.install_symlink "fclt" => "facult"
  end

  test do
    assert_match "fclt", shell_output("#{bin}/fclt --help")
  end
end
