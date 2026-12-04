require_relative "../lib/private_strategy"

class Braw < Formula
  desc "Blackmagic RAW info, decode and trim on the Blackmagic RAW SDK"
  homepage "https://github.com/finally-studio/braw"
  version "0.1.0"

  # Universal (arm64 + x86_64), Developer ID signed and notarized; never built against the SDK here.
  url "https://github.com/finally-studio/braw/releases/download/v0.1.0/braw.tar.gz",
      using: GitHubPrivateRepositoryReleaseDownloadStrategy
  sha256 "6d2bd82a1b02b41e8298725e57ad1bd9965cd7af86bb7745abf8464e4d71fd36"

  depends_on :macos

  def install
    bin.install "braw"
  end

  def caveats
    <<~EOS
      braw loads the Blackmagic RAW SDK library at run time. Install one of:
        Blackmagic RAW (SDK or Player) from blackmagicdesign.com
        DaVinci Resolve
      or set BRAW_SDK_LIB to the folder holding BlackmagicRawAPI.framework.
    EOS
  end

  test do
    assert_match "braw #{version}", shell_output("#{bin}/braw --version")
  end
end
