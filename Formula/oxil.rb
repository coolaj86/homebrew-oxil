class Oxil < Formula
  desc "Low-level Rust and custom Metal LLM/VLM inference engine for Apple Silicon"
  homepage "https://github.com/zach0028/oxil"
  url "https://github.com/zach0028/oxil/releases/download/v0.1.1/oxil-v0.1.1-macos-arm64.tar.gz"
  sha256 "075b0f00dc76fea40dc3ae00be4deecfe556e6649288f2df0ed6c7bb6e4e644f"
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
      Verify your Mac and download a supported Qwen4 MLX checkpoint:
        oxil doctor
        oxil models pull swift-qwen4 && oxil models pull dflash2
        oxil start && oxil bench --markdown

      Share your Apple Silicon benchmark card in GitHub Discussions:
        https://github.com/zach0028/oxil/discussions
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oxil --version")
  end
end
