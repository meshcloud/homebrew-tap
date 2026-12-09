# Written by the release workflow of meshcloud/meshstack-cli on every release, which overwrites any
# change made here.
class MeshstackCli < Formula
  desc "Command-line interface for meshStack"
  homepage "https://github.com/meshcloud/meshstack-cli"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/meshcloud/meshstack-cli/releases/download/v0.12.1/meshstack-cli_0.12.1_darwin_arm64.tar.gz"
      sha256 "d460cf0bcbc63bb5527ce56f3c463a611a54806b9140b35445a4b973018db23f"
    end
    on_intel do
      url "https://github.com/meshcloud/meshstack-cli/releases/download/v0.12.1/meshstack-cli_0.12.1_darwin_amd64.tar.gz"
      sha256 "75ee5ae5c9da3a1cf2ad142c3c3915ed34b45e2f0d146e3a23908768c6006b0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/meshcloud/meshstack-cli/releases/download/v0.12.1/meshstack-cli_0.12.1_linux_arm64.tar.gz"
      sha256 "6cabf4defe486cfa329a8c13e420fb3f4cfddc6e3728d6b34abf04640eec99f3"
    end
    on_intel do
      url "https://github.com/meshcloud/meshstack-cli/releases/download/v0.12.1/meshstack-cli_0.12.1_linux_amd64.tar.gz"
      sha256 "e8b2716d59da28d3ab3016a00f43541eb97ef507b484e24ee3d00dd2eb382ba1"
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
