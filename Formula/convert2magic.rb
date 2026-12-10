require_relative "../lib/private_strategy"

class Convert2magic < Formula
  include Language::Python::Virtualenv

  desc "Convert video, audio and image sequences with ffmpeg presets (putzfimmel's conversion engine)"
  homepage "https://github.com/finally-studio/convert2magic"
  version "2.1.2"
  license "MIT"

  url "https://github.com/finally-studio/convert2magic/releases/download/v2.1.2/convert2magic.tar.gz",
      using: GitHubPrivateRepositoryReleaseDownloadStrategy
  sha256 "3d3c9ddba0cf1751a42816bc9ac437f97536067850766b329827dda98c509332"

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
