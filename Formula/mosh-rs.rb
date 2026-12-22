class MoshRs < Formula
  desc "Mobile shell (mosh) in Rust: wire-compatible with mosh 1.4, with real scrollback"
  homepage "https://github.com/Arunjay4213/mosh-rs"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/Arunjay4213/mosh-rs/releases/download/v0.1.6/mosh-rs-v0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "e2b73da0a1cc33143b86f2a49f6f3202d084b4bc115b529d1fa464994f5071a8"
    end
    on_intel do
      url "https://github.com/Arunjay4213/mosh-rs/releases/download/v0.1.6/mosh-rs-v0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "964b48d01fb484d177c89ddf1f913c3db4861d2eba6e188d1a8ee06d351f2e73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Arunjay4213/mosh-rs/releases/download/v0.1.6/mosh-rs-v0.1.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a92d5e72f3597f629780d8c9b3e863d32a46ddfde74a6be9998e9e76494c24ac"
    end
    on_intel do
      url "https://github.com/Arunjay4213/mosh-rs/releases/download/v0.1.6/mosh-rs-v0.1.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "abc02c9c0c2da62003633749b496dd1794f2321c404f985b9579284cfda6a7e2"
    end
  end

  conflicts_with "mosh", because: "both install mosh, mosh-client and mosh-server"

  def install
    bin.install "mosh", "mosh-client", "mosh-server"
    man1.install "man/mosh.1", "man/mosh-client.1", "man/mosh-server.1"
    bash_completion.install "bash-completion/mosh"
  end

  test do
    assert_match "mosh-rs 0.1.6", shell_output("#{bin}/mosh --version")
    assert_match "mosh-rs 0.1.6", shell_output("#{bin}/mosh-client --version")
  end
end
