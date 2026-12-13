cask "vmat-vna" do
  version "0.3.1"
  sha256 "d64d9e86f0a1efc19bb6968019bcd71fbe6c746ce23bea4268ee2bf5aa0b141e"

  url "https://github.com/matsvandamme/vmat-vna/releases/download/v#{version}/VMAT-VNA-#{version}.zip"
  name "VMAT VNA"
  desc "Control a SYSJOINT NanoVNA-F V2 or NanoVNA-H vector network analyser"
  homepage "https://github.com/matsvandamme/vmat-vna"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "VMAT VNA.app"
  binary "#{appdir}/VMAT VNA.app/Contents/Resources/vna.py", target: "vna"

  zap trash: [
    "~/Library/Application Support/VMAT VNA",
    "~/Library/Application Support/VMAT VNA-Demo",
    "~/Library/Preferences/be.vmat.vna.demo.plist",
    "~/Library/Preferences/be.vmat.vna.plist",
  ]

  caveats <<~EOS
    VMAT VNA is signed without a paid Apple developer certificate. The first
    time you open it, right-click it in Applications and choose Open, then
    Open again.
  EOS
end
