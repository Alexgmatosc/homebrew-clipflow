cask "clipflow" do
  version "0.5.0"
  sha256 "45e68eee17f969297e4ea25a7096349dc39eb7b2e6bb31e4f30b427037dad90d"

  url "https://github.com/Alexgmatosc/ClipFlow/releases/download/v#{version}/ClipFlow.zip"
  name "ClipFlow"
  desc "Gestor nativo de historial de portapapeles para macOS"
  homepage "https://github.com/Alexgmatosc/ClipFlow"

  depends_on macos: :sonoma

  app "ClipFlow.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/ClipFlow.app"],
                   sudo: false
    system_command "/usr/bin/tccutil",
                   args: ["reset", "Accessibility", "com.clipflow.app"],
                   sudo: false,
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/ClipFlow",
    "~/Library/Preferences/com.clipflow.app.plist",
  ]
end
