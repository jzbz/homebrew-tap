class Gflex < Formula
  desc "Program Werewolf VFLEX USB-C PD adapters over USB-MIDI"
  homepage "https://github.com/jzbz/gflex"
  version "0.4.1"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :linux

  on_arm do
    url "https://github.com/jzbz/gflex/releases/download/v0.4.1/gflex-v0.4.1-linux-arm64", using: :nounzip
    sha256 "8889ca09085804b25467373f29a2035287ee4f8b143c04dce7ce0e42ca9bfe39"
  end

  on_intel do
    url "https://github.com/jzbz/gflex/releases/download/v0.4.1/gflex-v0.4.1-linux-amd64", using: :nounzip
    sha256 "003e9d28515b534057f0237fc1313013ef04b2578cdeae755f094be47ee8d7c5"
  end

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "gflex-v#{version}-linux-#{arch}" => "gflex"
    generate_completions_from_executable(bin/"gflex", "completion")
  end

  def caveats
    <<~EOS
      The USB transport (--transport usb) and firmware operations require a udev rule:
        sudo #{opt_bin}/gflex install-udev
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/gflex version")
    assert_match "04 92 2e e0", shell_output("#{bin}/gflex voltage set 12V --dry-run")
  end
end
