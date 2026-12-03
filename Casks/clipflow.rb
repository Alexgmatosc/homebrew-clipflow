cask "clipflow" do
  version "0.6.3"
  sha256 "a1e9923b1d8aa1f26de8f98ba0c72f2a8060f67a6e0b9569e5e6f44a59c9ae84"

  url "https://github.com/Alexgmatosc/ClipFlow/releases/download/v#{version}/ClipFlow.zip"
  name "ClipFlow"
  desc "Native macOS clipboard history manager"
  homepage "https://github.com/Alexgmatosc/ClipFlow"

  depends_on macos: :sonoma

  app "ClipFlow.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/ClipFlow.app"],
                   sudo: false
    system_command "/usr/bin/tccutil",
                   args: ["reset", "Accessibility", "dev.alexmatos.clipflow"],
                   sudo: false,
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/ClipFlow",
    "~/Library/Preferences/dev.alexmatos.clipflow.plist",
  ]
end
