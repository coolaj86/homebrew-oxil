class Oxil < Formula
  desc "Low-level Rust and custom Metal LLM/VLM inference engine for Apple Silicon"
  homepage "https://github.com/zach0028/oxil"
  url "https://github.com/zach0028/oxil/releases/download/v0.1.9/oxil-v0.1.9-macos-arm64.tar.gz"
  sha256 "f2e2b5b3ec2572ce05372193bf827f892b7ede1bc60dcf15ad363b5482c07088"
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
      Inspect your Mac's RAM tier and pick a matched profile (24 GB to 512 GB):
        oxil doctor
        oxil setup
        oxil models pull swift-qwen4    # Qwen4 35B (or: oxil models pull mistral5-q3 on 64 GB+)
        oxil start && oxil bench --markdown
        oxil bench --long               # Adaptive 32K-256K TQ4 + NIAH + HotSession card

      Share your Apple Silicon benchmark card in GitHub Discussions:
        https://github.com/zach0028/oxil/discussions
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oxil --version")
  end
end
