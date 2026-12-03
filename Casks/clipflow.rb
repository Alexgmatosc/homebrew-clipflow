cask "clipflow" do
  version "0.7.0"
  sha256 "48dfb5ffbacfe1ee9869cbf041d811b93411aaefa7f3cc7344edebf1fce3ce7e"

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
