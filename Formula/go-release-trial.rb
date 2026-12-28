# The formula that update-tap-formula.yml is tried with. update-tap fills url
# and sha256 from the tag.
class GoReleaseTrial < Formula
  desc "Trial of the formula form of update-tap"
  homepage "https://github.com/akira-toriyama/go-release-trial"
  url "https://github.com/akira-toriyama/go-release-trial/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "d22bf4a865d9e7a5a3b96bde7af5acf5d4dec51cd402247ac56345346eddc5f3"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/go-release-trial"
  end

  test do
    system bin/"go-release-trial", "--version"
  end
end
