class Tilde < Formula
  desc "Small, safe Rust coding agent for the terminal"
  homepage "https://github.com/makifdb/tilde"
  version "0.2.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/makifdb/tilde/releases/download/v0.2.1/tilde-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "f7f4d87976d333cab9f90efe7111e9ed71b0f35519a72e2f3b6f9785e92639a6"
    end
    on_intel do
      url "https://github.com/makifdb/tilde/releases/download/v0.2.1/tilde-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "7afba56ad0a51104cea65f9703402d4ace17405ed50ea96228dada57160515fe"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/makifdb/tilde/releases/download/v0.2.1/tilde-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b0e6fcc6f9bf076b595dad9a1ab3a602c22a5dd5535f8c793b0b0ae331839b9"
    end
  end

  def install
    bin.install Dir["*/tilde"].first || "tilde"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tilde --version")
  end
end
