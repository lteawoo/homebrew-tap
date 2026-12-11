cask "taeu-recorder" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "ae43557f3c3c2209a331ca8437cc8e9291c4420befd2492bf7b1100bf6ff519f",
         intel: "88ce6b70167b9ab59bf2bfcfa205d1b987d0441c7ffbb96de581f0170f2ad78d"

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
