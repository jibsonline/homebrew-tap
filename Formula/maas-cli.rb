class MaasCli < Formula
  desc "MAAS client CLI for macOS, forked from canonical/maas"
  homepage "https://github.com/jibsonline/maas-cli"
  url "ssh://git@github.com-work/jibsonline/maas-cli.git",
      tag:      "v0.2.0",
      revision: "c26e928d2fd563f1794cafaea6eae83cb821d7a2"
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
