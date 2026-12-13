cask "taeu-recorder" do
  arch arm: "aarch64", intel: "x64"

  version "1.4.0"
  sha256 arm:   "a3ca0adaacc4ffd8a94bbcf7814c0c5b9ba271d388b14ff3e04d08a86c02deb6",
         intel: "f959ff5f9bd1e9303b6b5c940b0b85302ae9430a24a48e3635f37aa1ccc1640f"

  url "https://github.com/lteawoo/taeu-recorder/releases/download/v#{version}/taeu-recorder_#{version}_#{arch}.dmg"
  name "taeu-recorder"
  desc "Scripted product demo video recorder and studio"
  homepage "https://github.com/lteawoo/taeu-recorder"

  depends_on :macos

  app "taeu-recorder.app"

  postflight_steps do
    if_path_exists "taeu-recorder.app", base: :appdir do
      run "/usr/bin/xattr",
          args:         ["-dr", "com.apple.quarantine", "{{appdir}}/taeu-recorder.app"],
          must_succeed: false,
          print_stderr: false
    end
  end

  zap trash: [
    "~/Library/Application Support/dev.taeu.recorder",
    "~/Library/Caches/dev.taeu.recorder",
    "~/Library/Preferences/dev.taeu.recorder.plist",
    "~/Library/WebKit/dev.taeu.recorder",
  ]

  caveats <<~EOS
    taeu-recorder is distributed without Apple Developer ID notarization.
    To allow launching without Gatekeeper errors, this cask clears the macOS quarantine attribute during installation.
    If macOS still blocks launch, run:
      xattr -dr com.apple.quarantine "#{appdir}/taeu-recorder.app"
  EOS
end
