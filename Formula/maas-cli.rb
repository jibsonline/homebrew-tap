class MaasCli < Formula
  desc "MAAS client CLI for macOS, forked from canonical/maas"
  homepage "https://github.com/jibsonline/maas-cli"
  url "https://github.com/jibsonline/maas-cli.git",
      tag:      "v3.8.0",
      revision: "2c1cfc9524d15da9d8606dfb99730331639996ac"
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
