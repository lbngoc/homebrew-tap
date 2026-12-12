cask "verso" do
  version "0.1.13"

  on_arm do
    sha256 "8c3572defebe2f590e3512fdb62f477b446a97dec87f6e36f98b3fdf3d9e21c9"
    url "https://github.com/lbngoc/verso-translate/releases/download/v0.1.13/Verso_0.1.13_aarch64.dmg"
  end
  on_intel do
    sha256 "e533c387802a669dab39449b3542dc351b17baf9df510c3a2320e916612254b7"
    url "https://github.com/lbngoc/verso-translate/releases/download/v0.1.13/Verso_0.1.13_x64.dmg"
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
