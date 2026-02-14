class CodexProfile < Formula
  desc "Switch between Codex config/auth profiles"
  homepage "https://github.com/REPO_OWNER/codex-profile"
  url "https://github.com/REPO_OWNER/codex-profile/archive/refs/tags/vREPO_VERSION.tar.gz"
  sha256 "REPO_SHA256"
  license "MIT"

  depends_on "python@3.12"

  def install
    bin.install "bin/codex-profile"
    rewrite_shebang detected_python_shebang, bin/"codex-profile"
  end

  test do
    system "#{bin}/codex-profile", "--help"
  end
end
