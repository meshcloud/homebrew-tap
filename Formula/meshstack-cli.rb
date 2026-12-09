# Written by the release workflow of meshcloud/meshstack-cli on every release, which overwrites any
# change made here.
class MeshstackCli < Formula
  desc "Command-line interface for meshStack"
  homepage "https://github.com/meshcloud/meshstack-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/meshcloud/meshstack-cli/releases/download/v0.13.0/meshstack-cli_0.13.0_darwin_arm64.tar.gz"
      sha256 "e9fa4ac87d592de544b8ef5d662c53a05865c8a9bd50ae7849e0445e701adc25"
    end
    on_intel do
      url "https://github.com/meshcloud/meshstack-cli/releases/download/v0.13.0/meshstack-cli_0.13.0_darwin_amd64.tar.gz"
      sha256 "2ee1673498944d38834f93ce37a1e1c8b4b94873d6adfe51c55354b1ae6c6c8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/meshcloud/meshstack-cli/releases/download/v0.13.0/meshstack-cli_0.13.0_linux_arm64.tar.gz"
      sha256 "7e04a78253f9dc493d0d7311229b3c9e3f834a38531267a58bb84a90805cb576"
    end
    on_intel do
      url "https://github.com/meshcloud/meshstack-cli/releases/download/v0.13.0/meshstack-cli_0.13.0_linux_amd64.tar.gz"
      sha256 "8f8335df94f4eab31e01a2228544a32b54cc27cdf21216fb7aca0a73c86cdb70"
    end
  end

  def install
    bin.install "meshstack"
    generate_completions_from_executable(bin/"meshstack", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/meshstack --version")
  end
end
