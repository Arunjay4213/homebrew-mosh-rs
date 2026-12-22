class MoshRs < Formula
  desc "Mobile shell (mosh) in Rust: wire-compatible with mosh 1.4, with real scrollback"
  homepage "https://github.com/Arunjay4213/mosh-rs"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Arunjay4213/mosh-rs/releases/download/v0.2.0/mosh-rs-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "b7132d2b3fe299b374cf84d345f1f74e0789728425063332b7391afdce9fb17a"
    end
    on_intel do
      url "https://github.com/Arunjay4213/mosh-rs/releases/download/v0.2.0/mosh-rs-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "44f93399a8ab42c53690ad46b1d48a364ca04d80fd0183983ec61945b71f3e4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Arunjay4213/mosh-rs/releases/download/v0.2.0/mosh-rs-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8f456bcb64cd18468ebf7e221ee6a31b457f044b0a9e1f4bd39c940154cda5b5"
    end
    on_intel do
      url "https://github.com/Arunjay4213/mosh-rs/releases/download/v0.2.0/mosh-rs-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a980c2ef3d4c289823a712c4bc06258f7937b0c6f058900ed8327d83032543af"
    end
  end

  conflicts_with "mosh", because: "both install mosh, mosh-client and mosh-server"

  def install
    bin.install "mosh", "mosh-client", "mosh-server"
    man1.install "man/mosh.1", "man/mosh-client.1", "man/mosh-server.1"
    bash_completion.install "bash-completion/mosh"
  end

  test do
    assert_match "mosh-rs 0.2.0", shell_output("#{bin}/mosh --version")
    assert_match "mosh-rs 0.2.0", shell_output("#{bin}/mosh-client --version")
  end
end
