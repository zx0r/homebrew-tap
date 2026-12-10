class Ii < Formula
  desc "Terminal graphical coprocessor: math, diagrams and charts over the Kitty graphics protocol"
  homepage "https://github.com/zx0r/ii"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/zx0r/ii/releases/download/v0.1.2/ii-aarch64-apple-darwin.tar.gz"
      sha256 "a210a42dbfcae1903537b7cdb78b225f74a457ac133da3c90d34fe8fb81c50f4"
    end
    on_intel do
      url "https://github.com/zx0r/ii/releases/download/v0.1.2/ii-x86_64-apple-darwin.tar.gz"
      sha256 "1b994bdea919259cd33bca001a8abdc0ecc6ec2e1c2c1aa18254bede2085c03d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zx0r/ii/releases/download/v0.1.2/ii-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e4e54fab146c8029d95214686ff57b292679170b12c88e9c9a0ccb3649025502"
    end
  end

  def install
    bin.install "ii"
  end

  test do
    assert_match "ii 0.1.2", shell_output("#{bin}/ii --version")
  end
end
