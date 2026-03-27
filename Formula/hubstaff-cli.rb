class HubstaffCli < Formula
  desc "Token-efficient CLI for the Hubstaff Public API v2"
  homepage "https://github.com/chocksy/hubstaff-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chocksy/hubstaff-cli/releases/download/v#{version}/hubstaff-cli-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER"
    end
    on_intel do
      url "https://github.com/chocksy/hubstaff-cli/releases/download/v#{version}/hubstaff-cli-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chocksy/hubstaff-cli/releases/download/v#{version}/hubstaff-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "PLACEHOLDER"
    end
    on_intel do
      url "https://github.com/chocksy/hubstaff-cli/releases/download/v#{version}/hubstaff-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  def install
    bin.install "hubstaff-cli"
  end

  test do
    assert_match "hubstaff-cli", shell_output("#{bin}/hubstaff-cli --version")
  end
end
