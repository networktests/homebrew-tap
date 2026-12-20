cask "networktests-monitor" do
  version "1.1.3"
  sha256 "6e51f04100331e8d2d96352fc11147764498d15e2dcb770cde1905238ef82368"

  url "https://github.com/networktests/networktests/releases/download/v#{version}/NetworkTests-Monitor-#{version}.pkg"
  name "NetworkTests Monitor"
  desc "Continuous network monitoring with plain-English verdicts"
  homepage "https://networktests.com/monitor"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  pkg "NetworkTests-Monitor-#{version}.pkg"

  uninstall launchctl: "com.networktests.agent",
            quit:      "com.networktests.monitor",
            pkgutil:   "com.networktests.agent"

  zap trash: [
    "~/Library/Application Support/networktests",
    "~/Library/Caches/com.networktests.monitor",
    "~/Library/Preferences/com.networktests.monitor.plist",
    "~/Library/WebKit/com.networktests.monitor",
  ]
end
