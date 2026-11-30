class Ii < Formula
  desc "Terminal graphical coprocessor: math, diagrams and charts over the Kitty graphics protocol"
  homepage "https://github.com/zx0r/ii"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/zx0r/ii/releases/download/v0.1.1/ii-aarch64-apple-darwin.tar.gz"
      sha256 "4843211664942797440c65e4a52f097fe6095edf16f48443818476ef0cc136fc"
    end
    on_intel do
      url "https://github.com/zx0r/ii/releases/download/v0.1.1/ii-x86_64-apple-darwin.tar.gz"
      sha256 "1852f6c86676c83b2192147b11e132356e958e96437242a6312da872882f8cd6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zx0r/ii/releases/download/v0.1.1/ii-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ee4f81782339815d5c6fbbbd340f604e5defd81c97e97e0ae81e5be902f73644"
    end
  end

  def install
    bin.install "ii"
  end

  test do
    assert_match "ii 0.1.1", shell_output("#{bin}/ii --version")
  end
end
