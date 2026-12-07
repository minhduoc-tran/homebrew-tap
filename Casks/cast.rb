cask "cast" do
  # Kept current by .github/workflows/update-cast.yml from cast's latest release.
  version "0.1.9"
  sha256 "0caef062ea222dbd1e7c8cc67000bc7fcd5ecab6f7334c0eea7c8a2b01e9aa05"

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
