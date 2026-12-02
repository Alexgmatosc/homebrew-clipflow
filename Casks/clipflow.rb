cask "clipflow" do
  version "0.4.1"
  sha256 "13ffe49a54ff2654f0cc1e4731f2a2410cf3e6219d6a6f3e8881191de2f6995c"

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
