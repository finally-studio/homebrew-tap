require_relative "../lib/private_strategy"

class Putzfimmel < Formula
  include Language::Python::Virtualenv

  desc "Tidy up project folders: pack, unpack, sweep and convert footage"
  homepage "https://github.com/finally-studio/putzfimmel"
  version "0.8.2"
  revision 4
  license "MIT"

  url "https://github.com/finally-studio/putzfimmel/releases/download/v0.8.2/putzfimmel.tar.gz",
      using: GitHubPrivateRepositoryReleaseDownloadStrategy
  sha256 "f5282dd2da31b4a52aaa08777928d69ced59993e241fa749e382f72e70394eb4"

  depends_on "ffmpeg"
  depends_on "gpac" # MP4Box: `inspect` reads the mp4 colr atom with it
  depends_on "mediainfo" # `inspect` dumps the real VUI with it
  depends_on "python@3.13"
  depends_on "zstd"

  # The conversion engine; not a pyproject dependency on purpose (the name is not ours on PyPI).
  # Blackmagic RAW sources also need finally-studio/tap/braw (optional; `fimmel doctor` reports it).
  resource "convert2magic" do
    url "https://github.com/finally-studio/convert2magic/releases/download/v2.1.6/convert2magic.tar.gz",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
    sha256 "8bf7df490e5da39d3b62dedfc11a5aa64803fb7569fddad14275cb068078d2f0"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "putzfimmel #{version}", shell_output("#{bin}/putzfimmel --version")
    assert_match "fimmel #{version}", shell_output("#{bin}/fimmel --version")
  end
end
