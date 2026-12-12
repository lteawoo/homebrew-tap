cask "taeu-recorder" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.1"
  sha256 arm:   "766e5b5e9154fdb2c4e44f792d99923220ad168f33d437672507393f4c8d4945",
         intel: "0f93d11cf196329bd2bfad0b10e8c3d7d8c98c0c40040051d34e0ccbcda51634"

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
