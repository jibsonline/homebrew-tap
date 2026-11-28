class MaasCli < Formula
  desc "MAAS client CLI for macOS, forked from canonical/maas"
  homepage "https://github.com/jibsonline/maas-cli"
  url "https://github.com/jibsonline/maas-cli.git",
      tag:      "v0.2.0",
      revision: "da2e1c837d08f6586fb0f53cdfe968c03f4528dd"
  license "AGPL-3.0-only"

  depends_on "python@3.14"

  def install
    python = Formula["python@3.14"].opt_bin/"python3.14"
    system python, "-m", "venv", libexec
    system libexec/"bin/pip", "install", "--no-cache-dir", buildpath
    bin.install_symlink libexec/"bin/maas"
  end

  test do
    assert_match "Log in to a remote API", shell_output("#{bin}/maas --help")
  end
end
