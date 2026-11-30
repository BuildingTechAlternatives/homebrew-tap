class Kdr < Formula
  desc "Every coding agent side by side in one terminal"
  homepage "https://github.com/BuildingTechAlternatives/kdr"
  version "0.3.0"
  license "PolyForm-Noncommercial-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/BuildingTechAlternatives/kdr/releases/download/v0.3.0/kdr-darwin-arm64"
      sha256 "f561d77329fb6e3556324c9287c0d37adecdbcf6fdf8ccd3718bb629a1635825"
    end
    on_intel do
      url "https://github.com/BuildingTechAlternatives/kdr/releases/download/v0.3.0/kdr-darwin-x86_64"
      sha256 "d0ab05da22b7e9ffc622335efa36ff9357392787b7446350f8eda90ad105eeb2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/BuildingTechAlternatives/kdr/releases/download/v0.3.0/kdr-linux-aarch64"
      sha256 "b689ef8a632086d890ccb8427981536b64b5326c47d492d2f018e54be91a0038"
    end
    on_intel do
      url "https://github.com/BuildingTechAlternatives/kdr/releases/download/v0.3.0/kdr-linux-x86_64"
      sha256 "d04d1d740ee34431a196854691bf5f2c300fed6184b7e825202fe5b77cc2dfde"
    end
  end

  def install
    bin.install Dir["kdr-*"].first => "kdr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kdr --version")
  end
end
