require_relative "../lib/private_strategy"

class Convert2magic < Formula
  include Language::Python::Virtualenv

  desc "Convert video, audio and image sequences with ffmpeg presets (putzfimmel's conversion engine)"
  homepage "https://github.com/finally-studio/convert2magic"
  version "2.1.5"
  license "MIT"

  url "https://github.com/finally-studio/convert2magic/releases/download/v2.1.5/convert2magic.tar.gz",
      using: GitHubPrivateRepositoryReleaseDownloadStrategy
  sha256 "5877aff89867958368c7d498d3416b171eb71ab50050831c2c4b81f6b75ccdb4"

  depends_on "ffmpeg"
  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "convert2magic #{version}", shell_output("#{bin}/convert2magic --version")
    assert_match "h264", shell_output("#{bin}/convert2magic --list-presets")
  end
end
