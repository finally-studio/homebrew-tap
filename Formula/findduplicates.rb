require_relative "../lib/private_strategy"

class Findduplicates < Formula
  include Language::Python::Virtualenv

  desc "Fast duplicate file and folder finder with combinable matching criteria"
  homepage "https://github.com/finally-studio/findduplicates"
  version "1.2.0"
  license "MIT"

  url "https://github.com/finally-studio/findduplicates/releases/download/v1.2.0/findduplicates.tar.gz",
      using: GitHubPrivateRepositoryReleaseDownloadStrategy
  sha256 "3dffd50a5a9dce3a9fe618f9c2819629c96a92555c4a92d9a87bf735aa9d95c5"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/findduplicates --version")
    assert_match "Find duplicate files", shell_output("#{bin}/findduplicates files --help")
  end
end
