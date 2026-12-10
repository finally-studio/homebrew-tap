require_relative "../lib/private_strategy"

class Putzfimmel < Formula
  include Language::Python::Virtualenv

  desc "Tidy up project folders: pack, unpack, sweep and convert footage"
  homepage "https://github.com/finally-studio/putzfimmel"
  version "0.8.1"
  revision 1
  license "MIT"

  url "https://github.com/finally-studio/putzfimmel/releases/download/v0.8.1/putzfimmel.tar.gz",
      using: GitHubPrivateRepositoryReleaseDownloadStrategy
  sha256 "d3b55867f714838c8671a407e50d6705f52687a4056f1037da5cb59773f84bf4"

  depends_on "ffmpeg"
  depends_on "gpac" # MP4Box: `inspect` reads the mp4 colr atom with it
  depends_on "mediainfo" # `inspect` dumps the real VUI with it
  depends_on "python@3.13"
  depends_on "zstd"

  # The conversion engine; not a pyproject dependency on purpose (the name is not ours on PyPI).
  # Blackmagic RAW sources also need finally-studio/tap/braw (optional; `fimmel doctor` reports it).
  resource "convert2magic" do
    url "https://github.com/finally-studio/convert2magic/releases/download/v2.1.2/convert2magic.tar.gz",
        using: GitHubPrivateRepositoryReleaseDownloadStrategy
    sha256 "3d3c9ddba0cf1751a42816bc9ac437f97536067850766b329827dda98c509332"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "putzfimmel #{version}", shell_output("#{bin}/putzfimmel --version")
    assert_match "fimmel #{version}", shell_output("#{bin}/fimmel --version")
  end
end
