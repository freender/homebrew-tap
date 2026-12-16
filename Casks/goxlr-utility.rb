cask "goxlr-utility" do
  version "1.2.4"
  sha256 "2799d0861592e6bbd4fc21b4d6bf9c7c475c9306785c9ae61da5ee9f8da50468"

  url "https://github.com/GoXLR-on-Linux/goxlr-utility/releases/download/v#{version}/goxlr-utility-macos-#{version}-m1.pkg"
  name "GoXLR Utility"
  desc "Configure and control TC-Helicon GoXLR and GoXLR Mini devices"
  homepage "https://github.com/GoXLR-on-Linux/goxlr-utility"

  depends_on arch: :arm64
  depends_on :macos

  pkg "goxlr-utility-macos-#{version}-m1.pkg"

  # No zap: the utility's profiles, mic profiles and samples live in
  # ~/Library/Application Support/org.GoXLR-on-Linux.GoXLR-Utility.
  uninstall launchctl: [
              "com.github.goxlr-on-linux.goxlr-utility",
              "com.github.goxlr-on-linux.goxlr-utility.initialiser.full",
              "com.github.goxlr-on-linux.goxlr-utility.initialiser.mini",
            ],
            pkgutil:   [
              "com.frostycoolslug.goxlr-utility-ui",
              "com.github.goxlr-on-linux.goxlr-utility",
              "com.github.goxlr-on-linux.goxlr-utility.goxlr-initialiser",
            ]
end
