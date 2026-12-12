cask "cast" do
  # Kept current by .github/workflows/update-cast.yml from cast's latest release.
  version "0.1.28"
  sha256 "bc6151404c135a7c5fc7bd3446a75b1b099c8df4cb15450e2037b694e5925fdf"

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
