require_relative "../lib/private_strategy"

class Transpath < Formula
  include Language::Python::Virtualenv

  desc "Simple file path translator between storage locations"
  homepage "https://github.com/finally-studio/transpath"
  version "1.2.0"
  license "MIT"

  url "https://github.com/finally-studio/transpath/releases/download/v1.2.0/transpath.tar.gz",
      using: GitHubPrivateRepositoryReleaseDownloadStrategy
  sha256 "f0348c668237a6a8c31fb7c8963de8dff3f6dfc7f60360428147494a8ef151cc"

  depends_on "python@3.11"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "Translate file paths between storage locations", shell_output("#{bin}/transpath --help")
  end
end
