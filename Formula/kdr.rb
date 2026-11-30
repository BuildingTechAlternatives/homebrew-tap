class Kdr < Formula
  desc "Every coding agent side by side in one terminal"
  homepage "https://github.com/BTA-private/kdr"
  version "0.2.0"
  license "PolyForm-Noncommercial-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/BTA-private/kdr/releases/download/v0.2.0/kdr-darwin-arm64"
      sha256 "d82676e6cf9425aaa9b6c210fb6df0536bcef9d2d406dce8fef8c8857d1fc566"
    end
    on_intel do
      url "https://github.com/BTA-private/kdr/releases/download/v0.2.0/kdr-darwin-x86_64"
      sha256 "c791f553ef3a7632e8696a92cf74c824a96386dadef298b958a88dbbf342d9ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BTA-private/kdr/releases/download/v0.2.0/kdr-linux-aarch64"
      sha256 "1fbce22bb25e8c43886b48655371a9ff1c471619463bce52c271a14687e7af7e"
    end
    on_intel do
      url "https://github.com/BTA-private/kdr/releases/download/v0.2.0/kdr-linux-x86_64"
      sha256 "606b29ae1378994dc58c10be5eec3a775e9a1734f001f714db7edc4c099f879b"
    end
  end

  def install
    bin.install Dir["kdr-*"].first => "kdr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kdr --version")
  end
end
