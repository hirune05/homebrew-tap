class Heic2jpg < Formula
  desc "Convert HEIC files to JPG on macOS, with an optional watch mode"
  homepage "https://github.com/hirune05/heic2jpg"
  url "https://github.com/hirune05/heic2jpg/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "1986d0f696e2ee9e4b1494728ea769840da26b180eb69aa2cc9506fe9285d76e"
  license "MIT"
  head "https://github.com/hirune05/heic2jpg.git", branch: "main"

  depends_on "go" => :build
  depends_on :macos

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "使い方", shell_output("#{bin}/heic2jpg")
  end
end
