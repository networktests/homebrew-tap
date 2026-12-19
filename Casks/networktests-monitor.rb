cask "networktests-monitor" do
  version "1.1.2"
  sha256 "45774b46846f4b5ab29c319453c6f32d7691ce4058f5c689ba98ac1876ab50f0"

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
