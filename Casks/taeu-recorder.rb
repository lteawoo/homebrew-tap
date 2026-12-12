cask "taeu-recorder" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.0"
  sha256 arm:   "5d7c2905164f62c11cecf78fff812c0a3263e6bfd8e96bc98adeb9625eda6271",
         intel: "787d15ec4251f7265f3fbfd57b71672487eb4392701d520cf89e042efde52540"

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
