class Local2https < Formula
  desc "Simple tunnel CLI for exposing local services"
  homepage "https://local2https.lvyanxiang.com"
  version "0.2.0"

  bottle do
    root_url "https://github.com/lvyanxiang/tunnel-releases/releases/download/v0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "833d6b71584a0e5668ee65fc54dd96f15f4a8e85bd2b1e6d32e30acdd19edc1c"
    sha256 cellar: :any_skip_relocation, sequoia:       "1c4af96993d4ae87dbe65ba5a39ee0b31aac5cd5d8cab66336bb6e5b2d06bb44"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "63a2876c5ed4aa3a85c3eff1ce03b0bc24191e6074ce78907624415252e0f653"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "2d3bb8e818a3f53a94e60e701ea16eddd48ece31aa5cc4e43838a8069aff9dc7"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lvyanxiang/tunnel-releases/releases/download/v0.2.0/local2https_0.2.0_darwin_arm64.tar.gz"
      sha256 "a0cae905e3cd2aba24b8dbb53a92bd74e9cd5f2311956ed58772e8d350fba058"
    else
      url "https://github.com/lvyanxiang/tunnel-releases/releases/download/v0.2.0/local2https_0.2.0_darwin_amd64.tar.gz"
      sha256 "252ee7a516b4f09b993fe83ee28ba7c986434e47c5bcd9f5fc02a72c30e644e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lvyanxiang/tunnel-releases/releases/download/v0.2.0/local2https_0.2.0_linux_arm64.tar.gz"
      sha256 "a3caef0623efafbd9ad03774a1dafcacb34bc6ecfaf7e129e8c361fc21862bc3"
    else
      url "https://github.com/lvyanxiang/tunnel-releases/releases/download/v0.2.0/local2https_0.2.0_linux_amd64.tar.gz"
      sha256 "c86bed803b61ff3d3a31331412424ff59cc52f8cea8dd769a38364fbe3beeca2"
    end
  end

  def install
    bin.install "local2https"
  end

  test do
    assert_match "local2https #{version}", shell_output("#{bin}/local2https version")
  end
end
