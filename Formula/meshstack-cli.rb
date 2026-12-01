# Written by the release workflow of meshcloud/meshstack-cli on every release, which overwrites any
# change made here.
class MeshstackCli < Formula
  desc "Command-line interface for meshStack"
  homepage "https://github.com/meshcloud/meshstack-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/meshcloud/meshstack-cli/releases/download/v0.12.0/meshstack-cli_0.12.0_darwin_arm64.tar.gz"
      sha256 "4d5a8e90e687c6c7f91ab8e0b7470031639a45d1f506e5cb41b74ab51751c1d4"
    end
    on_intel do
      url "https://github.com/meshcloud/meshstack-cli/releases/download/v0.12.0/meshstack-cli_0.12.0_darwin_amd64.tar.gz"
      sha256 "56716190fe1a5792125732a91f6ddb20183a89d3f2344bbdbaacfcd1b8f2cdb2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/meshcloud/meshstack-cli/releases/download/v0.12.0/meshstack-cli_0.12.0_linux_arm64.tar.gz"
      sha256 "d1633220f7ce35df1d65e1b3e7353e70359f1e6048f5c8f6d4aa887e03925b3b"
    end
    on_intel do
      url "https://github.com/meshcloud/meshstack-cli/releases/download/v0.12.0/meshstack-cli_0.12.0_linux_amd64.tar.gz"
      sha256 "9a750caf53c8d2f9ef459d75cc2f527113ea19e5b1e74e9bedd7bfbfafb7e148"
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
