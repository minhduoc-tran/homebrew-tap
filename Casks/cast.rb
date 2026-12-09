cask "cast" do
  # Kept current by .github/workflows/update-cast.yml from cast's latest release.
  version "0.1.14"
  sha256 "be738fe9a685202da0d27179e5a8f97934e804c29aae92e7eecb07f9a9e61a02"

  url "https://github.com/minhduoc-tran/cast/releases/download/v#{version}/Cast-#{version}-arm64.zip"
  name "Cast"
  desc "Keyboard-first launcher for macOS"
  homepage "https://github.com/minhduoc-tran/cast"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Cast.app"

  # Signed ad hoc, not notarized: lift the quarantine so it opens on first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "/Applications/Cast.app"]
  end

  zap trash: "~/.config/cast"
end
