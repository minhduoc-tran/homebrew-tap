cask "cast" do
  # Kept current by .github/workflows/update-cast.yml from cast's latest release.
  version "0.1.35"
  sha256 "053ff440d2da07cd01a9c0eac14e05de7f6054beb733f701743ea1196dcd904a"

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
