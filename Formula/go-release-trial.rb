# The formula that update-tap-formula.yml is tried with. update-tap fills url
# and sha256 from the tag.
class GoReleaseTrial < Formula
  desc "Trial of the formula form of update-tap"
  homepage "https://github.com/akira-toriyama/go-release-trial"
  url "https://github.com/akira-toriyama/go-release-trial/archive/refs/tags/v0.0.0.tar.gz"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/go-release-trial"
  end

  test do
    system bin/"go-release-trial", "--version"
  end
end
