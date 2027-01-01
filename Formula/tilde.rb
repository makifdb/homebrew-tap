class Tilde < Formula
  desc "Small, safe Rust coding agent for the terminal"
  homepage "https://github.com/makifdb/tilde"
  version "0.2.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/makifdb/tilde/releases/download/v0.2.3/tilde-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "310b3c077a4b90cd7d814397e53ae9ebd6e7de103a60846080396bf8b19f1067"
    end
    on_intel do
      url "https://github.com/makifdb/tilde/releases/download/v0.2.3/tilde-0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "821718ff7c1543ee776382481277b4e18c4b728d31dead795d8d5dcbde5a60e6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/makifdb/tilde/releases/download/v0.2.3/tilde-0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9023bfab0b1f50ea77a7e386ffe98b66c2540c79ddc3d7c803754e1aa5062e1f"
    end
  end

  def install
    bin.install Dir["*/tilde"].first || "tilde"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tilde --version")
  end
end
