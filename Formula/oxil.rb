class Oxil < Formula
  desc "Low-level Rust and custom Metal LLM/VLM inference engine for Apple Silicon"
  homepage "https://github.com/zach0028/oxil"
  url "https://github.com/zach0028/oxil/releases/download/v0.1.6/oxil-v0.1.6-macos-arm64.tar.gz"
  sha256 "dfd6234fe430097b1a933e768f979b2537fc6eaecfbe058058f6038c774b7d76"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "mlx"

  def install
    bin.install "oxil"
    bin.install "oxil-server"
  end

  def caveats
    <<~EOS
      Inspect your Mac's RAM tier and pick a matched profile (32-36 GB, 24 GB, 48 GB+):
        oxil doctor
        oxil setup
        oxil start && oxil bench --markdown

      Share your Apple Silicon benchmark card in GitHub Discussions:
        https://github.com/zach0028/oxil/discussions
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oxil --version")
  end
end
