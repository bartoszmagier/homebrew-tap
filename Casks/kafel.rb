cask "kafel" do
  version "0.1.1" # Set by Kafel's release workflow
  sha256 "294f9995af04e4a474fde403634a860be8f461782b9fa0a486810a09fb6d1e4e"

  url "https://github.com/bartoszmagier/kafel/releases/download/v#{version}/Kafel-v#{version}.zip"
  name "Kafel"
  desc "Tiling window manager, a fork of AeroSpace"
  homepage "https://github.com/bartoszmagier/kafel"

  depends_on arch: :arm64 # Releases are built for Apple silicon only
  depends_on macos: :ventura # macOS 13

  app "Kafel-v#{version}/Kafel.app"
  binary "Kafel-v#{version}/bin/kafel"

  # Kafel is signed with a self-signed certificate and isn't notarized, so Gatekeeper would block the first launch
  postflight_steps do
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{staged_path}}/Kafel-v#{version}/bin/kafel"], must_succeed: false
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{appdir}}/Kafel.app"], must_succeed: false
  end
end
