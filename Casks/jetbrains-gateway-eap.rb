cask "jetbrains-gateway-eap" do
  arch arm: "-aarch64"

  version "2026.3.2,263.9005.21"
  sha256 arm:   "0b0c07228625d7e2e52ab9cc47af137a2594cf3aa49cc3c497614416b0740e52",
         intel: "5ea3ae0253553322ecd8c2b7294492798b4bf98af0b08664bffc544d1680b570"

  url "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-#{version.csv.second}#{arch}.dmg"
  name "JetBrains Gateway EAP"
  desc "Remote development gateway by JetBrains (EAP)"
  homepage "https://www.jetbrains.com/remote-development/gateway/nextversion/"

  livecheck do
    url "https://data.services.jetbrains.com/products/releases?code=GW&latest=true&type=eap"
    strategy :json do |json|
      json["GW"]&.map do |release|
        version = release["version"]
        build = release["build"]
        next if version.blank? || build.blank?

        "#{version},#{build}"
      end
    end
  end

  auto_updates true
  depends_on :macos

  # The application path is often inconsistent between versions
  rename "JetBrains Gateway*.app", "JetBrains Gateway EAP.app"

  app "JetBrains Gateway EAP.app"
  command_wrapper "gateway-eap",
                  executable: "#{appdir}/JetBrains Gateway EAP.app/Contents/MacOS/gateway"

  uninstall quit: "com.jetbrains.gateway-EAP"

  zap trash: [
    "~/Library/Application Support/JetBrains/JetBrainsGateway#{version.csv.first}",
    "~/Library/Caches/JetBrains/JetBrainsGateway#{version.csv.first}",
    "~/Library/Logs/JetBrains/JetBrainsGateway#{version.csv.first}",
    "~/Library/Preferences/com.jetbrains.gateway-EAP.plist",
    "~/Library/Saved Application State/com.jetbrains.gateway-EAP.savedState",
  ]
end
