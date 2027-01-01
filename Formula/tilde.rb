class Tilde < Formula
  desc "Small, safe Rust coding agent for the terminal"
  homepage "https://github.com/makifdb/tilde"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/makifdb/tilde/releases/download/v0.2.2/tilde-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "96da9c249daa3e8c7b8e82c100fc491f87238e73c6ea359b13c1d473ffcb9720"
    end
    on_intel do
      url "https://github.com/makifdb/tilde/releases/download/v0.2.2/tilde-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "5eca98afde4e15a5d37f45b7c41a1af136825bc23b594bed63e15d9898ec2462"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/makifdb/tilde/releases/download/v0.2.2/tilde-0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "df38a7ccb0439c494d22b9fa9bf822c87d9b3f6a81b309b33df8e34fc251e69e"
    end
  end

  def install
    bin.install Dir["*/tilde"].first || "tilde"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tilde --version")
  end
end
