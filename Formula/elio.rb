class Elio < Formula
  desc "Batteries-included terminal file manager with rich previews"
  homepage "https://github.com/elio-fm/elio"
  url "https://github.com/elio-fm/elio/archive/refs/tags/v1.16.0.tar.gz"
  sha256 "e39da40caf525897fef4e3435c4db6bfca168da57d42ef4628386e14cace35bb"
  license "MIT"

  bottle do
    root_url "https://github.com/elio-fm/homebrew-elio/releases/download/elio-1.16.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "1243aacfeda0310fdf52714cb97e3f21a6ab8447f497a880a2dcf8a5573490e0"
    sha256 cellar: :any,                 x86_64_linux: "fc4359a9a0e07ad9b444cfe540a3fe9237f5d0064764de6d0e3a2a9b30b51837"
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    missing = testpath/"missing-directory"
    output = shell_output("#{bin}/elio #{missing} 2>&1", 1)
    assert_match "no such file or directory", output
  end
end
