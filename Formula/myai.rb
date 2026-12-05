class Myai < Formula
  desc "Run a local coding agent with OpenCode"
  homepage "https://github.com/carlbomsdata/myai"
  url "https://github.com/carlbomsdata/myai/releases/download/v0.2.2/myai-darwin-arm64", using: :nounzip
  version "0.2.2"
  sha256 "2fb8d1cbf8e740116564fd0f563c9f9be3381d5c8f796994c1f0e9b5e855e998"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "myai-darwin-arm64" => "myai"
    chmod 0755, bin/"myai"
  end

  def caveats
    <<~EOS
      Run myai install to choose a model and set up the background services.
      Setup also installs a user-local copy of myai for the services.
      Use myai upgrade to update that copy and refresh the services.
    EOS
  end

  test do
    assert_equal "myai v#{version}", shell_output("#{bin}/myai --version").strip
  end
end
