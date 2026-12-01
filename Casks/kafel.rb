cask "kafel" do
  version "0.1.0" # Set by Kafel's release workflow
  sha256 "34c827e2cdde55a054d1b9fe7b0712f997d3360f3121b63fd7cc9a772fa6a923"

  url "https://github.com/bartoszmagier/kafel/releases/download/v#{version}/Kafel-v#{version}.zip"
  name "Kafel"
  desc "Tiling window manager for macOS, a fork of AeroSpace"
  homepage "https://github.com/bartoszmagier/kafel"

  depends_on macos: :ventura # macOS 13
  depends_on arch: :arm64 # Releases are built for Apple silicon only

  # Kafel is signed with a self-signed certificate and isn't notarized, so Gatekeeper would block the first launch
  postflight_steps do
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{staged_path}}/Kafel-v#{version}/bin/kafel"], must_succeed: false
    run "/usr/bin/xattr", args: ["-d", "com.apple.quarantine", "{{appdir}}/Kafel.app"], must_succeed: false
  end

  app "Kafel-v#{version}/Kafel.app"
  binary "Kafel-v#{version}/bin/kafel"
end
