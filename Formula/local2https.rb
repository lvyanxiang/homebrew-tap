class Local2https < Formula
  desc "Simple tunnel CLI for exposing local services"
  homepage "https://local2https.lvyanxiang.com"
  version "0.2.1"

  bottle do
    root_url "https://github.com/lvyanxiang/tunnel-releases/releases/download/v0.2.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "3aa35c11f6dd60f8d81625c2207c1fb894246de9a8048bb2f8b36b7d16d5497a"
    sha256 cellar: :any_skip_relocation, sequoia:       "1dea50125ea73ef341e3c2f5fb6f0f757b04cb01ce9707e35fb8e7ebd80f1d93"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "4f1972f8d2aa7cdfdf6b18005f85cadde8ef9c49f0eb2497ced54361ea274b66"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4596b9e34d30acddbf4c17da31c5365705d3165c752894a70c6396b6e42bc7b6"
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lvyanxiang/tunnel-releases/releases/download/v0.2.1/local2https_0.2.1_darwin_arm64.tar.gz"
      sha256 "36e8264b067d503ed5b3c3533bd285de7a1b9ed87286776384b12b0d7fceb4ab"
    else
      url "https://github.com/lvyanxiang/tunnel-releases/releases/download/v0.2.1/local2https_0.2.1_darwin_amd64.tar.gz"
      sha256 "9f0c6f229d7ff725b5ff9ccff605bafc427ac96e8b2e97ba8f2ce84523291f8a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lvyanxiang/tunnel-releases/releases/download/v0.2.1/local2https_0.2.1_linux_arm64.tar.gz"
      sha256 "74d8d96c2486559d92a1316ef876f0757c33bf3f83f6f038436c258b9b4e6267"
    else
      url "https://github.com/lvyanxiang/tunnel-releases/releases/download/v0.2.1/local2https_0.2.1_linux_amd64.tar.gz"
      sha256 "0fc5ab159280d7809bc66113d0e5c720127a0c2862eae9506bc31ddc6c72e741"
    end
  end

  def install
    bin.install "local2https"
  end

  test do
    assert_match "local2https #{version}", shell_output("#{bin}/local2https version")
  end
end
