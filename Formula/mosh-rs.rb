class MoshRs < Formula
  desc "Mobile shell (mosh) in Rust: wire-compatible with mosh 1.4, with real scrollback"
  homepage "https://github.com/Arunjay4213/mosh-rs"
  license "GPL-3.0-or-later"

  on_macos do
    # There is no Intel macOS build.
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/Arunjay4213/mosh-rs/releases/download/v0.1.4/mosh-rs-v0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "a528f6bc4941b0fed6a402850fc0a78ff0ae87296b6c6c1132108dffd702d96c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Arunjay4213/mosh-rs/releases/download/v0.1.4/mosh-rs-v0.1.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9ae6012583af544c32f3964158196c4987dc09b734e2d61d49366f488fe5ca1a"
    end
    on_intel do
      url "https://github.com/Arunjay4213/mosh-rs/releases/download/v0.1.4/mosh-rs-v0.1.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "00f2299804bd855a88e7fccee6a1bac738601f6a13c210d83d19bc2e82bd3b9d"
    end
  end

  conflicts_with "mosh", because: "both install mosh, mosh-client and mosh-server"

  def install
    bin.install "mosh", "mosh-client", "mosh-server"
  end

  test do
    assert_match "mosh-rs 0.1.4", shell_output("#{bin}/mosh --version")
    assert_match "mosh-rs 0.1.4", shell_output("#{bin}/mosh-client --version")
  end
end
