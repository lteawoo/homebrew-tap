cask "taeu-recorder" do
  arch arm: "aarch64", intel: "x64"

  version "1.4.1"
  sha256 arm:   "c5bcfd544afb97423082cb189dffab11baca9aca3854e0f3c264caae24703635",
         intel: "3b4a904bf8a2e5d9330a5da4755f71026f9764c4e36d34253487540f9a933b49"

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
