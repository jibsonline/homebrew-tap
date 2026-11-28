class MaasCliAT36 < Formula
  desc "MAAS client CLI for macOS, forked from canonical/maas"
  homepage "https://github.com/jibsonline/maas-cli"
  url "https://github.com/jibsonline/maas-cli.git",
      tag:      "v3.6.6",
      revision: "db7ab4833cd02349d78ed881d5a3d096073c6f86"
  license "AGPL-3.0-only"

  keg_only :versioned_formula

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
