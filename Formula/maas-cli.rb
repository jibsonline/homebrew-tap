class MaasCli < Formula
  desc "MAAS client CLI for macOS, forked from canonical/maas"
  homepage "https://github.com/jchacko-sre/maas-cli"
  url "ssh://git@github.com/jchacko-sre/maas-cli.git",
      tag:      "v0.1.0",
      revision: "c17ef25c8a05e33d538cad66f0561968ae9b9a2f"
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
