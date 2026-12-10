class Ii < Formula
  desc "Terminal graphical coprocessor: math, diagrams and charts over the Kitty graphics protocol"
  homepage "https://github.com/zx0r/ii"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/zx0r/ii/releases/download/v0.1.3/ii-aarch64-apple-darwin.tar.gz"
      sha256 "2665d352c38cd5d4056464b23ca5ee61534b520cf7ce777e6f1dd5d72fbc1cb2"
    end
    on_intel do
      url "https://github.com/zx0r/ii/releases/download/v0.1.3/ii-x86_64-apple-darwin.tar.gz"
      sha256 "29613e8a883ec9af7df8bf2556b8608f12f4d80a0ab5d1db13f3d019a2982682"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/zx0r/ii/releases/download/v0.1.3/ii-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3712c310240a2d2d0a49a5ed3e3c5ea23e9ea9f4c03d569eae695834b665ef5b"
    end
  end

  def install
    bin.install "ii"
  end

  test do
    assert_match "ii 0.1.3", shell_output("#{bin}/ii --version")
  end
end
