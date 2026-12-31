class Tilde < Formula
  desc "Small, safe Rust coding agent for the terminal"
  homepage "https://github.com/makifdb/tilde"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/makifdb/tilde/releases/download/v0.2.0/tilde-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "a7489b13d279fcb5ba5f0d1f452e858d8c9d87dce49a94e19942e07e221528c6"
    end
    on_intel do
      url "https://github.com/makifdb/tilde/releases/download/v0.2.0/tilde-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "79d5d2a6b09c221615123fc9adc0b4d05f2f13b48959b0ffc6f6fa3fcef472f0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/makifdb/tilde/releases/download/v0.2.0/tilde-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3832dbb92bd0814d0533021fcac48d4d738c29ed3fbac9d660c67d943ed326e6"
    end
  end

  def install
    bin.install Dir["*/tilde"].first || "tilde"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tilde --version")
  end
end
