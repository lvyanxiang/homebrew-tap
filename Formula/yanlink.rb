class Yanlink < Formula
  desc "Simple tunnel CLI for exposing local services"
  homepage "https://yanlink.lvyanxiang.com"
  version "0.1.1"

  bottle do
    root_url "https://github.com/lvyanxiang/yanlink-releases/releases/download/v0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "723175136c3598def6eed239c3fc267b7570dfec6ed7e6da3348f48330339d55"
    sha256 cellar: :any_skip_relocation, sequoia:       "90af493197335acf3932d613a56f3ff9d7cff44e9569bd4a180236f677c4347d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "966638d5ad5691481112cabdac3c2b4eb3cc0880144bb345bc7353bdf709319b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f4fdffcba538b47e1484e035ee15f03694c657e920c33f31058b354b45c8185f"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lvyanxiang/yanlink-releases/releases/download/v0.1.1/yanlink_0.1.1_darwin_arm64.tar.gz"
      sha256 "a39c8e15044f1e16f09d369988bddb6ed631ebc17f24f0e3b4ff29254d843ac3"
    else
      url "https://github.com/lvyanxiang/yanlink-releases/releases/download/v0.1.1/yanlink_0.1.1_darwin_amd64.tar.gz"
      sha256 "3d22dfec55aeef6bb8b351f08f3aec9fc8539493f665a81075c7040ae0cdb12c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lvyanxiang/yanlink-releases/releases/download/v0.1.1/yanlink_0.1.1_linux_arm64.tar.gz"
      sha256 "208ed43c3dd5a34c6af204dc579bc7110906e4dbc8b3761fd8006fbaf1f3c84d"
    else
      url "https://github.com/lvyanxiang/yanlink-releases/releases/download/v0.1.1/yanlink_0.1.1_linux_amd64.tar.gz"
      sha256 "d6f50572001e31df6eaae4b7b011ec10f1ce976c2fd8dde3d3532e94153ae470"
    end
  end

  def install
    bin.install "yanlink"
  end

  test do
    assert_match "yanlink #{version}", shell_output("#{bin}/yanlink version")
  end
end
