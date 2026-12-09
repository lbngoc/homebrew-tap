cask "verso" do
  version "0.1.12"

  on_arm do
    sha256 "b20b6d705144d81cfc82db327a688d52621f66442e6b182c5be471bd4b18ab7e"
    url "https://github.com/lbngoc/verso-translate/releases/download/v0.1.12/Verso_0.1.12_aarch64.dmg"
  end
  on_intel do
    sha256 "a8b184ad2723847759d641a0c038b9b6cd9f97f65cabfd19421d71cfa8cf732a"
    url "https://github.com/lbngoc/verso-translate/releases/download/v0.1.12/Verso_0.1.12_x64.dmg"
  end

  name "Verso"
  desc "Instant translation of selected or typed text"
  homepage "https://github.com/lbngoc/verso-translate"
  app "Verso.app"

  auto_updates true
  depends_on macos: :ventura

  postflight do
    target = "#{appdir}/Verso.app"
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", target] if File.exist?(target)
  end
end
