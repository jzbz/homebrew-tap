class Brb < Formula
  desc "Independent, mountable, encrypted Blu-ray backup discs"
  homepage "https://github.com/jzbz/brb"
  version "0.5.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "age"
  depends_on :linux
  depends_on "par2"
  depends_on "squashfs"
  depends_on "xorriso"

  on_arm do
    url "https://github.com/jzbz/brb/releases/download/v0.5.0/brb-v0.5.0-linux-aarch64", using: :nounzip
    sha256 "4a4f608431f2872e1a26c99be34bd046896c1cb0e2faff7d34e011ef2fc174ec"
  end

  on_intel do
    url "https://github.com/jzbz/brb/releases/download/v0.5.0/brb-v0.5.0-linux-amd64", using: :nounzip
    sha256 "fe7127c16bd4d16693d29cfc0012fe3ae7ee799c1d666fa6073a0bb256492dd4"
  end

  resource "brb.sh" do
    url "https://github.com/jzbz/brb/releases/download/v0.5.0/brb-v0.5.0.sh", using: :nounzip
    sha256 "135daf64972a44d0a49d3714d933fabd7a661584b9e4a1eeab81896d53e2570a"
  end

  def install
    arch = Hardware::CPU.arm? ? "aarch64" : "amd64"
    bin.install "brb-v#{version}-linux-#{arch}" => "brb"
    resource("brb.sh").stage do
      bin.install "brb-v#{version}.sh" => "brb.sh"
    end
  end

  def caveats
    <<~EOS
      Optional tools for scratched-disc salvage and automatic drive mounting
      (ddrescue/gddrescue, udisks2, eject) are best installed from your Linux
      distribution's package manager.
    EOS
  end

  test do
    assert_match "brb #{version}", shell_output("#{bin}/brb version")
    assert_match "brb.sh #{version}", shell_output("#{bin}/brb.sh help")
  end
end
