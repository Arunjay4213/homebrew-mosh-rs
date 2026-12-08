class MoshRs < Formula
  desc "Mobile shell (mosh) in Rust: wire-compatible with mosh 1.4, with real scrollback"
  homepage "https://github.com/Arunjay4213/mosh-rs"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Arunjay4213/mosh-rs/releases/download/v0.1.5/mosh-rs-v0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "d904a9877459b93bc1c8439791f2aa9127dce3e66347ba3396f31838f27153e6"
    end
    on_intel do
      url "https://github.com/Arunjay4213/mosh-rs/releases/download/v0.1.5/mosh-rs-v0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "4ba33e047f26f1a5f98a99fd7f5d14ba34873948c647514e05c6e29b22e41ef7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Arunjay4213/mosh-rs/releases/download/v0.1.5/mosh-rs-v0.1.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cba6f41eaefe2c3c6551b51ac3f776a823339441b56e9c6e0294767dd6a48f98"
    end
    on_intel do
      url "https://github.com/Arunjay4213/mosh-rs/releases/download/v0.1.5/mosh-rs-v0.1.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f1cb40352e840d14fb15756a16e5f2257031126120e2a04e81707b964c0e68a7"
    end
  end

  conflicts_with "mosh", because: "both install mosh, mosh-client and mosh-server"

  def install
    bin.install "mosh", "mosh-client", "mosh-server"
    man1.install "man/mosh.1", "man/mosh-client.1", "man/mosh-server.1"
    bash_completion.install "bash-completion/mosh"
  end

  test do
    assert_match "mosh-rs 0.1.5", shell_output("#{bin}/mosh --version")
    assert_match "mosh-rs 0.1.5", shell_output("#{bin}/mosh-client --version")
  end
end
