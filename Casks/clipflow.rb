cask "clipflow" do
  version "0.6.1"
  sha256 "177f12e6c8b3c51de7062e065c02a28b7f020d9ff7364953341f2975799fc3bc"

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
