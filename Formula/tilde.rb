class Tilde < Formula
  desc "Small, safe Rust coding agent for the terminal"
  homepage "https://github.com/makifdb/tilde"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/makifdb/tilde/releases/download/v0.2.0/tilde-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "33d73336d9e2972a62d78b5a90d29434244d7ad78174842beb0472617237bb39"
    end
    on_intel do
      url "https://github.com/makifdb/tilde/releases/download/v0.2.0/tilde-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "b04dc2eacf5a09c41a350306346ff0ffa74d213bc713246ca64cc3acaae61a9f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/makifdb/tilde/releases/download/v0.2.0/tilde-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9a5808c821f043df1b03ecb2e2389b7a32af19333db51499841a7185c897372f"
    end
  end

  def install
    bin.install Dir["*/tilde"].first || "tilde"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tilde --version")
  end
end
