require_relative "../lib/private_strategy"

class Findduplicates < Formula
  include Language::Python::Virtualenv

  desc "Fast duplicate file and folder finder with combinable matching criteria"
  homepage "https://github.com/finally-studio/findduplicates"
  version "1.2.1"
  license "MIT"

  url "https://github.com/finally-studio/findduplicates/releases/download/v1.2.1/findduplicates.tar.gz",
      using: GitHubPrivateRepositoryReleaseDownloadStrategy
  sha256 "7fdc373c56c076d36dc8cac11fb7a446f4e6c50289bd6028f341d85ae5652a6c"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/findduplicates --version")
    assert_match "Find duplicate files", shell_output("#{bin}/findduplicates files --help")
  end
end
